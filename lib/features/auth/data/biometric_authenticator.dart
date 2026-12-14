import "package:local_auth/local_auth.dart";

/// 设备生物识别（Face ID / 指纹）的薄封装。
///
/// 只回答两件事："这台设备能不能用生物识别"、"刚才这次验证过没过"。
/// 它**不是**登录：通过之后只是解锁本机保存的账号密码，真正的登录仍走 `auth/login`，
/// 改密、权限、账号停用这些校验一个都不会被绕过。
class BiometricAuthenticator {
  BiometricAuthenticator([LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// 设备支持且已录入至少一种生物特征。
  Future<bool> isAvailable() async {
    try {
      if (!await _auth.isDeviceSupported()) return false;
      if (!await _auth.canCheckBiometrics) return false;
      return (await _auth.getAvailableBiometrics()).isNotEmpty;
    } on Object {
      return false;
    }
  }

  /// 发起一次生物识别。用户取消 / 系统取消返回 [BiometricResult.cancelled]（不提示错误），
  /// 其余失败返回 [BiometricResult.unavailable]。
  Future<BiometricResult> authenticate(String reason) async {
    try {
      final ok = await _auth.authenticate(
        localizedReason: reason,
        // 只认生物特征，不退回设备密码：退回设备密码等于"知道锁屏密码就能登业务账号"。
        biometricOnly: true,
      );
      return ok ? BiometricResult.success : BiometricResult.cancelled;
    } on LocalAuthException catch (e) {
      return switch (e.code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.timeout => BiometricResult.cancelled,
        _ => BiometricResult.unavailable,
      };
    } on Object {
      return BiometricResult.unavailable;
    }
  }
}

enum BiometricResult { success, cancelled, unavailable }
