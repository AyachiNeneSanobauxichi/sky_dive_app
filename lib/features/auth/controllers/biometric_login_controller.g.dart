// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biometric_login_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 设备生物识别 DI。

@ProviderFor(biometricAuthenticator)
final biometricAuthenticatorProvider = BiometricAuthenticatorProvider._();

/// 设备生物识别 DI。

final class BiometricAuthenticatorProvider
    extends
        $FunctionalProvider<
          BiometricAuthenticator,
          BiometricAuthenticator,
          BiometricAuthenticator
        >
    with $Provider<BiometricAuthenticator> {
  /// 设备生物识别 DI。
  BiometricAuthenticatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricAuthenticatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricAuthenticatorHash();

  @$internal
  @override
  $ProviderElement<BiometricAuthenticator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BiometricAuthenticator create(Ref ref) {
    return biometricAuthenticator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BiometricAuthenticator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BiometricAuthenticator>(value),
    );
  }
}

String _$biometricAuthenticatorHash() =>
    r'4e8172d89a0c0b7c66558b0ed6dccfe59b808e09';

/// 登录页预填的账号：上次真实登录成功的那个（只在登录成功后写入）。

@ProviderFor(rememberedUsername)
final rememberedUsernameProvider = RememberedUsernameProvider._();

/// 登录页预填的账号：上次真实登录成功的那个（只在登录成功后写入）。

final class RememberedUsernameProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, FutureOr<String?>>
    with $FutureModifier<String?>, $FutureProvider<String?> {
  /// 登录页预填的账号：上次真实登录成功的那个（只在登录成功后写入）。
  RememberedUsernameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rememberedUsernameProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rememberedUsernameHash();

  @$internal
  @override
  $FutureProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String?> create(Ref ref) {
    return rememberedUsername(ref);
  }
}

String _$rememberedUsernameHash() =>
    r'270e5821c85424f5daf331b178f8d909d96130d0';

/// 生物识别登录控制器（对齐 CC `BiometricLoginKeychain` + 登录页的两段逻辑）。
///
/// 生物识别**只解锁本机保存的账号密码**，真正的登录仍由 `AuthController.signIn`
/// 走 `auth/login`——改密、停用、权限一个校验都不会被绕过。

@ProviderFor(BiometricLoginController)
final biometricLoginControllerProvider = BiometricLoginControllerProvider._();

/// 生物识别登录控制器（对齐 CC `BiometricLoginKeychain` + 登录页的两段逻辑）。
///
/// 生物识别**只解锁本机保存的账号密码**，真正的登录仍由 `AuthController.signIn`
/// 走 `auth/login`——改密、停用、权限一个校验都不会被绕过。
final class BiometricLoginControllerProvider
    extends
        $AsyncNotifierProvider<BiometricLoginController, BiometricLoginState> {
  /// 生物识别登录控制器（对齐 CC `BiometricLoginKeychain` + 登录页的两段逻辑）。
  ///
  /// 生物识别**只解锁本机保存的账号密码**，真正的登录仍由 `AuthController.signIn`
  /// 走 `auth/login`——改密、停用、权限一个校验都不会被绕过。
  BiometricLoginControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricLoginControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricLoginControllerHash();

  @$internal
  @override
  BiometricLoginController create() => BiometricLoginController();
}

String _$biometricLoginControllerHash() =>
    r'c840cc47fc4e025aa34be8cc1239597950d9cf13';

/// 生物识别登录控制器（对齐 CC `BiometricLoginKeychain` + 登录页的两段逻辑）。
///
/// 生物识别**只解锁本机保存的账号密码**，真正的登录仍由 `AuthController.signIn`
/// 走 `auth/login`——改密、停用、权限一个校验都不会被绕过。

abstract class _$BiometricLoginController
    extends $AsyncNotifier<BiometricLoginState> {
  FutureOr<BiometricLoginState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<BiometricLoginState>, BiometricLoginState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BiometricLoginState>, BiometricLoginState>,
              AsyncValue<BiometricLoginState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
