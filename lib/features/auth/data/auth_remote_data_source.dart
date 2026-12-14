import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/data/dto/index.dart";

/// Auth 远程数据源：只发原始请求、拿信封解包后的 `data`，**不做领域映射**。
///
/// 端点对齐 `agent/service/auth/auth.api.md` v3（BB 员工会话接口）。
/// 路径不带前导斜杠，拼在 `Env.apiBaseUrl` 之后。
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._client);

  final DioClient _client;

  static const String _login = "auth/login";
  static const String _me = "auth/me";
  static const String _logout = "auth/logout";
  static const String _profile = "management/profile";
  static const String _rules = "management/rules";
  static const String _password = "management/profile/password";
  static const String _statisticsMode = "management/statistics/mode";

  Future<Map<String, dynamic>> login(LoginRequestDto body) =>
      _client.post<Map<String, dynamic>>(_login, data: body.toJson());

  Future<Map<String, dynamic>> me() => _client.get<Map<String, dynamic>>(_me);

  Future<Map<String, dynamic>> profile() =>
      _client.get<Map<String, dynamic>>(_profile);

  Future<Map<String, dynamic>> rules() =>
      _client.get<Map<String, dynamic>>(_rules);

  /// 吊销当前会话。需鉴权头（拦截器注入），响应 `data` 为 null。
  Future<void> logout() async {
    await _client.post<dynamic>(_logout, data: const <String, dynamic>{});
  }

  /// 本人的统计口径与管理模式。
  /// 员工头像字节（需业务令牌）。
  Future<List<int>> avatar(String path, Map<String, String> query) =>
      _client.getBytes(path, query: query);

  Future<Map<String, dynamic>> statisticsMode() =>
      _client.get<Map<String, dynamic>>(_statisticsMode);

  /// 本人改密。成功后 BB 吊销该账号**全部**会话，调用方必须随即本地登出。
  Future<void> changePassword(PasswordChangeRequestDto body) async {
    await _client.put<dynamic>(_password, data: body.toJson());
  }
}
