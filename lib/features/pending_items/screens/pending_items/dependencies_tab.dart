import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/features/pending_items/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

enum _DependencyFilter { todo, sent, completed }

/// 依赖未处理：待我处理（含个人事项）/ 我发布的 / 已处理。置顶在前，其余按更新时间倒序。
class DependenciesTab extends ConsumerStatefulWidget {
  const DependenciesTab({super.key, required this.workspace});

  final Workspace workspace;

  @override
  ConsumerState<DependenciesTab> createState() => _DependenciesTabState();
}

class _DependenciesTabState extends ConsumerState<DependenciesTab> {
  _DependencyFilter _filter = _DependencyFilter.todo;

  int _order(String aId, DateTime? aAt, String bId, DateTime? bAt) {
    final pins = widget.workspace.pins;
    final pa = pins.contains(aId), pb = pins.contains(bId);
    if (pa != pb) return pa ? -1 : 1;
    return (bAt ?? DateTime(0)).compareTo(aAt ?? DateTime(0));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final me = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.account.accountId,
      ),
    );
    final ws = widget.workspace;
    bool mine(WorkspaceRecipient r) => r.id == me;
    final dependencies = ws.dependencies.where((d) {
      return switch (_filter) {
        _DependencyFilter.sent => d.senderId == me,
        _DependencyFilter.completed => d.recipients.any(
          (r) => mine(r) && r.completed,
        ),
        _DependencyFilter.todo => d.recipients.any(
          (r) => mine(r) && !r.completed,
        ),
      };
    }).toList()..sort((a, b) => _order(a.id, a.updatedAt, b.id, b.updatedAt));
    final memos = _filter == _DependencyFilter.todo
        ? (ws.memos.toList()
            ..sort((a, b) => _order(a.id, a.updatedAt, b.id, b.updatedAt)))
        : const <WorkspaceMemo>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        SegmentedButton<_DependencyFilter>(
          showSelectedIcon: false,
          segments: <ButtonSegment<_DependencyFilter>>[
            ButtonSegment(
              value: _DependencyFilter.todo,
              label: Text(l10n.pendingTodo),
            ),
            ButtonSegment(
              value: _DependencyFilter.sent,
              label: Text(l10n.pendingSent),
            ),
            ButtonSegment(
              value: _DependencyFilter.completed,
              label: Text(l10n.pendingCompleted),
            ),
          ],
          selected: <_DependencyFilter>{_filter},
          onSelectionChanged: (s) => setState(() => _filter = s.first),
        ),
        Text(
          l10n.pendingDependencyHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        for (final m in memos)
          _ItemCard(
            key: ValueKey(m.id),
            id: m.id,
            kind: PendingRules.kindMemo,
            title: m.title,
            content: m.content,
            footer: <Widget>[Text(l10n.pendingPersonal)],
            pinned: ws.pins.contains(m.id),
            edit: PendingDraft(
              id: m.id,
              dependency: false,
              title: m.title,
              content: m.content,
              revision: m.revision,
            ),
          ),
        for (final d in dependencies)
          _ItemCard(
            key: ValueKey(d.id),
            id: d.id,
            kind: PendingRules.kindDependency,
            title: d.title,
            content: d.content,
            pinned: ws.pins.contains(d.id),
            edit: d.senderId == me
                ? PendingDraft(
                    id: d.id,
                    dependency: true,
                    title: d.title,
                    content: d.content,
                    revision: d.revision,
                    recipients: d.recipients.map((r) => r.id).toSet(),
                  )
                : null,
            footer: <Widget>[
              Text(d.senderName),
              for (final r in d.recipients)
                Row(
                  spacing: SkySpacing.s4,
                  children: <Widget>[
                    Icon(
                      r.completed
                          ? LucideIcons.circleCheck
                          : LucideIcons.circle,
                      size: SkyIconSize.xs,
                      color: r.completed ? context.statusColors.success : null,
                    ),
                    Text(r.name),
                  ],
                ),
            ],
            completion: d.recipients.where(mine).firstOrNull,
          ),
        if (dependencies.isEmpty && memos.isEmpty)
          SkyEmptyState(
            icon: LucideIcons.inbox,
            title: l10n.pendingNoDependencies,
            description: l10n.pendingNoDependenciesHint,
          ),
      ],
    );
  }
}

enum _ItemAction { remove, pin, edit }

/// 个人事项或依赖卡片：标题、可选中的正文、来源信息与菜单（删除 / 置顶 / 编辑）。
class _ItemCard extends ConsumerWidget {
  const _ItemCard({
    super.key,
    required this.id,
    required this.kind,
    required this.title,
    required this.content,
    required this.footer,
    required this.pinned,
    required this.edit,
    this.completion,
  });

  final String id;
  final String kind;
  final String title;
  final String content;
  final List<Widget> footer;
  final bool pinned;

  /// 可编辑时的编辑稿（自己的事项 / 自己发布的依赖）。
  final PendingDraft? edit;

  /// 本人作为接收人时的完成状态。
  final WorkspaceRecipient? completion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.allows(_module, "modify") ?? false,
      ),
    );
    final ctrl = ref.read(workspaceControllerProvider.notifier);
    final draft = edit;
    final done = completion;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SkySpacing.s8,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
                PopupMenuButton<_ItemAction>(
                  icon: Icon(pinned ? LucideIcons.pin : LucideIcons.ellipsis),
                  onSelected: (v) => switch (v) {
                    _ItemAction.remove => runPendingAction(
                      context,
                      () => ctrl.dismiss(kind, id),
                    ),
                    _ItemAction.pin => runPendingAction(
                      context,
                      () => ctrl.togglePin(id),
                    ),
                    _ItemAction.edit => showPendingEditor(context, draft!),
                  },
                  itemBuilder: (_) => <PopupMenuEntry<_ItemAction>>[
                    PopupMenuItem(
                      value: _ItemAction.remove,
                      child: Text(l10n.pendingRemove),
                    ),
                    PopupMenuItem(
                      value: _ItemAction.pin,
                      child: Text(pinned ? l10n.pendingUnpin : l10n.pendingPin),
                    ),
                    if (draft != null && canModify)
                      PopupMenuItem(
                        value: _ItemAction.edit,
                        child: Text(l10n.commonEdit),
                      ),
                  ],
                ),
              ],
            ),
            SelectableText(content, style: theme.textTheme.bodyMedium),
            DefaultTextStyle.merge(
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SkySpacing.s4,
                children: footer,
              ),
            ),
            if (done != null && canModify)
              OutlinedButton(
                onPressed: () {
                  HapticFeedback.selectionClick();
                  runPendingAction(
                    context,
                    () => ctrl.complete(id, done: !done.completed),
                  );
                },
                child: Text(
                  done.completed ? l10n.pendingReopen : l10n.pendingComplete,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

const String _module = "pendingItems";
