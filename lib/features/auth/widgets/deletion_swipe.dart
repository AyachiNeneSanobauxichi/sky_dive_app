import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_slidable/flutter_slidable.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/controllers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 业务记录的滑动删除（对齐 CC `appDeleteActions`）：
/// 左滑 = 取消（flag4）/ 删除（flag5），右滑 = 物理删除（仅超管特定模式）。
///
/// 种类由 [DeletionPolicy] 按身份与管理模式决定；每次都要二次确认——
/// 这些操作会改动统计，而滑动是很容易误触的手势。
/// 没有任何可用方式时原样返回 [child]，不包一层无用的手势。
class DeletionSwipe extends ConsumerWidget {
  const DeletionSwipe({
    super.key,
    required this.scope,
    required this.enabled,
    required this.onDelete,
    required this.child,
    this.groupTag,
    this.confirm = true,
  });

  final DeletionScope scope;

  /// 模块权限与业务状态是否允许删除（如航班 `delete` 权限、非飞行中）。
  final bool enabled;
  final ValueChanged<DeletionMode> onDelete;
  final Widget child;

  /// 同组只允许展开一条（列表里传同一个 tag）。
  final Object? groupTag;

  /// 是否在这里二次确认。有独立确认页的（如航线删除要先看预览）传 false。
  final bool confirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(
      deletionOptionsProvider(scope: scope, enabled: enabled),
    );
    if (options.isEmpty) return child;
    final ordinary = options.ordinary;

    return Slidable(
      groupTag: groupTag,
      startActionPane: options.physical
          ? ActionPane(
              motion: const DrawerMotion(),
              extentRatio: _extentRatio,
              children: <Widget>[
                _DeletionAction(
                  mode: DeletionMode.physical,
                  confirm: confirm,
                  onConfirmed: onDelete,
                ),
              ],
            )
          : null,
      endActionPane: ordinary == null
          ? null
          : ActionPane(
              motion: const DrawerMotion(),
              extentRatio: _extentRatio,
              children: <Widget>[
                _DeletionAction(
                  mode: ordinary,
                  confirm: confirm,
                  onConfirmed: onDelete,
                ),
              ],
            ),
      child: child,
    );
  }
}

/// 删除方式的名称（取消 / 删除 / 物理删除）。
String deletionModeLabel(DeletionMode mode, AppLocalizations l10n) =>
    switch (mode) {
      DeletionMode.cancel => l10n.deletionCancel,
      DeletionMode.delete => l10n.deletionDelete,
      DeletionMode.physical => l10n.deletionPhysical,
    };

/// 删除前的确认。返回 true 才执行。
Future<bool> confirmDeletion(BuildContext context, DeletionMode mode) async {
  final l10n = AppLocalizations.of(context);
  final label = deletionModeLabel(mode, l10n);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(label),
      content: Text(l10n.deletionConfirmBody),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          child: Text(label),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

class _DeletionAction extends StatelessWidget {
  const _DeletionAction({
    required this.mode,
    required this.confirm,
    required this.onConfirmed,
  });

  final DeletionMode mode;
  final bool confirm;
  final ValueChanged<DeletionMode> onConfirmed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    // 物理删除用反相配色，和普通删除一眼区分开：它不可恢复。
    final background = mode.isPhysical ? scheme.inverseSurface : scheme.error;
    final foreground = mode.isPhysical
        ? scheme.onInverseSurface
        : scheme.onError;
    return CustomSlidableAction(
      backgroundColor: background,
      foregroundColor: foreground,
      onPressed: (context) async {
        HapticFeedback.mediumImpact();
        if (!confirm || await confirmDeletion(context, mode)) onConfirmed(mode);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: SkySpacing.s4,
        children: <Widget>[
          const Icon(LucideIcons.trash2, size: SkyIconSize.md),
          Text(
            deletionModeLabel(mode, l10n),
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}

/// 滑出的按钮宽度占卡片的比例。
const double _extentRatio = 0.25;
