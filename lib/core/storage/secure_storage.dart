import "package:flutter_secure_storage/flutter_secure_storage.dart";

/// 敏感数据安全存储封装（iOS Keychain / Android Keystore 加密）。
///
/// 为什么单独封装：对外只暴露语义化方法，隐藏 key 常量与底层插件，避免 key 拼写漂移；
/// 登出时统一 `clear()` 清空会话。切勿用 SharedPreferences 明文存敏感数据（skill 10）。
///
/// 令牌策略（对齐 CC）：BB 只发一枚带到期时间的 accessToken，没有 refreshToken，
/// 所以**令牌本身要落盘**才能在冷启动后恢复会话；到期后由启动流程丢弃。
/// 首次登录被要求改密时签发的受限令牌**只放内存**，不走这里（见 AuthController）。
class SecureStorage {
  const SecureStorage(this._storage);

  final FlutterSecureStorage _storage;

  // 存储 key 常量集中在此，业务不直接接触。
  static const String _kSessionToken = "session_access_token";
  static const String _kSessionExpiresAt = "session_expires_at";
  static const String _kRememberedUsername = "login_remembered_username";
  static const String _kBiometricUsername = "biometric_login_username";
  static const String _kBiometricPassword = "biometric_login_password";
  static const String _kGatePrefix = "test_gate_access.";
  static const String _kDockPrefix = "dock_modules.";

  // 旧版本（C 端预约 app）留下的会话键：登出时顺手清掉，不再写入。
  static const String _kLegacyRefreshToken = "refresh_token";
  static const String _kLegacyUser = "auth_user";

  // 应用偏好（非敏感，只是**没必要为几个字符串再引一个存储库**）。
  static const String _kThemeMode = "app_theme_mode";
  static const String _kLocale = "app_locale";

  /// 生物识别登录凭据的钥匙串可访问性：设备必须设了锁屏密码、且只在本机有效
  /// （不随 iCloud 钥匙串 / 备份迁移到别的设备），对应 CC 的
  /// `WhenPasscodeSetThisDeviceOnly`。
  // TODO(auth): flutter_secure_storage 9.x 不支持 `biometryCurrentSet` 访问控制，
  //   读取前的生物识别校验目前由 local_auth 在应用层完成——人脸/指纹集合变化后
  //   凭据**不会**像 CC 那样自动失效。升到 10.x（支持 accessControlFlags）后补上。
  static const IOSOptions _biometricIosOptions = IOSOptions(
    accessibility: KeychainAccessibility.passcode,
  );

  // ───────────────────────── 业务会话 ─────────────────────────

  /// 读取持久化会话；任一字段缺失视为没有会话。
  Future<StoredSession?> readSession() async {
    final token = await _storage.read(key: _kSessionToken);
    final expiresAt = await _storage.read(key: _kSessionExpiresAt);
    if (token == null || token.isEmpty || expiresAt == null) return null;
    return StoredSession(accessToken: token, expiresAt: expiresAt);
  }

  Future<void> writeSession(StoredSession session) async {
    await _storage.write(key: _kSessionToken, value: session.accessToken);
    await _storage.write(key: _kSessionExpiresAt, value: session.expiresAt);
  }

  // ───────────────────────── 登录记忆 ─────────────────────────

  /// 上次成功登录的账号（只在真实登录成功后写入；密码不写这里）。
  Future<String?> readRememberedUsername() =>
      _storage.read(key: _kRememberedUsername);

  Future<void> writeRememberedUsername(String value) =>
      _storage.write(key: _kRememberedUsername, value: value);

  /// 读取生物识别登录凭据。**调用前必须已通过 local_auth 校验**。
  Future<BiometricCredential?> readBiometricCredential() async {
    final username = await _storage.read(
      key: _kBiometricUsername,
      iOptions: _biometricIosOptions,
    );
    final password = await _storage.read(
      key: _kBiometricPassword,
      iOptions: _biometricIosOptions,
    );
    if (username == null || password == null) return null;
    return BiometricCredential(username: username, password: password);
  }

  /// 是否存有生物识别凭据（只读账号，不读密码，不需要先过生物识别）。
  Future<String?> readBiometricUsername() =>
      _storage.read(key: _kBiometricUsername, iOptions: _biometricIosOptions);

  Future<void> writeBiometricCredential(BiometricCredential credential) async {
    await _storage.write(
      key: _kBiometricUsername,
      value: credential.username,
      iOptions: _biometricIosOptions,
    );
    await _storage.write(
      key: _kBiometricPassword,
      value: credential.password,
      iOptions: _biometricIosOptions,
    );
  }

  Future<void> deleteBiometricCredential() async {
    await _storage.delete(
      key: _kBiometricUsername,
      iOptions: _biometricIosOptions,
    );
    await _storage.delete(
      key: _kBiometricPassword,
      iOptions: _biometricIosOptions,
    );
  }

  // ───────────────────────── 测试站门禁 ─────────────────────────

  /// 读取某个 HTTPS 源的门禁 Cookie。只存 Cookie 值与到期时间，门禁密码不落盘。
  Future<String?> readGateAccess(String origin) =>
      _storage.read(key: "$_kGatePrefix$origin");

  Future<void> writeGateAccess(String origin, String encoded) =>
      _storage.write(key: "$_kGatePrefix$origin", value: encoded);

  // ───────────────────────── 底栏定制 ─────────────────────────

  /// 某个账号保存的底栏模块（逗号分隔的模块码）；null 表示用身份默认值。
  Future<String?> readDockModules(String accountId) =>
      _storage.read(key: "$_kDockPrefix$accountId");

  Future<void> writeDockModules(String accountId, String value) =>
      _storage.write(key: "$_kDockPrefix$accountId", value: value);

  Future<void> deleteDockModules(String accountId) =>
      _storage.delete(key: "$_kDockPrefix$accountId");

  // ───────────────────────── 应用偏好 ─────────────────────────

  /// 读取深浅色偏好；没选过时返回 null（由调用方回落默认）。
  Future<String?> readThemeMode() => _storage.read(key: _kThemeMode);

  Future<void> writeThemeMode(String value) =>
      _storage.write(key: _kThemeMode, value: value);

  /// 读取界面语言码；返回 null 表示跟随系统。
  Future<String?> readLocale() => _storage.read(key: _kLocale);

  /// 写入界面语言码。传 null＝改回跟随系统，此时**删除**而不是写空串——
  /// "没有这一项"和"这一项是空的"必须是同一种状态，否则读回来还得再判一次空。
  Future<void> writeLocale(String? value) => value == null
      ? _storage.delete(key: _kLocale)
      : _storage.write(key: _kLocale, value: value);

  /// 清空会话（登出 / 会话失效时调用）。
  ///
  /// ⚠️ 逐项删而不是 `deleteAll()`：主题、语言、记住的账号、生物识别凭据、
  /// 门禁 Cookie、底栏定制都**不是会话数据**。一登出就全抹掉，下次登录界面全变回默认、
  /// Face ID 也用不了，用户只会觉得 app 在抽风。
  Future<void> clear() async {
    await _storage.delete(key: _kSessionToken);
    await _storage.delete(key: _kSessionExpiresAt);
    await _storage.delete(key: _kLegacyRefreshToken);
    await _storage.delete(key: _kLegacyUser);
  }
}

/// 持久化的业务会话。`expiresAt` 保留服务端原样的 ISO-8601 串。
class StoredSession {
  const StoredSession({required this.accessToken, required this.expiresAt});

  final String accessToken;
  final String expiresAt;

  /// 是否已过期。解析不了的时间一律当过期——宁可让人重新登录一次，
  /// 也不拿一枚说不清期限的令牌去打接口。
  bool isExpiredAt(DateTime now) {
    final parsed = DateTime.tryParse(expiresAt);
    return parsed == null || !parsed.isAfter(now);
  }
}

/// 生物识别登录用的账号密码。只存本机安全存储，从不上传。
class BiometricCredential {
  const BiometricCredential({required this.username, required this.password});

  final String username;
  final String password;
}
