import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/controllers/index.dart";
import "package:sky_dive/features/home/domain/index.dart";
import "package:sky_dive/features/home/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 底栏定制（对齐 CC「底栏定制」）：
/// 已选模块可拖动排序 / 移出；「我的」固定在最后；其余有权限的模块可加入，满 4 个即不可再加。
///
/// 每一步都**立即生效并保存**，没有"保存"按钮：底栏就在页面下方，
/// 改动当场可见，本身就是最直接的结果反馈。
class DockSettingsScreen extends ConsumerWidget {
  const DockSettingsScreen({super.key});

  Future<void> _onReset(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.dockResetConfirmTitle),
        content: Text(l10n.dockResetConfirmBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.dockReset),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    HapticFeedback.mediumImpact();
    await ref.read(dockControllerProvider.notifier).reset();
    if (context.mounted) SkyToast.success(context, l10n.dockResetDone);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final dock = ref.watch(dockControllerProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dockSettingsTitle),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.dockReset,
            onPressed: dock == null ? null : () => _onReset(context, ref),
            icon: const Icon(LucideIcons.rotateCcw),
          ),
        ],
      ),
      body: dock == null
          // 只有会话切换的瞬间才会没有布局，用骨架顶住而不是空白。
          ? const Skeletonizer(child: _DockBody(layout: null))
          : _DockBody(layout: dock),
    );
  }
}

class _DockBody extends ConsumerWidget {
  const _DockBody({required this.layout});

  final DockLayout? layout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final layout = this.layout;
    final notifier = ref.read(dockControllerProvider.notifier);
    final selected = layout?.businessModules ?? _skeletonModules;
    final others = layout?.others ?? _skeletonModules;
    final isFull = layout?.isFull ?? false;

    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s8,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.itemGap,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SkySpacing.s4,
              children: <Widget>[
                Text(
                  l10n.dockRoleLabel(
                    _roleLabel(layout?.role ?? StaffLayoutRole.viewer, l10n),
                  ),
                  style: theme.textTheme.titleSmall,
                ),
                Text(
                  l10n.dockSettingsHint(DockLayout.maxBusinessModules),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        _SectionHeader(
          title: l10n.dockSelectedSection(
            selected.length + 1,
            DockLayout.maxBusinessModules + 1,
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: SkySemanticSpacing.screenPadding,
          ),
          sliver: SliverReorderableList(
            itemCount: selected.length,
            onReorderStart: (_) => HapticFeedback.selectionClick(),
            onReorderItem: notifier.move,
            itemBuilder: (context, index) {
              final module = selected[index];
              return _ModuleRow(
                key: ValueKey<AppModule>(module),
                module: module,
                leading: ReorderableDragStartListener(
                  index: index,
                  child: const _DragHandle(),
                ),
                action: IconButton(
                  tooltip: l10n.dockRemove,
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    notifier.remove(module);
                  },
                  icon: Icon(
                    LucideIcons.circleMinus,
                    color: theme.colorScheme.error,
                  ),
                ),
              );
            },
          ),
        ),
        // 「我的」固定在最后：它是改设置、退出登录的唯一入口，移出去就回不来了。
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: SkySemanticSpacing.screenPadding,
          ),
          sliver: SliverToBoxAdapter(
            child: _ModuleRow(
              module: AppModule.profile,
              leading: const _DragHandle(enabled: false),
              action: Padding(
                padding: const EdgeInsets.symmetric(horizontal: SkySpacing.s12),
                child: Text(
                  l10n.dockFixed,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
        _SectionHeader(title: l10n.dockOthersSection),
        if (others.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: SkySemanticSpacing.screenPadding,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(
                l10n.dockOthersEmpty,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: SkySemanticSpacing.screenPadding,
            ),
            sliver: SliverList.list(
              children: <Widget>[
                for (final module in others)
                  _ModuleRow(
                    module: module,
                    leading: const SizedBox(width: SkyControlSize.minTapTarget),
                    action: IconButton(
                      // 满了不隐藏按钮而是禁用 + 提示：员工需要知道"为什么加不进去"。
                      tooltip: isFull ? l10n.dockFullHint : l10n.dockAdd,
                      onPressed: isFull
                          ? () => SkyToast.info(context, l10n.dockFullHint)
                          : () {
                              HapticFeedback.lightImpact();
                              notifier.add(module);
                            },
                      icon: Icon(
                        LucideIcons.circlePlus,
                        color: isFull
                            ? theme.colorScheme.outline
                            : theme.colorScheme.primary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        const SliverToBoxAdapter(
          child: SizedBox(height: SkySemanticSpacing.sectionGap),
        ),
        // 底栏盖在内容上（extendBody），底部留出它的高度。
        const SliverSafeArea(top: false, sliver: SliverToBoxAdapter()),
      ],
    );
  }

  static String _roleLabel(StaffLayoutRole role, AppLocalizations l10n) =>
      switch (role) {
        StaffLayoutRole.viewer => l10n.layoutRoleViewer,
        StaffLayoutRole.instructorEmployee => l10n.layoutRoleInstructor,
        StaffLayoutRole.office => l10n.layoutRoleOffice,
        StaffLayoutRole.frontDesk => l10n.layoutRoleFrontDesk,
        StaffLayoutRole.engineer => l10n.layoutRoleEngineer,
        StaffLayoutRole.administrator => l10n.layoutRoleAdministrator,
        StaffLayoutRole.superAdministrator => l10n.layoutRoleSuperAdministrator,
      };
}

/// 骨架占位用的模块（只为撑出行的形状，内容会被骨架盖住）。
const List<AppModule> _skeletonModules = <AppModule>[
  AppModule.flights,
  AppModule.reservations,
  AppModule.registration,
];

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySpacing.s8,
      ),
      sliver: SliverToBoxAdapter(
        child: Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({
    super.key,
    required this.module,
    required this.leading,
    required this.action,
  });

  final AppModule module;
  final Widget leading;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySpacing.s8),
      child: Material(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(SkyRadius.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: SkyControlSize.buttonLarge,
          ),
          child: Row(
            children: <Widget>[
              leading,
              Icon(module.icon, size: SkyIconSize.md),
              const SizedBox(width: SkySpacing.s12),
              Expanded(
                child: Text(
                  module.label(l10n),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              action,
            ],
          ),
        ),
      ),
    );
  }
}

class _DragHandle extends StatelessWidget {
  const _DragHandle({this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: SkyControlSize.minTapTarget,
      height: SkyControlSize.minTapTarget,
      child: Icon(
        enabled ? LucideIcons.gripVertical : LucideIcons.pin,
        size: SkyIconSize.md,
        color: enabled
            ? theme.colorScheme.onSurfaceVariant
            : theme.colorScheme.outline,
      ),
    );
  }
}
