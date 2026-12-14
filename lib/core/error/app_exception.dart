/// 技术层异常层级：由拦截器 / DataSource 抛出。
///
/// 分工：`AppException` 表达「哪里出错、什么类型」（技术视角），面向 UI 的
/// 友好失败由 `Failure` 承载（见 failure.dart）。上层用 `on AppException` 捕获，
/// 再 `toFailure()` 转成可展示的领域失败。
sealed class AppException implements Exception {
  const AppException(this.message);

  /// 技术描述（用于日志/调试，不直接展示给用户）。
  final String message;

  @override
  String toString() => "$runtimeType($message)";
}

/// 无网络连接（DioExceptionType.connectionError）。
final class NetworkException extends AppException {
  const NetworkException() : super("网络连接失败");
}

/// 请求超时（连接/发送/接收任一超时）。
final class TimeoutException extends AppException {
  const TimeoutException() : super("请求超时");
}

/// HTTP 层错误（非 2xx 且响应体**不是** BB 信封，如网关 502）。
final class ServerException extends AppException {
  const ServerException({this.statusCode, String? message})
    : super(message ?? "服务器异常");
  final int? statusCode;
}

/// 业务错误：BB 返回了信封，但 `status` 非 200（通常 HTTP 也是 4xx）。
///
/// 携带 BB 的字符串业务码（`AUTH001`、`VERSION_CONFLICT` …）与服务端已按
/// `Accept-Language` 本地化的文案——**文案优先展示**，客户端穷举不完所有码。
final class BusinessException extends AppException {
  const BusinessException({required this.code, this.status, String? message})
    : serverMessage = message,
      super(message ?? "业务处理失败");

  /// BB 业务码；信封里没有错误条目时为空串。
  final String code;

  /// 信封 / HTTP 状态（400 / 403 / 409 …）。
  final int? status;

  /// 服务端文案原文；为空表示服务端没给，由 UI 用兜底文案。
  final String? serverMessage;
}

/// 未授权：令牌缺失 / 过期 / 被吊销，会话必须重建。
///
/// 只有**带着业务令牌**的请求收到 401 才算会话失效；登录接口的 401 是"账号或密码错"，
/// 那条走 [BusinessException]（见 `ErrorInterceptor`）。
final class UnauthorizedException extends AppException {
  const UnauthorizedException({String? message}) : super(message ?? "登录状态已失效");
}

/// 测试站门禁未通过：反向代理返回 `401 + WWW-Authenticate: Basic`。
///
/// 与 [UnauthorizedException] 必须分开——门禁失败**不是**业务会话失效，
/// 不能因此把已登录的人踢回登录页，而是提示他补填门禁账号。
final class TestGateRequiredException extends AppException {
  const TestGateRequiredException() : super("测试站门禁未通过");
}

/// 数据解析失败（响应结构与预期不符）。
final class ParseException extends AppException {
  const ParseException() : super("数据解析失败");
}

/// 兜底未知异常。
final class UnknownException extends AppException {
  const UnknownException() : super("未知错误");
}
