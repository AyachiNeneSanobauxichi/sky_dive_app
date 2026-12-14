import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "login_dto.freezed.dart";
part "login_dto.g.dart";

/// `POST auth/login` 请求体。
@freezed
abstract class LoginRequestDto with _$LoginRequestDto {
  const factory LoginRequestDto({
    required String loginName,
    required String password,
  }) = _LoginRequestDto;

  factory LoginRequestDto.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestDtoFromJson(json);
}

/// `POST auth/login` 响应 `data`。
@freezed
abstract class LoginResponseDto with _$LoginResponseDto {
  const LoginResponseDto._();

  const factory LoginResponseDto({
    required String accessToken,
    required String expiresAt,
    @Default(false) bool passwordChangeRequired,
    @Default(0) int accountRevision,
  }) = _LoginResponseDto;

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDtoFromJson(json);

  LoginGrant toEntity() => LoginGrant(
    accessToken: accessToken,
    expiresAt: expiresAt,
    passwordChangeRequired: passwordChangeRequired,
    accountRevision: accountRevision,
  );
}

/// `GET auth/me` 响应 `data`（只取判断改密需要的两项）。
@freezed
abstract class SessionStatusDto with _$SessionStatusDto {
  const SessionStatusDto._();

  const factory SessionStatusDto({
    required int accountRevision,
    @Default(false) bool passwordChangeRequired,
  }) = _SessionStatusDto;

  factory SessionStatusDto.fromJson(Map<String, dynamic> json) =>
      _$SessionStatusDtoFromJson(json);

  SessionStatus toEntity() => SessionStatus(
    accountRevision: accountRevision,
    passwordChangeRequired: passwordChangeRequired,
  );
}

/// `PUT management/profile/password` 请求体。
@freezed
abstract class PasswordChangeRequestDto with _$PasswordChangeRequestDto {
  const factory PasswordChangeRequestDto({
    required String currentPassword,
    required String newPassword,
    required int revision,
  }) = _PasswordChangeRequestDto;

  factory PasswordChangeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PasswordChangeRequestDtoFromJson(json);
}
