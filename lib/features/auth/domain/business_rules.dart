import "package:freezed_annotation/freezed_annotation.dart";

part "business_rules.freezed.dart";

/// 服务端业务规则契约（BB `management/rules`）。
///
/// 登录后与账号一起取回；客户端据此校验"自己是不是认识服务端的全部模块"，
/// 并取身份的三语显示名。
@freezed
abstract class BusinessRules with _$BusinessRules {
  const factory BusinessRules({
    required String version,

    /// 业务时区。客户端所有"今天 / 日期"的判断都按它算，目前固定 `Asia/Tokyo`。
    required String businessTimezone,
    required List<StaffIdentityRule> staffIdentities,
    required List<ModuleRule> modules,

    /// 服务端是否新增了"功能级权限开关"。客户端尚不支持，出现即视为契约不一致。
    required bool functionLevelPermissionSwitchesAdded,
  }) = _BusinessRules;
}

/// 一个员工身份的定义。
@freezed
abstract class StaffIdentityRule with _$StaffIdentityRule {
  const factory StaffIdentityRule({
    required String code,

    /// 三语显示名，键为 `zh-cn` / `en` / `ja`。
    required Map<String, String> labels,

    /// 是否可登机（教练、摄像、飞行员…）/ 是否地勤。
    required bool boarding,
    required bool ground,

    /// 身份设置的版本号（改名 / 删除时回传，防止覆盖他人修改）。
    @Default(0) int revision,
  }) = _StaffIdentityRule;
}

/// 一个模块可授权的操作与范围。
@freezed
abstract class ModuleRule with _$ModuleRule {
  const factory ModuleRule({
    required String code,
    required List<String> operations,
    required List<String> scopes,
  }) = _ModuleRule;
}
