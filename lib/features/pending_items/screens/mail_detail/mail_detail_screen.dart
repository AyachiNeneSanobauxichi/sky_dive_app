import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/features/pending_items/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 邮件详情（对齐 CC `ServiceRoleMailDetail`）：打开即标已读；
/// 回复、转个人事项、发布依赖、标记已处理 / 恢复、回复记录。
class MailDetailScreen extends ConsumerStatefulWidget {
  const MailDetailScreen({super.key, required this.mailId});

  final String mailId;

  @override
  ConsumerState<MailDetailScreen> createState() => _MailDetailScreenState();
}

class _MailDetailScreenState extends ConsumerState<MailDetailScreen> {
  bool _busy = false;
  bool _converted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _markRead());
  }

  Future<void> _markRead() async {
    try {
      await ref
          .read(pendingRepositoryProvider)
          .markMail(widget.mailId, read: true);
      ref.invalidate(contactInboxControllerProvider);
    } on Object {
      // 标记已读失败不打断阅读，列表下次刷新时仍为未读。
    }
  }

  Future<void> _act(Future<void> Function() action, {String? done}) async {
    setState(() => _busy = true);
    await runPendingAction(context, () async {
      await action();
      ref
        ..invalidate(contactMailProvider(widget.mailId))
        ..invalidate(contactInboxControllerProvider);
    }, done: done);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(contactMailProvider(widget.mailId));
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final mail = state.value;
    final repo = ref.read(pendingRepositoryProvider);

    final List<Widget> children;
    if (mail == null && state.hasError) {
      children = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(contactMailProvider(widget.mailId)),
        ),
      ];
    } else if (mail == null) {
      children = <Widget>[
        Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(3)),
                  subtitle: Text(BoneMock.words(8)),
                ),
            ],
          ),
        ),
      ];
    } else {
      children = <Widget>[
        Text(mail.subject, style: theme.textTheme.titleLarge),
        InfoSection(
          title: null,
          children: <Widget>[
            InfoRow(
              l10n.mailFrom,
              mail.customerName == null
                  ? mail.sender
                  : "${mail.customerName} <${mail.sender}>",
            ),
            InfoRow(l10n.mailTo, mail.mailboxId),
            InfoRow(
              l10n.mailReceivedAt,
              mail.receivedAt == null
                  ? null
                  : BusinessTime.formatMonthDayTime(mail.receivedAt!, locale),
            ),
            InfoRow(l10n.mailSource, mailSourceLabel(mail, l10n)),
            InfoRow(
              l10n.mailCustomerLanguage,
              mailCustomerLanguage(mail.locale, l10n),
            ),
          ],
        ),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
            child: SelectableText(
              mail.content,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ),
        SkyButton(
          label: l10n.mailReply,
          isLoading: false,
          onPressed: allows("modify") && !_busy
              ? () async {
                  final sent = await showMailReply(context, mail);
                  if (sent ?? false) {
                    ref
                      ..invalidate(contactMailProvider(widget.mailId))
                      ..invalidate(mailRepliesProvider(widget.mailId))
                      ..invalidate(contactInboxControllerProvider);
                  }
                }
              : null,
        ),
        if (allows("add")) ...<Widget>[
          OutlinedButton.icon(
            onPressed: _busy || _converted
                ? null
                : () => _act(() async {
                    await repo.toMemo(mail.id);
                    _converted = true;
                    ref.invalidate(workspaceControllerProvider);
                  }, done: l10n.mailConverted),
            icon: Icon(
              _converted ? LucideIcons.check : LucideIcons.notebookPen,
            ),
            label: Text(_converted ? l10n.mailConverted : l10n.mailToMemo),
          ),
          OutlinedButton.icon(
            onPressed: _busy
                ? null
                : () => showPendingEditor(
                    context,
                    PendingDraft(
                      id: newRequestId(),
                      dependency: true,
                      title: mail.subject,
                      content: mail.content,
                    ),
                  ),
            icon: const Icon(LucideIcons.send),
            label: Text(l10n.pendingPublishDependency),
          ),
        ],
        if (allows("modify"))
          OutlinedButton(
            onPressed: _busy
                ? null
                : () => _act(
                    () => repo.setHandled(mail, handled: !mail.handled),
                    done: mail.handled
                        ? l10n.mailMarkPending
                        : l10n.mailHandled,
                  ),
            child: Text(
              mail.handled ? l10n.mailMarkPending : l10n.mailMarkHandled,
            ),
          ),
        _Replies(mailId: mail.id),
      ];
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.mailDetails)),
      body: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(contactMailProvider(widget.mailId))
            ..invalidate(mailRepliesProvider(widget.mailId));
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: SkySemanticSpacing.itemGap,
              children: children,
            ),
          ],
        ),
      ),
    );
  }
}

class _Replies extends ConsumerWidget {
  const _Replies({required this.mailId});

  final String mailId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final replies = ref.watch(mailRepliesProvider(mailId)).value;
    if (replies == null || replies.isEmpty) return const SizedBox.shrink();
    return SkySettingsSection(
      title: l10n.mailReplyHistory,
      children: <Widget>[
        for (final r in replies)
          ListTile(title: Text(mailReplyStatusLabel(r.status, l10n))),
      ],
    );
  }
}

/// 回复页：员工只写正文，服务端按客户姓名与语言生成称呼，正文不翻译。
/// 正文变更才换新请求号；仍在发送或结果未知时禁止再发。发送成功返回 true。
Future<bool?> showMailReply(BuildContext context, ContactMail mail) =>
    Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        fullscreenDialog: true,
        builder: (_) => _MailReply(mail: mail),
      ),
    );

class _MailReply extends ConsumerStatefulWidget {
  const _MailReply({required this.mail});

  final ContactMail mail;

  @override
  ConsumerState<_MailReply> createState() => _MailReplyState();
}

class _MailReplyState extends ConsumerState<_MailReply> {
  final _body = TextEditingController();
  String _requestId = newRequestId();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _body.addListener(() => setState(() => _requestId = newRequestId()));
  }

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(pendingRepositoryProvider);
    setState(() => _sending = true);
    try {
      final receipt = await repo.reply(widget.mail.id, _requestId, _body.text);
      ref.invalidate(mailRepliesProvider(widget.mail.id));
      if (!mounted) return;
      final label = mailReplyStatusLabel(receipt.status, l10n);
      if (receipt.status == PendingRules.replySent ||
          receipt.status == PendingRules.replyTest) {
        HapticFeedback.lightImpact();
        SkyToast.success(context, label);
        _body.clear();
        Navigator.of(context).pop(true);
      } else {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, label);
      }
    } on Object catch (error) {
      ref.invalidate(mailRepliesProvider(widget.mail.id));
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final mail = widget.mail;
    final replies = ref.watch(mailRepliesProvider(mail.id)).value;
    final blocked = replies?.any((r) => r.blocksResend) ?? false;
    final text = _body.text.trim();
    final canSend =
        !_sending &&
        !blocked &&
        mail.canReply &&
        text.isNotEmpty &&
        _body.text.length <= PendingRules.maxReplyLength;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return PopScope(
      canPop: !_sending && _body.text.isEmpty,
      onPopInvokedWithResult: _sending
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _body.clear();
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.mailReply),
          actions: <Widget>[
            TextButton(
              onPressed: canSend ? _send : null,
              child: Text(l10n.mailSend),
            ),
          ],
        ),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            InfoSection(
              title: null,
              children: <Widget>[
                InfoRow(l10n.mailFrom, mail.mailboxId),
                InfoRow(l10n.mailTo, mail.sender),
                InfoRow(l10n.mailSubject, "Re: ${mail.subject}"),
                InfoRow(
                  l10n.mailCustomerLanguage,
                  mailCustomerLanguage(mail.locale, l10n),
                ),
              ],
            ),
            Text(l10n.mailReplyNameHint, style: muted),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextField(
              controller: _body,
              enabled: !_sending,
              maxLength: PendingRules.maxReplyLength,
              minLines: _bodyLines,
              maxLines: null,
              decoration: InputDecoration(labelText: l10n.mailReplyBody),
            ),
            if (!mail.canReply)
              Text(
                l10n.mailSendingDisabled,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            if (blocked)
              Text(
                l10n.mailReplyUnknown,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: context.statusColors.warning,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

const String _module = "pendingItems";
const int _skeletonRows = 4;
const int _bodyLines = 8;
