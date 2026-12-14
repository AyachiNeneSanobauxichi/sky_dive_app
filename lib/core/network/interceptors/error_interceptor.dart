import "package:dio/dio.dart";
import "package:sky_dive/core/error/app_exception.dart";
import "package:sky_dive/core/network/api_response.dart";
import "package:sky_dive/core/network/interceptors/auth_interceptor.dart";

/// 错误映射拦截器：把底层 `DioException` 收敛成项目 `AppException`。
///
/// 放在 `ResponseInterceptor` 之后：已经是 AppException 的直接放行，这里只翻译
/// 传输层错误（超时 / 断网 / HTTP 非 2xx），塞回 `err.error` 供 `DioClient` 取出重抛。
///
/// HTTP 非 2xx 的分流顺序（顺序即优先级）：
/// 1. `401 + WWW-Authenticate: Basic` → 测试站门禁（[TestGateRequiredException]）；
/// 2. 带令牌请求的 401 → 会话失效（[UnauthorizedException]）；
/// 3. 响应体是 BB 信封 → 业务错误（[BusinessException]，含登录接口的"账号或密码错"）；
/// 4. 其余 → [ServerException]。
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is AppException) {
      handler.next(err);
      return;
    }

    final mapped = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const TimeoutException(),
      DioExceptionType.connectionError => const NetworkException(),
      DioExceptionType.badResponse => _mapBadResponse(err),
      _ => const UnknownException(),
    };
    handler.next(err.copyWith(error: mapped));
  }

  AppException _mapBadResponse(DioException err) {
    final response = err.response;
    final status = response?.statusCode;
    if (status == 401 && AuthInterceptor.isTestGateChallenge(response)) {
      return const TestGateRequiredException();
    }

    final body = response?.data;
    final envelope = ApiResponse.looksLikeEnvelope(body)
        ? ApiResponse.fromJson(body as Map<String, dynamic>)
        : null;
    final message = envelope?.firstError?.message;
    final serverMessage = (message == null || message.trim().isEmpty)
        ? null
        : message;

    if (status == 401 && AuthInterceptor.sentWithToken(err.requestOptions)) {
      return UnauthorizedException(message: serverMessage);
    }
    if (envelope != null) {
      return BusinessException(
        code: envelope.firstError?.code ?? "",
        status: envelope.status,
        message: serverMessage,
      );
    }
    return ServerException(statusCode: status, message: serverMessage);
  }
}
