import "package:dio/dio.dart";
import "package:sky_dive/core/error/app_exception.dart";
import "package:sky_dive/core/network/api_response.dart";

/// 响应解包拦截器：处理 BB 统一信封 `{status, errMsgList, data}`。
///
/// - 成功（`status == 200`）：把内层 `data` 写回 `response.data`，
///   向下层只暴露纯业务数据（DioClient / Repository 无需再关心信封）。
/// - 其余 `status`：业务错误，`reject` 成携带 [BusinessException] 的 `DioException`。
///   BB 的失败通常同时是 HTTP 4xx，那种情况根本到不了这里，由 `ErrorInterceptor` 处理；
///   这里只兜"HTTP 2xx 但信封失败"。
///
/// 非信封响应（二进制下载、纯文本）原样放行，不做解包。
class ResponseInterceptor extends Interceptor {
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final data = response.data;
    if (!ApiResponse.looksLikeEnvelope(data)) {
      handler.next(response);
      return;
    }
    final envelope = ApiResponse.fromJson(data as Map<String, dynamic>);
    if (envelope.isSuccess) {
      response.data = envelope.data; // 解包：向下只传 data
      handler.next(response);
      return;
    }
    final error = envelope.firstError;
    handler.reject(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: BusinessException(
          code: error?.code ?? "",
          status: envelope.status,
          message: _nonEmpty(error?.message),
        ),
      ),
    );
  }
}

/// 空文案当作"没有文案"，让下游用兜底文案而不是显示一行空白。
String? _nonEmpty(String? value) =>
    (value == null || value.trim().isEmpty) ? null : value;
