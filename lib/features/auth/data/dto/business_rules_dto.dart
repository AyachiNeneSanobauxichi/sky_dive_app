import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "business_rules_dto.freezed.dart";
part "business_rules_dto.g.dart";

/// `GET management/rules` 响应 `data`。
@freezed
abstract class BusinessRulesDto with _$BusinessRulesDto {
  const BusinessRulesDto._();

  const factory BusinessRulesDto({
    required String version,
    required String businessTimezone,
    @Default(<StaffIdentityRuleDto>[])
    List<StaffIdentityRuleDto> staffIdentities,
    @Default(<ModuleRuleDto>[]) List<ModuleRuleDto> modules,
    @Default(false) bool functionLevelPermissionSwitchesAdded,
  }) = _BusinessRulesDto;

  factory BusinessRulesDto.fromJson(Map<String, dynamic> json) =>
      _$BusinessRulesDtoFromJson(json);

  BusinessRules toEntity() => BusinessRules(
    version: version,
    businessTimezone: businessTimezone,
    staffIdentities: staffIdentities
        .map((i) => i.toEntity())
        .toList(growable: false),
    modules: modules.map((m) => m.toEntity()).toList(growable: false),
    functionLevelPermissionSwitchesAdded: functionLevelPermissionSwitchesAdded,
  );
}

@freezed
abstract class StaffIdentityRuleDto with _$StaffIdentityRuleDto {
  const StaffIdentityRuleDto._();

  const factory StaffIdentityRuleDto({
    required String code,
    @Default(<String, String>{}) Map<String, String> labels,
    @Default(false) bool boarding,
    @Default(false) bool ground,
    @Default(0) int revision,
  }) = _StaffIdentityRuleDto;

  factory StaffIdentityRuleDto.fromJson(Map<String, dynamic> json) =>
      _$StaffIdentityRuleDtoFromJson(json);

  StaffIdentityRule toEntity() => StaffIdentityRule(
    code: code,
    labels: labels,
    boarding: boarding,
    ground: ground,
    revision: revision,
  );
}

@freezed
abstract class ModuleRuleDto with _$ModuleRuleDto {
  const ModuleRuleDto._();

  const factory ModuleRuleDto({
    required String code,
    @Default(<String>[]) List<String> operations,
    @Default(<String>[]) List<String> scopes,
  }) = _ModuleRuleDto;

  factory ModuleRuleDto.fromJson(Map<String, dynamic> json) =>
      _$ModuleRuleDtoFromJson(json);

  ModuleRule toEntity() =>
      ModuleRule(code: code, operations: operations, scopes: scopes);
}
