// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_rules_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessRulesDto _$BusinessRulesDtoFromJson(Map<String, dynamic> json) =>
    _BusinessRulesDto(
      version: json['version'] as String,
      businessTimezone: json['businessTimezone'] as String,
      staffIdentities:
          (json['staffIdentities'] as List<dynamic>?)
              ?.map(
                (e) => StaffIdentityRuleDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <StaffIdentityRuleDto>[],
      modules:
          (json['modules'] as List<dynamic>?)
              ?.map((e) => ModuleRuleDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ModuleRuleDto>[],
      functionLevelPermissionSwitchesAdded:
          json['functionLevelPermissionSwitchesAdded'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessRulesDtoToJson(_BusinessRulesDto instance) =>
    <String, dynamic>{
      'version': instance.version,
      'businessTimezone': instance.businessTimezone,
      'staffIdentities': instance.staffIdentities,
      'modules': instance.modules,
      'functionLevelPermissionSwitchesAdded':
          instance.functionLevelPermissionSwitchesAdded,
    };

_StaffIdentityRuleDto _$StaffIdentityRuleDtoFromJson(
  Map<String, dynamic> json,
) => _StaffIdentityRuleDto(
  code: json['code'] as String,
  labels:
      (json['labels'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  boarding: json['boarding'] as bool? ?? false,
  ground: json['ground'] as bool? ?? false,
  revision: (json['revision'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$StaffIdentityRuleDtoToJson(
  _StaffIdentityRuleDto instance,
) => <String, dynamic>{
  'code': instance.code,
  'labels': instance.labels,
  'boarding': instance.boarding,
  'ground': instance.ground,
  'revision': instance.revision,
};

_ModuleRuleDto _$ModuleRuleDtoFromJson(Map<String, dynamic> json) =>
    _ModuleRuleDto(
      code: json['code'] as String,
      operations:
          (json['operations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      scopes:
          (json['scopes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$ModuleRuleDtoToJson(_ModuleRuleDto instance) =>
    <String, dynamic>{
      'code': instance.code,
      'operations': instance.operations,
      'scopes': instance.scopes,
    };
