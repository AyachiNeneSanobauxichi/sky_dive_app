import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/app_module.dart";
import "package:sky_dive/features/auth/domain/business_rules.dart";
import "package:sky_dive/features/auth/domain/staff_account.dart";

part "staff_session.freezed.dart";

/// 一次已通过校验的员工会话：账号 + 服务端规则契约。
///
/// 页面只问它"能不能用某个模块 / 某个操作"，不自己拼权限逻辑——
/// 权限规则有好几条特例（见 [StaffAccount.allows] 与 [allows]），散在各页面必然走样。
@freezed
abstract class StaffSession with _$StaffSession {
  const StaffSession._();

  const factory StaffSession({
    required StaffAccount account,
    required BusinessRules rules,
  }) = _StaffSession;

  /// 业务时区固定为东京：BB 的所有日期都按它算，客户端不能用设备时区去解释。
  static const String businessTimezone = "Asia/Tokyo";

  /// 规则契约是否与本客户端兼容（对齐 CC `refreshIdentity` 的校验）：
  /// 业务时区是东京、没有客户端不支持的功能级开关、身份码不重复、
  /// 每个模块码客户端都认识。任何一条不满足都不能进入业务——
  /// 半懂不懂地放行，会让员工看到一个权限算错的界面。
  static bool isCompatible(BusinessRules rules) {
    final codes = rules.staffIdentities.map((i) => i.code).toSet();
    return rules.businessTimezone == businessTimezone &&
        !rules.functionLevelPermissionSwitchesAdded &&
        codes.length == rules.staffIdentities.length &&
        rules.modules.every((m) => AppModule.fromCode(m.code) != null);
  }

  /// 会话级权限判断：账号权限之外，再补一条"待办代管"规则——
  /// 有「未处理事项」里**人员 / 伞具**领域授权的人，也能进对应的「登记 / 伞具」模块。
  bool allows(String module, [String operation = "use"]) {
    if (account.allows(module, operation)) return true;
    final domain = switch (module) {
      "registration" => "people",
      "parachutePacks" => "equipment",
      _ => null,
    };
    return domain != null &&
        account.allows("pendingItems", domain) &&
        account.allows("pendingItems", operation);
  }

  /// 当前账号可进入的导航模块（对齐 CC `availableTabs`），按 [AppModule] 枚举顺序。
  List<AppModule> get availableModules =>
      AppModule.navigable.where(_canNavigate).toList(growable: false);

  bool canOpen(AppModule module) =>
      module != AppModule.accounts && _canNavigate(module);

  bool _canNavigate(AppModule module) {
    switch (module) {
      case AppModule.accounts:
        return false;
      case AppModule.profile:
      case AppModule.communication:
        return true;
      case AppModule.optionSettings:
        return allows(module.code);
      case AppModule.attendance:
        return allows(module.code) || allows(module.code, "review");
      default:
        if (account.isSuperAdministrator) return true;
        if (module == AppModule.flights) {
          return allows(module.code) &&
              (allows(module.code, "executedUse") ||
                  allows(module.code, "unfinishedUse"));
        }
        return account.allows(module.code);
    }
  }

  /// 身份码 → 服务端下发的显示名。没有对应语言时返回 null，由界面用本地文案兜底。
  ///
  /// [languageCode] 是界面语言（`zh` / `ja` / `en`）；BB 的键是 `zh-cn` / `ja` / `en`。
  String? identityLabel(String code, String languageCode) {
    final key = languageCode == "zh" ? "zh-cn" : languageCode;
    for (final identity in rules.staffIdentities) {
      if (identity.code == code) return identity.labels[key];
    }
    return null;
  }

  /// 账号持有的身份码，按服务端规则里的顺序排（与 CC 资料卡一致）。
  List<String> get orderedIdentities => rules.staffIdentities
      .map((i) => i.code)
      .where(account.identities.contains)
      .toList(growable: false);
}
