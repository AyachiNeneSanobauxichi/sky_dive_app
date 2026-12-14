import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "staff_account_dto.freezed.dart";
part "staff_account_dto.g.dart";

/// `GET management/profile` 响应 `data`。字段名与 BB / CC `StaffAccountDTO` 一致。
@freezed
abstract class StaffAccountDto with _$StaffAccountDto {
  const StaffAccountDto._();

  const factory StaffAccountDto({
    required String accountId,
    required String loginName,
    required String displayName,
    @Default("") String nickname,
    @Default("") String phone,
    @Default(false) bool allowsScreenshots,
    @Default(true) bool enabled,
    required int revision,
    @Default(<String>[]) List<String> identities,
    @Default(<String, List<String>>{})
    Map<String, List<String>> modulePermissions,
    double? height,
    double? weight,
    int? gender,
    int? jumpCount,
    String? biography,
    @JsonKey(name: "avatarURL") String? avatarUrl,
  }) = _StaffAccountDto;

  factory StaffAccountDto.fromJson(Map<String, dynamic> json) =>
      _$StaffAccountDtoFromJson(json);

  StaffAccount toEntity() => StaffAccount(
    accountId: accountId,
    loginName: loginName,
    displayName: displayName,
    nickname: nickname,
    phone: phone,
    allowsScreenshots: allowsScreenshots,
    enabled: enabled,
    revision: revision,
    identities: identities.toSet(),
    modulePermissions: <String, Set<String>>{
      for (final entry in modulePermissions.entries)
        entry.key: entry.value.toSet(),
    },
    height: height,
    weight: weight,
    gender: gender,
    jumpCount: jumpCount,
    biography: biography,
    avatarPath: avatarUrl,
  );
}
