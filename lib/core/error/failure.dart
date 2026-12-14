import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/core/error/app_exception.dart";

part "failure.freezed.dart";

/// 面向 UI 的领域失败。相比 `AppException`（技术视角），`Failure` 是「给用户看的」
/// 失败分类，UI 据此渲染友好文案与重试入口。用 freezed sealed 便于 `switch` 穷尽。
@freezed
sealed class Failure with _$Failure {
  /// 网络不可用 / 超时。
  const factory Failure.network() = NetworkFailure;

  /// 服务端错误（HTTP 非 2xx 且无信封）。`message` 为后端文案（若有）。
  const factory Failure.server({String? message}) = ServerFailure;

  /// 未授权：会话失效，需重新登录。
  const factory Failure.unauthorized() = UnauthorizedFailure;

  /// 测试站门禁未通过 / 已过期，需在登录页补填门禁账号。
  const factory Failure.gateRequired() = GateRequiredFailure;

  /// 业务错误：BB 信封 `status` 非 200。保留 BB 字符串业务码、状态与服务端文案。
  const factory Failure.business({
    required String code,
    int? status,
    String? message,
  }) = BusinessFailure;

  /// 客户端与服务端的业务规则契约不一致（如出现客户端不认识的模块），需更新客户端。
  const factory Failure.contractMismatch() = ContractMismatchFailure;

  /// 设备安全存储不可用（钥匙串 / Keystore 读写失败）。
  const factory Failure.secureStorage() = SecureStorageFailure;

  /// 兜底未知失败。
  const factory Failure.unknown() = UnknownFailure;
}

/// 技术异常 → 领域失败的转换。Repository 层 `catch (AppException)` 后调用。
extension AppExceptionX on AppException {
  Failure toFailure() => switch (this) {
    NetworkException() => const Failure.network(),
    TimeoutException() => const Failure.network(),
    ServerException(:final statusCode, :final message) =>
      statusCode == 401
          ? const Failure.unauthorized()
          : Failure.server(message: message),
    UnauthorizedException() => const Failure.unauthorized(),
    TestGateRequiredException() => const Failure.gateRequired(),
    BusinessException(:final code, :final status, :final serverMessage) =>
      Failure.business(code: code, status: status, message: serverMessage),
    ParseException() => const Failure.unknown(),
    UnknownException() => const Failure.unknown(),
  };
}
