import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/widgets/module_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 还没迁移过来的模块的占位页。
///
/// 迁移分期进行（见 `agent/infra/base.md` v3），底栏与「其他业务」却要从第一期起
/// 就按真实权限展示全部模块——否则员工定制好的底栏会在每一期上线时被打乱。
/// 所以入口先给齐，页面先告诉员工"这里还在路上"，而不是一个点了没反应的死按钮。
class ModulePendingView extends StatelessWidget {
  const ModulePendingView({super.key, required this.module});

  final AppModule module;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: SkyEmptyState(
        icon: module.icon,
        title: module.label(l10n),
        description: l10n.modulePendingDescription,
      ),
    );
  }
}

/// 当前身份无权查看某模块时的说明页（对齐 CC `accessDenied`）。
///
/// 正常导航不会走到这里（入口已按权限过滤）；它兜的是深链接，以及会话刷新后
/// 权限被收回、而员工还停在该页面上的情况。
class ModuleAccessDenied extends StatelessWidget {
  const ModuleAccessDenied({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: SkyEmptyState(
        icon: LucideIcons.lock,
        title: l10n.moduleAccessDeniedTitle,
        description: l10n.moduleAccessDeniedDescription,
      ),
    );
  }
}

/// 模块权限闸门：会话允许打开 [module] 才渲染 [child]，否则显示 [ModuleAccessDenied]。
///
/// 每个模块页都包一层，而不是只靠入口过滤：权限会在会话刷新时变化，
/// 页面必须跟着当前会话实时收口。
class ModuleGate extends ConsumerWidget {
  const ModuleGate({super.key, required this.module, required this.child});

  final AppModule module;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canOpen = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.canOpen(module) ?? false,
      ),
    );
    return canOpen ? child : const ModuleAccessDenied();
  }
}

/// 从「我的 · 其他业务」压栈打开的模块页：补一个带模块名的标题栏与返回键。
///
/// 底栏上的模块是分支根，标题由底栏说明；压栈打开的页面没有这层上下文，
/// 需要标题告诉员工"我现在在哪个模块"，也需要返回键回到「我的」。
class ModulePage extends StatelessWidget {
  const ModulePage({super.key, required this.module, required this.child});

  final AppModule module;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(module.label(AppLocalizations.of(context)))),
      body: ModuleGate(module: module, child: child),
    );
  }
}
