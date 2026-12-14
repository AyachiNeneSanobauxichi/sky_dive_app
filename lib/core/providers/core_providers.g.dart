// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 安全存储单例：会话令牌、门禁 Cookie、生物识别凭据与偏好的读写入口。

@ProviderFor(secureStorage)
final secureStorageProvider = SecureStorageProvider._();

/// 安全存储单例：会话令牌、门禁 Cookie、生物识别凭据与偏好的读写入口。

final class SecureStorageProvider
    extends $FunctionalProvider<SecureStorage, SecureStorage, SecureStorage>
    with $Provider<SecureStorage> {
  /// 安全存储单例：会话令牌、门禁 Cookie、生物识别凭据与偏好的读写入口。
  SecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHash();

  @$internal
  @override
  $ProviderElement<SecureStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SecureStorage create(Ref ref) {
    return secureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SecureStorage>(value),
    );
  }
}

String _$secureStorageHash() => r'bdb93d61ae823ea072ad30026274e0d98d8cef4a';

/// 内存态 accessToken 持有者。

@ProviderFor(accessTokenStore)
final accessTokenStoreProvider = AccessTokenStoreProvider._();

/// 内存态 accessToken 持有者。

final class AccessTokenStoreProvider
    extends
        $FunctionalProvider<
          AccessTokenStore,
          AccessTokenStore,
          AccessTokenStore
        >
    with $Provider<AccessTokenStore> {
  /// 内存态 accessToken 持有者。
  AccessTokenStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accessTokenStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accessTokenStoreHash();

  @$internal
  @override
  $ProviderElement<AccessTokenStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AccessTokenStore create(Ref ref) {
    return accessTokenStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccessTokenStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccessTokenStore>(value),
    );
  }
}

String _$accessTokenStoreHash() => r'4f4b41e3c30cf4ebfa18da2d9a32a664acd45ae8';

/// 当前界面语言对应的 `Accept-Language`（由 app.dart 写入）。

@ProviderFor(acceptLanguageStore)
final acceptLanguageStoreProvider = AcceptLanguageStoreProvider._();

/// 当前界面语言对应的 `Accept-Language`（由 app.dart 写入）。

final class AcceptLanguageStoreProvider
    extends
        $FunctionalProvider<
          AcceptLanguageStore,
          AcceptLanguageStore,
          AcceptLanguageStore
        >
    with $Provider<AcceptLanguageStore> {
  /// 当前界面语言对应的 `Accept-Language`（由 app.dart 写入）。
  AcceptLanguageStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'acceptLanguageStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$acceptLanguageStoreHash();

  @$internal
  @override
  $ProviderElement<AcceptLanguageStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AcceptLanguageStore create(Ref ref) {
    return acceptLanguageStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AcceptLanguageStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AcceptLanguageStore>(value),
    );
  }
}

String _$acceptLanguageStoreHash() =>
    r'75227ef5bb9dc05ac0fb28ff01ef2022324de796';

/// 鉴权事件通道：拦截器广播「会话失效」，业务层订阅后翻转登录态（core 不反依赖 feature）。

@ProviderFor(authEvents)
final authEventsProvider = AuthEventsProvider._();

/// 鉴权事件通道：拦截器广播「会话失效」，业务层订阅后翻转登录态（core 不反依赖 feature）。

final class AuthEventsProvider
    extends $FunctionalProvider<AuthEvents, AuthEvents, AuthEvents>
    with $Provider<AuthEvents> {
  /// 鉴权事件通道：拦截器广播「会话失效」，业务层订阅后翻转登录态（core 不反依赖 feature）。
  AuthEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authEventsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authEventsHash();

  @$internal
  @override
  $ProviderElement<AuthEvents> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthEvents create(Ref ref) {
    return authEvents(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthEvents value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthEvents>(value),
    );
  }
}

String _$authEventsHash() => r'69826f28c010bef837672f24901439e4dc4eca9e';

/// 测试站门禁 Cookie 缓存。当前 API 不在门禁白名单内时 `isRequired == false`，什么都不做。

@ProviderFor(testGateStore)
final testGateStoreProvider = TestGateStoreProvider._();

/// 测试站门禁 Cookie 缓存。当前 API 不在门禁白名单内时 `isRequired == false`，什么都不做。

final class TestGateStoreProvider
    extends $FunctionalProvider<TestGateStore, TestGateStore, TestGateStore>
    with $Provider<TestGateStore> {
  /// 测试站门禁 Cookie 缓存。当前 API 不在门禁白名单内时 `isRequired == false`，什么都不做。
  TestGateStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'testGateStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$testGateStoreHash();

  @$internal
  @override
  $ProviderElement<TestGateStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TestGateStore create(Ref ref) {
    return testGateStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TestGateStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TestGateStore>(value),
    );
  }
}

String _$testGateStoreHash() => r'c5d5e45f87c8376199397971a7df00e73a6478c3';

/// 测试站门禁认证客户端。用独立的裸 Dio：门禁请求不该带业务令牌，也不该走信封解包。

@ProviderFor(testGateClient)
final testGateClientProvider = TestGateClientProvider._();

/// 测试站门禁认证客户端。用独立的裸 Dio：门禁请求不该带业务令牌，也不该走信封解包。

final class TestGateClientProvider
    extends $FunctionalProvider<TestGateClient, TestGateClient, TestGateClient>
    with $Provider<TestGateClient> {
  /// 测试站门禁认证客户端。用独立的裸 Dio：门禁请求不该带业务令牌，也不该走信封解包。
  TestGateClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'testGateClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$testGateClientHash();

  @$internal
  @override
  $ProviderElement<TestGateClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TestGateClient create(Ref ref) {
    return testGateClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TestGateClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TestGateClient>(value),
    );
  }
}

String _$testGateClientHash() => r'3f77f36c715e0f6a58b87a5e4ca2039ce7916bc5';

/// 全局唯一的业务 Dio 实例（指向 BB）。
///
/// 拦截器顺序：鉴权(注入头 / 识别会话失效) → 解包(信封) → 错误映射 → 日志(仅 debug)。
/// ErrorInterceptor 必须在 ResponseInterceptor 之后，才能接住后者 reject 出的业务错误。

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// 全局唯一的业务 Dio 实例（指向 BB）。
///
/// 拦截器顺序：鉴权(注入头 / 识别会话失效) → 解包(信封) → 错误映射 → 日志(仅 debug)。
/// ErrorInterceptor 必须在 ResponseInterceptor 之后，才能接住后者 reject 出的业务错误。

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// 全局唯一的业务 Dio 实例（指向 BB）。
  ///
  /// 拦截器顺序：鉴权(注入头 / 识别会话失效) → 解包(信封) → 错误映射 → 日志(仅 debug)。
  /// ErrorInterceptor 必须在 ResponseInterceptor 之后，才能接住后者 reject 出的业务错误。
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'38b18bfc3c61f6ce5ea571684b43e7795588c7d2';

/// 业务网络访问门面：业务层只依赖 `DioClient`，不直接接触 `Dio`。

@ProviderFor(dioClient)
final dioClientProvider = DioClientProvider._();

/// 业务网络访问门面：业务层只依赖 `DioClient`，不直接接触 `Dio`。

final class DioClientProvider
    extends $FunctionalProvider<DioClient, DioClient, DioClient>
    with $Provider<DioClient> {
  /// 业务网络访问门面：业务层只依赖 `DioClient`，不直接接触 `Dio`。
  DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<DioClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DioClient create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioClient>(value),
    );
  }
}

String _$dioClientHash() => r'59364afefb19d370a6a50d4a6c191be4061ff9a6';

/// 第三方公开接口（如 Open-Meteo 天气）的网络门面。
///
/// 与 [dioClient] 分开是安全要求：这条通道**没有**鉴权拦截器，业务令牌、门禁 Cookie
/// 永远不会被发到第三方；也没有 BB 信封解包，响应原样返回。

@ProviderFor(publicDioClient)
final publicDioClientProvider = PublicDioClientProvider._();

/// 第三方公开接口（如 Open-Meteo 天气）的网络门面。
///
/// 与 [dioClient] 分开是安全要求：这条通道**没有**鉴权拦截器，业务令牌、门禁 Cookie
/// 永远不会被发到第三方；也没有 BB 信封解包，响应原样返回。

final class PublicDioClientProvider
    extends $FunctionalProvider<DioClient, DioClient, DioClient>
    with $Provider<DioClient> {
  /// 第三方公开接口（如 Open-Meteo 天气）的网络门面。
  ///
  /// 与 [dioClient] 分开是安全要求：这条通道**没有**鉴权拦截器，业务令牌、门禁 Cookie
  /// 永远不会被发到第三方；也没有 BB 信封解包，响应原样返回。
  PublicDioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'publicDioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$publicDioClientHash();

  @$internal
  @override
  $ProviderElement<DioClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DioClient create(Ref ref) {
    return publicDioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioClient>(value),
    );
  }
}

String _$publicDioClientHash() => r'43475f9b4bdd5ac85d5034f2d119736f26596282';
