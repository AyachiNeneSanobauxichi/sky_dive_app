import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/profile/domain/index.dart";

part "profile_update_dto.freezed.dart";
part "profile_update_dto.g.dart";

/// `PUT management/profile` 请求体（BB `ProfileForm`）。
///
/// - `profileFieldsPresent: true`：身高 / 体重 / 性别随本次一起保存（null 即清空）；
/// - `publicFieldsPresent: false`：官网公开资料**不动**（true 时带跳数 / 介绍 / 头像）；
/// - `managementEnabled: null`：管理模式**不动**（`includeIfNull` 保证这个 null 真的发出去，
///   与 CC 的请求形状一致）。
@freezed
abstract class ProfileUpdateDto with _$ProfileUpdateDto {
  const factory ProfileUpdateDto({
    required String displayName,
    required String nickname,
    required String phone,
    required int revision,
    double? height,
    double? weight,
    int? gender,
    @Default(true) bool profileFieldsPresent,
    @Default(false) bool publicFieldsPresent,
    int? jumpCount,
    String? biography,
    String? avatarBase64,
    @Default(false) bool removeAvatar,
    bool? managementEnabled,
  }) = _ProfileUpdateDto;

  factory ProfileUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateDtoFromJson(json);

  factory ProfileUpdateDto.fromEntity(ProfileUpdate update) => ProfileUpdateDto(
    displayName: update.displayName.trim(),
    nickname: update.nickname.trim(),
    phone: update.phone.trim(),
    revision: update.revision,
    height: update.height,
    weight: update.weight,
    gender: update.gender?.code,
    publicFieldsPresent: update.publicFieldsPresent,
    jumpCount: update.publicFieldsPresent ? update.jumpCount : null,
    biography: update.publicFieldsPresent ? update.biography : null,
    avatarBase64: update.publicFieldsPresent ? update.avatarBase64 : null,
    removeAvatar: update.publicFieldsPresent && update.removeAvatar,
    managementEnabled: update.managementEnabled,
  );
}
