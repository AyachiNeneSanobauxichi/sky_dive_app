import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/core/storage/index.dart";
import "package:sky_dive/features/auth/data/index.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "biometric_login_controller.g.dart";

/// 设备生物识别 DI。
@Riverpod(keepAlive: true)
BiometricAuthenticator biometricAuthenticator(Ref ref) =>
    BiometricAuthenticator();

/// 登录页预填的账号：上次真实登录成功的那个（只在登录成功后写入）。
@riverpod
Future<String?> rememberedUsername(Ref ref) =>
    ref.watch(secureStorageProvider).readRememberedUsername();

/// 生物识别登录的可用状态。
class BiometricLoginState {
  const BiometricLoginState({
    required this.isAvailable,
    required this.rememberedUsername,
  });

  /// 设备支持且已录入生物特征。
  final bool isAvailable;

  /// 保存了生物识别凭据的账号；null 表示还没保存过。
  final String? rememberedUsername;

  /// 是否给出"用 Face ID 登录"入口。
  bool get canOffer => isAvailable && rememberedUsername != null;

  /// 输入框里的账号是否就是保存过凭据的那一个（不区分大小写，与 CC 一致）。
  /// 账号对不上时不解锁——免得用 A 的脸登进 B 的账号。
  bool matches(String username) =>
      rememberedUsername != null &&
      rememberedUsername!.toLowerCase() == username.trim().toLowerCase();
}

/// 一次生物识别解锁的结果。
sealed class BiometricUnlock {
  const BiometricUnlock();
}

final class BiometricUnlocked extends BiometricUnlock {
  const BiometricUnlocked(this.credential);
  final BiometricCredential credential;
}

/// 用户 / 系统取消：不提示错误，留在登录页即可。
final class BiometricCancelled extends BiometricUnlock {
  const BiometricCancelled();
}

/// 凭据读不到或生物识别不可用：提示改用密码登录。
final class BiometricUnavailable extends BiometricUnlock {
  const BiometricUnavailable();
}

/// 生物识别登录控制器（对齐 CC `BiometricLoginKeychain` + 登录页的两段逻辑）。
///
/// 生物识别**只解锁本机保存的账号密码**，真正的登录仍由 `AuthController.signIn`
/// 走 `auth/login`——改密、停用、权限一个校验都不会被绕过。
@riverpod
class BiometricLoginController extends _$BiometricLoginController {
  BiometricAuthenticator get _authenticator =>
      ref.read(biometricAuthenticatorProvider);
  SecureStorage get _storage => ref.read(secureStorageProvider);

  @override
  Future<BiometricLoginState> build() async {
    final available = await _authenticator.isAvailable();
    String? username;
    try {
      username = await _storage.readBiometricUsername();
    } on Object {
      username = null;
    }
    return BiometricLoginState(
      isAvailable: available,
      rememberedUsername: username,
    );
  }

  /// 密码登录成功后保存凭据，供下次生物识别登录。
  ///
  /// 设备不支持时什么都不做并返回 true；写入失败返回 false（调用方提示"下次请用密码"），
  /// **不影响**本次已经成功的登录。
  Future<bool> remember({
    required String username,
    required String password,
  }) async {
    final current = state.value ?? await future;
    if (!current.isAvailable) return true;
    try {
      await _storage.writeBiometricCredential(
        BiometricCredential(username: username.trim(), password: password),
      );
      state = AsyncData(
        BiometricLoginState(
          isAvailable: true,
          rememberedUsername: username.trim(),
        ),
      );
      return true;
    } on Object {
      return false;
    }
  }

  /// 发起生物识别并读取凭据。
  Future<BiometricUnlock> unlock(String reason) async {
    final result = await _authenticator.authenticate(reason);
    switch (result) {
      case BiometricResult.cancelled:
        return const BiometricCancelled();
      case BiometricResult.unavailable:
        return const BiometricUnavailable();
      case BiometricResult.success:
        break;
    }
    try {
      final credential = await _storage.readBiometricCredential();
      if (credential != null) return BiometricUnlocked(credential);
    } on Object {
      // 读不出来按"凭据失效"处理。
    }
    // 凭据丢了（被系统清掉 / 设备换过锁屏）：撤掉入口，别让用户反复点一个必然失败的按钮。
    await _forget();
    return const BiometricUnavailable();
  }

  Future<void> _forget() async {
    try {
      await _storage.deleteBiometricCredential();
    } on Object {
      // 删除失败不影响结论。
    }
    final current = state.value;
    if (current != null) {
      state = AsyncData(
        BiometricLoginState(
          isAvailable: current.isAvailable,
          rememberedUsername: null,
        ),
      );
    }
  }
}
