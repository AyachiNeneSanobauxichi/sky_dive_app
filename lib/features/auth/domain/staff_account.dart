import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/staff_identity.dart";

part "staff_account.freezed.dart";

/// 当前登录的员工账号（BB `management/profile`）。
///
/// 权限**全部以服务端为准**：客户端的 [allows] 只决定入口显不显示，
/// 每个接口 BB 仍会按同一套权限再校验一遍。
@freezed
abstract class StaffAccount with _$StaffAccount {
  const StaffAccount._();

  const factory StaffAccount({
    required String accountId,
    required String loginName,

    /// 真实姓名。编辑与提交都用它。
    required String displayName,
    @Default("") String nickname,
    @Default("") String phone,

    /// 是否允许截屏 / 录屏。超级管理员恒为允许。
    @Default(false) bool allowsScreenshots,
    @Default(true) bool enabled,
    required int revision,
    @Default(<String>{}) Set<String> identities,

    /// 模块码 → 该模块已授权的操作（`use` / `add` / `modify` / `delete` …）。
    @Default(<String, Set<String>>{})
    Map<String, Set<String>> modulePermissions,
    double? height,
    double? weight,

    /// 1 男 / 2 女 / 3 其他；null 未填。
    int? gender,
    int? jumpCount,
    String? biography,

    /// 头像的**相对**路径（需带业务令牌下载），null 表示没有头像。
    String? avatarPath,
  }) = _StaffAccount;

  /// 展示名：有昵称用昵称，否则用真实姓名（只用于展示，不用于提交）。
  String get preferredName =>
      nickname.trim().isEmpty ? displayName : nickname.trim();

  bool get isSuperAdministrator =>
      identities.contains(StaffIdentity.superAdministrator);

  /// 账号自身的模块权限判断（逐条对齐 CC `StaffAccountDTO.allows`）。
  ///
  /// 几条特例都是业务规则，不是随手写的：
  /// - 出勤：只认显式授权（超级管理员除外），没有"有 use 就有 review"这种推导；
  /// - 我的：除"官网公开资料"外人人可用；
  /// - 业务交流：人人可看、可发言；
  /// - 账号管理 / 邮箱设置：挂在「选项设置」下，看的是父模块的授权；
  /// - 航班的"已执行 / 未完成可用"两种范围：本质上是 `use` 的细分。
  bool allows(String module, [String operation = "use"]) {
    if (module == "attendance") {
      return isSuperAdministrator ||
          (modulePermissions[module]?.contains(operation) ?? false);
    }
    if (module == "profile" && operation != "publish") return true;
    if (module == "communication" &&
        (operation == "use" || operation == "speak")) {
      return true;
    }
    if (isSuperAdministrator) return true;
    final parent = (module == "accounts" || module == "mailboxSettings")
        ? "optionSettings"
        : module;
    final action =
        module == "flights" &&
            (operation == "executedUse" || operation == "unfinishedUse")
        ? "use"
        : operation;
    final granted = modulePermissions[parent];
    return granted != null &&
        granted.contains("use") &&
        granted.contains(action);
  }
}
