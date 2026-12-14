import "package:dio/dio.dart";
import "package:sky_dive/core/network/accept_language_store.dart";
import "package:sky_dive/core/network/access_token_store.dart";
import "package:sky_dive/core/network/auth_events.dart";
import "package:sky_dive/core/network/test_gate.dart";

/// 鉴权拦截器。
///
/// 职责：
/// - **注入**：`Accept-Language`（BB 据此本地化错误文案）、`Authorization: Bearer`
///   （来自内存态 [AccessTokenStore]）、测试站门禁 Cookie（仅白名单源，见 [TestGateStore]）。
/// - **会话失效**：带着令牌的请求收到 401（且不是门禁的 Basic 401）→ 清内存令牌并广播
///   [AuthEvents.notifyUnauthorized]，由 AuthController 翻转登录态。
///
/// BB 没有 refreshToken，所以这里**不做**静默刷新与重放：令牌失效就是要重新登录。
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required AccessTokenStore tokenStore,
    required AcceptLanguageStore languageStore,
    required TestGateStore gateStore,
    required AuthEvents events,
  }) : _tokenStore = tokenStore,
       _languageStore = languageStore,
       _gateStore = gateStore,
       _events = events;

  final AccessTokenStore _tokenStore;
  final AcceptLanguageStore _languageStore;
  final TestGateStore _gateStore;
  final AuthEvents _events;

  /// 本次请求发送时带的令牌，放进 `extra` 里供 [onError] 比对。
  static const String _kSentToken = "auth_sent_token";

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers["Accept-Language"] = _languageStore.value;
    final token = _tokenStore.token;
    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
      options.extra[_kSentToken] = token;
    }
    final cookie = _gateStore.cookieHeaderFor(options.uri);
    if (cookie != null) options.headers["Cookie"] = cookie;
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    final sentToken = err.requestOptions.extra[_kSentToken];
    final isSessionRejected =
        response?.statusCode == 401 &&
        !isTestGateChallenge(response) &&
        sentToken is String &&
        // 只有"当前这枚令牌"被拒才算失效：退出 / 换账号之后才回来的旧请求，
        // 不能把刚登录的新会话一起踢掉（对应 CC 的 token == credential 比对）。
        sentToken == _tokenStore.token;
    if (isSessionRejected) {
      _tokenStore.clear();
      _events.notifyUnauthorized();
    }
    handler.next(err);
  }

  /// 反向代理门禁的 401 带 `WWW-Authenticate: Basic`，BB 自己的 401 不带。
  static bool isTestGateChallenge(Response<dynamic>? response) =>
      response?.headers
          .value("www-authenticate")
          ?.toLowerCase()
          .contains("basic") ==
      true;

  /// 这个请求发出时是否带了业务令牌（区分"登录失败"与"会话失效"）。
  static bool sentWithToken(RequestOptions options) =>
      options.extra[_kSentToken] is String;
}
