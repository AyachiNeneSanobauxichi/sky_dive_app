// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequestDto _$LoginRequestDtoFromJson(Map<String, dynamic> json) =>
    _LoginRequestDto(
      loginName: json['loginName'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$LoginRequestDtoToJson(_LoginRequestDto instance) =>
    <String, dynamic>{
      'loginName': instance.loginName,
      'password': instance.password,
    };

_LoginResponseDto _$LoginResponseDtoFromJson(Map<String, dynamic> json) =>
    _LoginResponseDto(
      accessToken: json['accessToken'] as String,
      expiresAt: json['expiresAt'] as String,
      passwordChangeRequired: json['passwordChangeRequired'] as bool? ?? false,
      accountRevision: (json['accountRevision'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LoginResponseDtoToJson(_LoginResponseDto instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'expiresAt': instance.expiresAt,
      'passwordChangeRequired': instance.passwordChangeRequired,
      'accountRevision': instance.accountRevision,
    };

_SessionStatusDto _$SessionStatusDtoFromJson(Map<String, dynamic> json) =>
    _SessionStatusDto(
      accountRevision: (json['accountRevision'] as num).toInt(),
      passwordChangeRequired: json['passwordChangeRequired'] as bool? ?? false,
    );

Map<String, dynamic> _$SessionStatusDtoToJson(_SessionStatusDto instance) =>
    <String, dynamic>{
      'accountRevision': instance.accountRevision,
      'passwordChangeRequired': instance.passwordChangeRequired,
    };

_PasswordChangeRequestDto _$PasswordChangeRequestDtoFromJson(
  Map<String, dynamic> json,
) => _PasswordChangeRequestDto(
  currentPassword: json['currentPassword'] as String,
  newPassword: json['newPassword'] as String,
  revision: (json['revision'] as num).toInt(),
);

Map<String, dynamic> _$PasswordChangeRequestDtoToJson(
  _PasswordChangeRequestDto instance,
) => <String, dynamic>{
  'currentPassword': instance.currentPassword,
  'newPassword': instance.newPassword,
  'revision': instance.revision,
};
