// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_account_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffAccountDto _$StaffAccountDtoFromJson(Map<String, dynamic> json) =>
    _StaffAccountDto(
      accountId: json['accountId'] as String,
      loginName: json['loginName'] as String,
      displayName: json['displayName'] as String,
      nickname: json['nickname'] as String? ?? "",
      phone: json['phone'] as String? ?? "",
      allowsScreenshots: json['allowsScreenshots'] as bool? ?? false,
      enabled: json['enabled'] as bool? ?? true,
      revision: (json['revision'] as num).toInt(),
      identities:
          (json['identities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      modulePermissions:
          (json['modulePermissions'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => e as String).toList(),
            ),
          ) ??
          const <String, List<String>>{},
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      gender: (json['gender'] as num?)?.toInt(),
      jumpCount: (json['jumpCount'] as num?)?.toInt(),
      biography: json['biography'] as String?,
      avatarUrl: json['avatarURL'] as String?,
    );

Map<String, dynamic> _$StaffAccountDtoToJson(_StaffAccountDto instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'loginName': instance.loginName,
      'displayName': instance.displayName,
      'nickname': instance.nickname,
      'phone': instance.phone,
      'allowsScreenshots': instance.allowsScreenshots,
      'enabled': instance.enabled,
      'revision': instance.revision,
      'identities': instance.identities,
      'modulePermissions': instance.modulePermissions,
      'height': instance.height,
      'weight': instance.weight,
      'gender': instance.gender,
      'jumpCount': instance.jumpCount,
      'biography': instance.biography,
      'avatarURL': instance.avatarUrl,
    };
