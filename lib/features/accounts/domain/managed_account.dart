import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "managed_account.freezed.dart";

/// 账号管理里的一个员工账号：账号资料 + 赋权有效期（BB `AccountView`）。
@freezed
abstract class ManagedAccount with _$ManagedAccount {
  const ManagedAccount._();

  const factory ManagedAccount({
    required StaffAccount account,
    required DateTime validFrom,

    /// null 表示不设有效期限。
    DateTime? validUntil,
  }) = _ManagedAccount;

  String get id => account.accountId;

  /// 身份全部取消即「已取消赋权」（账号保留，可重新赋权）。
  bool get revoked => account.identities.isEmpty;

  /// 当前是否在赋权有效期内且启用。
  bool activeAt(DateTime now) =>
      account.enabled &&
      !validFrom.isAfter(now) &&
      (validUntil?.isAfter(now) ?? true);

  /// 官网个人资料栏按**被编辑账号**的公开权显示（超级管理员恒有）。
  bool get canPublishWebsiteProfile =>
      account.isSuperAdministrator ||
      (account.modulePermissions["profile"]?.contains("publish") ?? false);
}

/// 保存结果：新建账号时服务端只返回一次临时密码。
typedef AccountSaveResult = ({
  ManagedAccount account,
  String? temporaryPassword,
});

/// 账号表单校验与赋权规则（对齐 BB `AccountForm` 与 CC `RemoteAccountEditor`）。
abstract final class AccountRules {
  static final RegExp loginName = RegExp(r"^[A-Za-z0-9._@-]{3,64}$");
  static const int maxName = 100;
  static const int maxPhone = 30;
  static const int passwordMin = 12;
  static const int passwordMaxBytes = 72;
  static const int maxBiography = 2000;
  static const int maxJumpCount = 1000000;
  static const double minHeight = 1;
  static const double maxHeight = 300;
  static const double minWeight = 1;
  static const double maxWeight = 500;

  /// 头像：长边 512px、JPEG、≤300KB。
  static const int avatarPixels = 512;
  static const int avatarQuality = 75;
  static const int maxAvatarBytes = 300000;

  /// 默认赋权期一年。
  static const Duration defaultValidity = Duration(days: 365);

  /// 不在赋权表里出现的模块：账号管理 / 邮箱设置挂在选项设置下。
  static const Set<String> hiddenModules = <String>{
    "accounts",
    "mailboxSettings",
  };

  /// 范围可复选的模块（其余模块的范围互斥，选一个清掉同组其他）。
  static const Set<String> multiScopeModules = <String>{
    "pendingItems",
    "overview",
  };

  /// 已有账号改密留空表示不改；填了就要满足长度。
  static bool passwordValid(String password) =>
      password.isEmpty ||
      (password.length >= passwordMin &&
          password.codeUnits.length <= passwordMaxBytes);

  /// 切换某模块的一项授权，返回新的授权表（逐条对齐 CC `permission(_:_:scopeGroup:)`）。
  ///
  /// - 出勤：使用 / 查阅相互独立，不补 `use`、不清另一项；
  /// - 取消 `use`：整个模块的授权一并清掉；
  /// - 勾选其他项：自动补上 `use`；若是互斥范围，先清掉同组其他范围。
  static Map<String, Set<String>> toggle(
    Map<String, Set<String>> permissions,
    ModuleRule module,
    String code,
  ) {
    final next = <String, Set<String>>{
      for (final e in permissions.entries) e.key: Set<String>.of(e.value),
    };
    final values = next[module.code] ?? <String>{};
    final enabling = !values.contains(code);
    if (module.code == "attendance") {
      enabling ? values.add(code) : values.remove(code);
      next[module.code] = values;
      return next;
    }
    if (code == "use" && !enabling) {
      next.remove(module.code);
      return next;
    }
    if (enabling) {
      final exclusive =
          !multiScopeModules.contains(module.code) &&
          module.scopes.contains(code);
      if (exclusive) values.removeAll(module.scopes);
      values.addAll(<String>{"use", code});
    } else {
      values.remove(code);
    }
    next[module.code] = values;
    return next;
  }
}
