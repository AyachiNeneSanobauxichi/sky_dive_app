import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

enum _NoticeScope { all, unread, read }

/// 通知：全部 / 未读 / 已读；带航班的通知点开即标已读并进入该航班名单。
class NoticesTab extends ConsumerStatefulWidget {
  const NoticesTab({super.key, required this.workspace});

  final Workspace workspace;

  @override
  ConsumerState<NoticesTab> createState() => _NoticesTabState();
}

class _NoticesTabState extends ConsumerState<NoticesTab> {
  _NoticeScope _scope = _NoticeScope.all;

  WorkspaceController get _ctrl =>
      ref.read(workspaceControllerProvider.notifier);

  Future<void> _open(WorkspaceNotice n) async {
    final flightId = n.flightId;
    if (flightId == null) return;
    if (!n.read) {
      await runPendingAction(context, () => _ctrl.markNotice(n.id, read: true));
    }
    if (!mounted) return;
    await context.push(
      context.childLocation(<String>[RoutePath.noticeFlightSegment, flightId]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final notices = widget.workspace.notices
        .where(
          (n) => switch (_scope) {
            _NoticeScope.all => true,
            _NoticeScope.unread => !n.read,
            _NoticeScope.read => n.read,
          },
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        SegmentedButton<_NoticeScope>(
          showSelectedIcon: false,
          segments: <ButtonSegment<_NoticeScope>>[
            ButtonSegment(
              value: _NoticeScope.all,
              label: Text(l10n.pendingAll),
            ),
            ButtonSegment(
              value: _NoticeScope.unread,
              label: Text(l10n.pendingUnread),
            ),
            ButtonSegment(
              value: _NoticeScope.read,
              label: Text(l10n.pendingRead),
            ),
          ],
          selected: <_NoticeScope>{_scope},
          onSelectionChanged: (s) => setState(() => _scope = s.first),
        ),
        if (notices.isEmpty)
          SkyEmptyState(
            icon: LucideIcons.bell,
            title: l10n.pendingNoNotices,
            description: l10n.pendingNoNoticesHint,
          )
        else
          for (final n in notices)
            Card(
              key: ValueKey(n.id),
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: n.flightId == null ? null : () => _open(n),
                child: Padding(
                  padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: SkySpacing.s8,
                    children: <Widget>[
                      Row(
                        spacing: SkySpacing.s8,
                        children: <Widget>[
                          Icon(
                            n.read ? LucideIcons.bell : LucideIcons.bellDot,
                            size: SkyIconSize.md,
                            color: n.read
                                ? theme.colorScheme.onSurfaceVariant
                                : theme.colorScheme.error,
                          ),
                          Expanded(
                            child: Text(
                              n.title,
                              style: theme.textTheme.titleSmall,
                            ),
                          ),
                          if (n.flightId != null)
                            Icon(
                              LucideIcons.chevronRight,
                              size: SkyIconSize.sm,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                        ],
                      ),
                      Text(n.summary, style: theme.textTheme.bodyMedium),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              n.createdAt == null
                                  ? ""
                                  : BusinessTime.formatMonthDayTime(
                                      n.createdAt!,
                                      locale,
                                    ),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.pendingRemove,
                            icon: const Icon(LucideIcons.trash2),
                            color: theme.colorScheme.error,
                            onPressed: () => runPendingAction(
                              context,
                              () =>
                                  _ctrl.dismiss(PendingRules.kindNotice, n.id),
                            ),
                          ),
                          TextButton(
                            onPressed: () => runPendingAction(
                              context,
                              () => _ctrl.markNotice(n.id, read: !n.read),
                            ),
                            child: Text(
                              n.read
                                  ? l10n.pendingMarkUnread
                                  : l10n.pendingMarkRead,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
