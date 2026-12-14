import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/domain/staff_layout_role.dart";

part "dock_layout.freezed.dart";

/// 底栏布局：最多 4 个业务模块 + 固定在最后的「我的」（对齐 CC `dockTabs`）。
@freezed
abstract class DockLayout with _$DockLayout {
  const DockLayout._();

  const factory DockLayout({
    /// 底栏上的模块，**含**最后的「我的」。
    required List<AppModule> modules,

    /// 有权限但不在底栏上的模块，出现在「我的 · 其他业务」里。
    required List<AppModule> others,

    /// 推导出默认布局的角色（底栏定制页展示用）。
    required StaffLayoutRole role,
  }) = _DockLayout;

  /// 底栏最多放几个**业务**模块（不含「我的」）。底栏总共 5 格，再多文字就挤不下了。
  static const int maxBusinessModules = 4;

  /// 按保存的顺序（没保存过就用角色默认）算出底栏。
  ///
  /// 保存的列表会被**再过滤一遍**：权限可能在两次登录之间被收回，
  /// 不能因为本机存着就把一个已经没权限的模块放回底栏。
  factory DockLayout.resolve({
    required StaffSession session,
    List<AppModule>? saved,
  }) {
    final role = StaffLayoutRole.of(session.account);
    final allowed = session.availableModules.toSet();
    final seen = <AppModule>{};
    final business = (saved ?? role.defaultDock)
        .where(
          (m) => m != AppModule.profile && allowed.contains(m) && seen.add(m),
        )
        .take(maxBusinessModules)
        .toList(growable: false);
    final modules = <AppModule>[...business, AppModule.profile];
    return DockLayout(
      modules: modules,
      others: session.availableModules
          .where((m) => !modules.contains(m))
          .toList(growable: false),
      role: role,
    );
  }

  /// 底栏上的业务模块（不含「我的」）。
  List<AppModule> get businessModules =>
      modules.where((m) => m != AppModule.profile).toList(growable: false);

  bool get isFull => businessModules.length >= maxBusinessModules;

  /// 登录后的落地模块：底栏第一格。
  AppModule get landing => modules.first;
}
