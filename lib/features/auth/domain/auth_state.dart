import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/staff_session.dart";

part "auth_state.freezed.dart";

/// 全局登录态。用 sealed union 便于 `switch` 穷尽，并驱动路由守卫。
///
/// - [Unauthenticated]：未登录 / 已登出 / 会话失效，[reason] 说明是怎么到这里的。
/// - [PasswordChangeRequired]：用临时密码登录成功，但服务端要求**先改密**才能进业务。
///   此时手里的是一枚受限令牌（只放内存），除了改密什么都做不了。
/// - [Authenticated]：已登录且规则契约校验通过，携带当前会话。
///
/// 冷启动恢复期间 provider 本身处于 `AsyncLoading`，不需要单独的 unknown 态。
@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.unauthenticated({
    @Default(SignedOutReason.none) SignedOutReason reason,
  }) = Unauthenticated;

  const factory AuthState.passwordChangeRequired({
    /// 账号当前版本号，改密请求要带上做乐观锁。
    required int accountRevision,
  }) = PasswordChangeRequired;

  const factory AuthState.authenticated(StaffSession session) = Authenticated;

  const AuthState._();

  /// 已登录则取会话，否则 null。绝大多数页面只关心"是谁 / 能做什么"。
  StaffSession? get sessionOrNull => switch (this) {
    Authenticated(:final session) => session,
    _ => null,
  };
}

/// 回到登录页的原因。登录页据此给一句说明——被动掉线的人需要知道"不是你点错了"。
enum SignedOutReason {
  /// 冷启动没有会话 / 主动登出：不需要说明。
  none,

  /// 令牌过期或被服务端吊销（含在别的设备上改了密码）。
  sessionExpired,

  /// 刚改完密码：服务端已吊销全部会话，需要用新密码重新登录。
  passwordChanged,
}
