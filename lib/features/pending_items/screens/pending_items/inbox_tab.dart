import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/features/pending_items/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 邮件未处理（对齐 CC `ServiceRoleInbox`）：仅未处理 / 仅未读、来源筛选；
/// 菜单：删除、发布依赖、标记已处理 / 恢复、标记已读 / 未读。点开进入详情。
class InboxTab extends ConsumerStatefulWidget {
  const InboxTab({super.key, required this.syncing});

  /// 页面正在同步收件（由页面触发与持有）。
  final bool syncing;

  @override
  ConsumerState<InboxTab> createState() => _InboxTabState();
}

enum _MailAction { remove, dependency, handled, read }

class _InboxTabState extends ConsumerState<InboxTab> {
  bool _pendingOnly = false;
  bool _unreadOnly = false;
  String _domain = "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(contactInboxControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final ctrl = ref.read(contactInboxControllerProvider.notifier);
    final mails = state.value
        ?.where(
          (m) =>
              (!_pendingOnly || !m.handled) &&
              (!_unreadOnly || !m.read) &&
              (_domain.isEmpty || m.domain == _domain),
        )
        .toList();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        Wrap(
          spacing: SkySpacing.s8,
          children: <Widget>[
            FilterChip(
              label: Text(l10n.mailPendingOnly),
              selected: _pendingOnly,
              onSelected: (v) => setState(() => _pendingOnly = v),
            ),
            FilterChip(
              label: Text(l10n.mailUnreadOnly),
              selected: _unreadOnly,
              onSelected: (v) => setState(() => _unreadOnly = v),
            ),
          ],
        ),
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: <ButtonSegment<String>>[
            ButtonSegment(value: "", label: Text(l10n.pendingAll)),
            ButtonSegment(
              value: PendingRules.websiteDomain,
              label: Text(l10n.mailSourceWebsite),
            ),
            ButtonSegment(
              value: PendingRules.mailDomain,
              label: Text(l10n.mailSourceMail),
            ),
          ],
          selected: <String>{_domain},
          onSelectionChanged: (s) => setState(() => _domain = s.first),
        ),
        if (widget.syncing) const LinearProgressIndicator(),
        if (mails == null && state.hasError)
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(contactInboxControllerProvider),
          )
        else if (mails == null)
          Skeletonizer(
            child: Column(
              children: <Widget>[
                for (var i = 0; i < _skeletonRows; i++)
                  ListTile(
                    title: Text(BoneMock.words(3)),
                    subtitle: Text(BoneMock.words(6)),
                  ),
              ],
            ),
          )
        else if (mails.isEmpty)
          SkyEmptyState(
            icon: LucideIcons.mail,
            title: l10n.mailEmpty,
            description: l10n.mailEmptyHint,
          )
        else
          for (final m in mails)
            Card(
              key: ValueKey(m.id),
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => context.push(
                  context.childLocation(<String>[RoutePath.mailSegment, m.id]),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    SkySemanticSpacing.cardPadding,
                    SkySpacing.s8,
                    0,
                    SkySemanticSpacing.cardPadding,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: SkySpacing.s4,
                          children: <Widget>[
                            const SizedBox(height: SkySpacing.s4),
                            Row(
                              spacing: SkySpacing.s8,
                              children: <Widget>[
                                if (!m.read)
                                  Icon(
                                    LucideIcons.circle,
                                    size: SkySpacing.s8,
                                    color: theme.colorScheme.error,
                                  ),
                                Expanded(
                                  child: Text(
                                    m.subject,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              m.customerName == null
                                  ? m.sender
                                  : "${m.customerName} <${m.sender}>",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              m.content,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium,
                            ),
                            Text(
                              <String>[
                                mailSourceLabel(m, l10n),
                                if (m.handled) l10n.mailHandled,
                                if (m.receivedAt != null)
                                  BusinessTime.formatMonthDayTime(
                                    m.receivedAt!,
                                    locale,
                                  ),
                              ].join(" · "),
                              style: muted,
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<_MailAction>(
                        icon: const Icon(LucideIcons.ellipsisVertical),
                        onSelected: (v) => switch (v) {
                          _MailAction.remove => runPendingAction(
                            context,
                            () => ctrl.dismiss(m),
                          ),
                          _MailAction.dependency => showPendingEditor(
                            context,
                            PendingDraft(
                              id: newRequestId(),
                              dependency: true,
                              title: m.subject,
                              content: m.content,
                            ),
                          ),
                          _MailAction.handled => runPendingAction(
                            context,
                            () => ctrl.setHandled(m, handled: !m.handled),
                          ),
                          _MailAction.read => runPendingAction(
                            context,
                            () => ctrl.markRead(m, read: !m.read),
                          ),
                        },
                        itemBuilder: (_) => <PopupMenuEntry<_MailAction>>[
                          PopupMenuItem(
                            value: _MailAction.read,
                            child: Text(
                              m.read
                                  ? l10n.pendingMarkUnread
                                  : l10n.pendingMarkRead,
                            ),
                          ),
                          if (allows("modify"))
                            PopupMenuItem(
                              value: _MailAction.handled,
                              child: Text(
                                m.handled
                                    ? l10n.mailMarkPending
                                    : l10n.mailMarkHandled,
                              ),
                            ),
                          if (allows("add"))
                            PopupMenuItem(
                              value: _MailAction.dependency,
                              child: Text(l10n.pendingPublishDependency),
                            ),
                          PopupMenuItem(
                            value: _MailAction.remove,
                            child: Text(l10n.pendingRemove),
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

const String _module = "pendingItems";
const int _skeletonRows = 4;
