import "package:dio/dio.dart";
import "package:flutter/foundation.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:sky_dive/core/config/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/core/storage/index.dart";
import "package:pretty_dio_logger/pretty_dio_logger.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "core_providers.g.dart";

// 本文件全部用 @Riverpod(keepAlive: true) 而非裸 @riverpod：这些都是全局单例，
// 一旦 autoDispose，监听者归零时会被销毁重建——accessToken 丢失、事件通道断开、
// Dio 连接被关。

/// 安全存储单例：会话令牌、门禁 Cookie、生物识别凭据与偏好的读写入口。
@Riverpod(keepAlive: true)
SecureStorage secureStorage(Ref ref) =>
    const SecureStorage(FlutterSecureStorage());

/// 内存态 accessToken 持有者。
@Riverpod(keepAlive: true)
AccessTokenStore accessTokenStore(Ref ref) => AccessTokenStore();

/// 当前界面语言对应的 `Accept-Language`（由 app.dart 写入）。
@Riverpod(keepAlive: true)
AcceptLanguageStore acceptLanguageStore(Ref ref) => AcceptLanguageStore();

/// 鉴权事件通道：拦截器广播「会话失效」，业务层订阅后翻转登录态（core 不反依赖 feature）。
@Riverpod(keepAlive: true)
AuthEvents authEvents(Ref ref) {
  final events = AuthEvents();
  ref.onDispose(events.dispose);
  return events;
}

/// 测试站门禁 Cookie 缓存。当前 API 不在门禁白名单内时 `isRequired == false`，什么都不做。
@Riverpod(keepAlive: true)
TestGateStore testGateStore(Ref ref) => TestGateStore(
  storage: ref.watch(secureStorageProvider),
  origin: TestGate.originFor(Env.apiBaseUrl),
);

/// 测试站门禁认证客户端。用独立的裸 Dio：门禁请求不该带业务令牌，也不该走信封解包。
@Riverpod(keepAlive: true)
TestGateClient testGateClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: _connectTimeout,
      receiveTimeout: _receiveTimeout,
    ),
  );
  ref.onDispose(dio.close);
  return TestGateClient(store: ref.watch(testGateStoreProvider), dio: dio);
}

/// 连接超时。与 CC 的 25 秒请求超时同档：现场网络（机库、跳伞场）常常只有一两格信号。
const Duration _connectTimeout = Duration(seconds: 25);
const Duration _receiveTimeout = Duration(seconds: 25);

/// 全局唯一的业务 Dio 实例（指向 BB）。
///
/// 拦截器顺序：鉴权(注入头 / 识别会话失效) → 解包(信封) → 错误映射 → 日志(仅 debug)。
/// ErrorInterceptor 必须在 ResponseInterceptor 之后，才能接住后者 reject 出的业务错误。
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: _connectTimeout,
      receiveTimeout: _receiveTimeout,
      headers: const <String, String>{
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
      // BB 的接口不该重定向；跟随重定向会把 Bearer 带到别的地址去（CC 同样禁用）。
      followRedirects: false,
    ),
  );
  dio.interceptors.addAll(<Interceptor>[
    AuthInterceptor(
      tokenStore: ref.watch(accessTokenStoreProvider),
      languageStore: ref.watch(acceptLanguageStoreProvider),
      gateStore: ref.watch(testGateStoreProvider),
      events: ref.watch(authEventsProvider),
    ),
    ResponseInterceptor(),
    ErrorInterceptor(),
    // 仅 debug 且配置开启时打印；不打请求头，避免把 Bearer / 门禁 Cookie 写进日志。
    if (kDebugMode && Env.enableLogging)
      PrettyDioLogger(requestBody: true, responseBody: true),
  ]);
  ref.onDispose(dio.close);
  return dio;
}

/// 业务网络访问门面：业务层只依赖 `DioClient`，不直接接触 `Dio`。
@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) => DioClient(ref.watch(dioProvider));

/// 第三方公开接口（如 Open-Meteo 天气）的网络门面。
///
/// 与 [dioClient] 分开是安全要求：这条通道**没有**鉴权拦截器，业务令牌、门禁 Cookie
/// 永远不会被发到第三方；也没有 BB 信封解包，响应原样返回。
@Riverpod(keepAlive: true)
DioClient publicDioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: _connectTimeout,
      receiveTimeout: _receiveTimeout,
      headers: const <String, String>{"Accept": "application/json"},
    ),
  );
  dio.interceptors.add(ErrorInterceptor());
  ref.onDispose(dio.close);
  return DioClient(dio);
}
