/// 内存态 accessToken 持有者。
///
/// 拦截器每个请求都要同步取令牌，不能每次去读安全存储；所以内存里放一份，
/// 由 AuthController 在登录 / 恢复会话时写入、登出 / 失效时清空。
/// 持久化（冷启动恢复）见 `SecureStorage.writeSession`。
class AccessTokenStore {
  String? _token;

  /// 当前内存中的 accessToken；未登录时为 null。
  String? get token => _token;

  bool get hasToken => _token != null && _token!.isNotEmpty;

  void set(String token) => _token = token;

  void clear() => _token = null;
}
