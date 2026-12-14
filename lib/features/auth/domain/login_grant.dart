import "package:freezed_annotation/freezed_annotation.dart";

part "login_grant.freezed.dart";

/// 登录接口签发的令牌。
@freezed
abstract class LoginGrant with _$LoginGrant {
  const factory LoginGrant({
    required String accessToken,

    /// 到期时间（服务端 ISO-8601 原串）。
    required String expiresAt,

    /// 是否必须先改密（临时密码首次登录）。
    required bool passwordChangeRequired,
    required int accountRevision,
  }) = _LoginGrant;
}

/// `auth/me` 的会话状态：只用来判断"要不要先改密"。
@freezed
abstract class SessionStatus with _$SessionStatus {
  const factory SessionStatus({
    required int accountRevision,
    required bool passwordChangeRequired,
  }) = _SessionStatus;
}
