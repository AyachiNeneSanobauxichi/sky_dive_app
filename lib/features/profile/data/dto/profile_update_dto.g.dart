// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_update_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileUpdateDto _$ProfileUpdateDtoFromJson(Map<String, dynamic> json) =>
    _ProfileUpdateDto(
      displayName: json['displayName'] as String,
      nickname: json['nickname'] as String,
      phone: json['phone'] as String,
      revision: (json['revision'] as num).toInt(),
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      gender: (json['gender'] as num?)?.toInt(),
      profileFieldsPresent: json['profileFieldsPresent'] as bool? ?? true,
      publicFieldsPresent: json['publicFieldsPresent'] as bool? ?? false,
      jumpCount: (json['jumpCount'] as num?)?.toInt(),
      biography: json['biography'] as String?,
      avatarBase64: json['avatarBase64'] as String?,
      removeAvatar: json['removeAvatar'] as bool? ?? false,
      managementEnabled: json['managementEnabled'] as bool?,
    );

Map<String, dynamic> _$ProfileUpdateDtoToJson(_ProfileUpdateDto instance) =>
    <String, dynamic>{
      'displayName': instance.displayName,
      'nickname': instance.nickname,
      'phone': instance.phone,
      'revision': instance.revision,
      'height': instance.height,
      'weight': instance.weight,
      'gender': instance.gender,
      'profileFieldsPresent': instance.profileFieldsPresent,
      'publicFieldsPresent': instance.publicFieldsPresent,
      'jumpCount': instance.jumpCount,
      'biography': instance.biography,
      'avatarBase64': instance.avatarBase64,
      'removeAvatar': instance.removeAvatar,
      'managementEnabled': instance.managementEnabled,
    };
