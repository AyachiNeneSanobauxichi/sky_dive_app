import "dart:convert";

import "package:dio/dio.dart";
import "package:intl/intl.dart";
import "package:sky_dive/core/error/app_exception.dart";
import "package:sky_dive/core/storage/secure_storage.dart";

/// 测试站访问门禁（反向代理的 Basic 认证 + 访问 Cookie）。
///
/// ## 为什么要单独一套
/// `skyworksjp.com` 测试站整站挂在一层 Basic 门禁后面，它与 BB 的业务账号**无关**：
/// 先用门禁账号换一枚 `skyworks_test_access` Cookie，之后每个业务请求带上它，
/// 业务鉴权仍是独立的 `Authorization: Bearer`。
///
/// ## 安全边界（与 CC 一致）
/// - 只对白名单里的 HTTPS 源生效（[originFor]），局域网 / 本机开发地址一律不发；
/// - 门禁密码不落盘，只存有到期时间的 Cookie 值；
/// - 业务账号密码绝不当作门禁凭据发送。
abstract final class TestGate {
  static const String cookieName = "skyworks_test_access";

  static const Set<String> _hosts = <String>{
    "skyworksjp.com",
    "www.skyworksjp.com",
  };

  /// 给定 API 根地址，返回需要门禁的源（`https://host/`）；不在白名单内返回 null。
  static Uri? originFor(String apiBaseUrl) {
    final uri = Uri.tryParse(apiBaseUrl);
    if (uri == null || uri.scheme != "https" || uri.userInfo.isNotEmpty) {
      return null;
    }
    final host = uri.host.toLowerCase();
    final defaultPort = !uri.hasPort || uri.port == 443;
    final apiPath = uri.path == "/api" || uri.path == "/api/";
    if (!_hosts.contains(host) || !defaultPort || !apiPath) return null;
    return Uri(scheme: "https", host: host, path: "/");
  }
}

/// 门禁 Cookie 的内存缓存 + 持久化。
///
/// 拦截器每个请求都要同步判断带不带 Cookie，所以启动时 [load] 一次进内存。
class TestGateStore {
  TestGateStore({required SecureStorage storage, required Uri? origin})
    : _storage = storage,
      _origin = origin;

  final SecureStorage _storage;
  final Uri? _origin;

  String? _value;
  DateTime? _expiresAt;

  /// 需要门禁的源；当前 API 不在白名单内时为 null。
  Uri? get origin => _origin;

  /// 当前 API 是否需要门禁（决定登录页是否显示门禁输入）。
  bool get isRequired => _origin != null;

  /// 是否持有未过期的门禁 Cookie。
  bool get hasValidAccess =>
      _value != null &&
      _expiresAt != null &&
      _expiresAt!.isAfter(DateTime.now());

  /// 冷启动读取已保存的门禁 Cookie。读不出来就当没有，登录时再要。
  Future<void> load() async {
    final origin = _origin;
    if (origin == null) return;
    final raw = await _storage.readGateAccess(origin.toString());
    if (raw == null) return;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      _value = map["value"] as String?;
      _expiresAt = DateTime.tryParse(map["expiresAt"] as String? ?? "");
    } on Object {
      _value = null;
      _expiresAt = null;
    }
  }

  Future<void> save(String value, DateTime expiresAt) async {
    final origin = _origin;
    if (origin == null) return;
    _value = value;
    _expiresAt = expiresAt;
    await _storage.writeGateAccess(
      origin.toString(),
      jsonEncode(<String, String>{
        "value": value,
        "expiresAt": expiresAt.toUtc().toIso8601String(),
      }),
    );
  }

  /// 给某个请求地址取 `Cookie` 头的值；不该带（非门禁源 / 已过期）时返回 null。
  String? cookieHeaderFor(Uri requestUri) {
    final origin = _origin;
    if (origin == null || !hasValidAccess) return null;
    final sameOrigin =
        requestUri.scheme == origin.scheme &&
        requestUri.host.toLowerCase() == origin.host &&
        (!requestUri.hasPort || requestUri.port == 443);
    return sameOrigin ? "${TestGate.cookieName}=$_value" : null;
  }
}

/// 门禁认证客户端：用门禁账号对门禁源发一次 Basic 请求，换回访问 Cookie。
class TestGateClient {
  TestGateClient({required TestGateStore store, required Dio dio})
    : _store = store,
      _dio = dio;

  final TestGateStore _store;

  /// 无拦截器、不跟随重定向的裸 Dio：门禁请求不该带业务令牌，也不该被信封解包。
  final Dio _dio;

  /// 认证门禁。
  ///
  /// - 当前 API 不需要门禁：直接返回。
  /// - 账号密码都留空：复用已保存的 Cookie（过没过期由后续请求的 401 说了算）。
  /// - 只填一半 / 账号含冒号（Basic 编码会被截断）/ 门禁拒绝：抛 [TestGateRequiredException]。
  Future<void> authenticate({
    required String username,
    required String password,
    required Uri? origin,
  }) async {
    if (origin == null) return;
    final user = username.trim();
    if (user.isEmpty && password.isEmpty) return;
    if (user.isEmpty || password.isEmpty || user.contains(":")) {
      throw const TestGateRequiredException();
    }

    final Response<dynamic> response;
    try {
      response = await _dio.getUri<dynamic>(
        origin,
        options: Options(
          headers: <String, String>{
            "Authorization":
                "Basic ${base64Encode(utf8.encode("$user:$password"))}",
          },
          followRedirects: false,
          // 自己判状态码：门禁失败是 401，不该被 Dio 当异常抛成网络错误。
          validateStatus: (_) => true,
          responseType: ResponseType.plain,
        ),
      );
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => const TimeoutException(),
        _ => const NetworkException(),
      };
    }
    if (response.statusCode != 200) throw const TestGateRequiredException();

    final cookie = _parseAccessCookie(
      response.headers.map["set-cookie"] ?? const <String>[],
      origin.host,
    );
    if (cookie == null || !cookie.expiresAt.isAfter(DateTime.now())) {
      throw const TestGateRequiredException();
    }
    await _store.save(cookie.value, cookie.expiresAt);
  }

  /// 从 `Set-Cookie` 里挑出合格的门禁 Cookie。
  ///
  /// 合格 = 名字对、`Secure` + `HttpOnly`、`Path=/`、域名就是门禁源本身、带到期时间。
  /// 少任何一项都不收：门禁 Cookie 的属性是安全边界的一部分，宽松解析等于自己开后门。
  static _GateCookie? _parseAccessCookie(List<String> headers, String host) {
    for (final header in headers) {
      final parts = header.split(";").map((p) => p.trim()).toList();
      if (parts.isEmpty) continue;
      final nameValue = parts.first.split("=");
      if (nameValue.length < 2 || nameValue.first != TestGate.cookieName) {
        continue;
      }
      final value = parts.first.substring(TestGate.cookieName.length + 1);

      var secure = false;
      var httpOnly = false;
      var path = "";
      String? domain;
      DateTime? expires;
      int? maxAge;
      for (final attribute in parts.skip(1)) {
        final index = attribute.indexOf("=");
        final key = (index < 0 ? attribute : attribute.substring(0, index))
            .toLowerCase();
        final attrValue = index < 0 ? "" : attribute.substring(index + 1);
        switch (key) {
          case "secure":
            secure = true;
          case "httponly":
            httpOnly = true;
          case "path":
            path = attrValue;
          case "domain":
            domain = attrValue.toLowerCase().replaceFirst(RegExp(r"^\."), "");
          case "expires":
            expires = _parseHttpDate(attrValue);
          case "max-age":
            maxAge = int.tryParse(attrValue);
        }
      }
      final domainOk = domain == null || domain == host;
      // Max-Age 优先于 Expires（RFC 6265 §5.3）。
      final expiresAt = maxAge != null
          ? DateTime.now().add(Duration(seconds: maxAge))
          : expires;
      if (value.isEmpty ||
          !secure ||
          !httpOnly ||
          path != "/" ||
          !domainOk ||
          expiresAt == null) {
        continue;
      }
      return _GateCookie(value: value, expiresAt: expiresAt);
    }
    return null;
  }

  /// 解析 RFC 1123 时间（`Wed, 21 Oct 2026 07:28:00 GMT`）。不用 dart:io 的 HttpDate，
  /// 是为了让 core/network 不绑死在有 dart:io 的平台上。
  static DateTime? _parseHttpDate(String value) {
    try {
      return DateFormat(
        "EEE, dd MMM yyyy HH:mm:ss 'GMT'",
        "en_US",
      ).parseUtc(value.replaceAll("-", " "));
    } on FormatException {
      return null;
    }
  }
}

class _GateCookie {
  const _GateCookie({required this.value, required this.expiresAt});

  final String value;
  final DateTime expiresAt;
}
