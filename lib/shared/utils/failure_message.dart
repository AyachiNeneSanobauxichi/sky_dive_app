import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// [Failure] → 用户可见文案（已本地化）。
///
/// ## 为什么不用 `Failure.displayMessage`
/// core 不持有界面文案；员工在中 / 英 / 日三种界面间切换，错误提示必须跟着走。
///
/// ## 文案原则
/// 每一条都要回答"我现在能做什么"，而不是"发生了什么技术故障"。
/// 业务码（[BusinessFailure]）优先用**服务端下发的文案**：BB 按 `Accept-Language`
/// 已经本地化好了，而且只有服务端知道这个码具体意味着什么。
String localizedFailureMessage(Object error, AppLocalizations l10n) {
  if (error is! Failure) return l10n.errorGeneric;

  return switch (error) {
    NetworkFailure() => l10n.errorNetwork,
    ServerFailure(:final message) => message ?? l10n.errorServer,
    UnauthorizedFailure() => l10n.errorUnauthorized,
    GateRequiredFailure() => l10n.errorGateRequired,
    BusinessFailure(:final message) => message ?? l10n.errorRequestFailed,
    ContractMismatchFailure() => l10n.errorContractMismatch,
    SecureStorageFailure() => l10n.errorSecureStorage,
    UnknownFailure() => l10n.errorGeneric,
  };
}
