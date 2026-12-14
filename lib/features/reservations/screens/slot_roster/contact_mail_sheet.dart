import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 给选中的顾客发联系邮件（对齐 CC `RemoteBookingContactComposer`）。
/// 返回 true 表示已入队。
Future<bool> showContactMailSheet(
  BuildContext context, {
  required int loadId,
  required List<String> bookingIds,
}) async {
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => _ContactMailSheet(loadId: loadId, bookingIds: bookingIds),
  );
  return sent ?? false;
}

class _ContactMailSheet extends ConsumerStatefulWidget {
  const _ContactMailSheet({required this.loadId, required this.bookingIds});

  final int loadId;
  final List<String> bookingIds;

  @override
  ConsumerState<_ContactMailSheet> createState() => _ContactMailSheetState();
}

class _ContactMailSheetState extends ConsumerState<_ContactMailSheet> {
  final _subject = TextEditingController();
  final _body = TextEditingController();
  bool _sending = false;

  /// 同一份主题 + 正文重试复用请求号：结果未知时重发也不会让顾客收到两封。
  String? _requestId;
  String? _fingerprint;

  @override
  void dispose() {
    _subject.dispose();
    _body.dispose();
    super.dispose();
  }

  bool get _ready =>
      _subject.text.trim().isNotEmpty && _body.text.trim().isNotEmpty;

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    final fingerprint = "${_subject.text}\n${_body.text}";
    if (fingerprint != _fingerprint) {
      _fingerprint = fingerprint;
      _requestId = newRequestId();
    }
    setState(() => _sending = true);
    try {
      await ref
          .read(slotRosterControllerProvider(widget.loadId).notifier)
          .contactMail(
            requestId: _requestId!,
            bookingIds: widget.bookingIds,
            subject: _subject.text,
            body: _body.text,
          );
      if (!mounted) return;
      SkyToast.success(context, l10n.mailQueued);
      Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _sending = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !_sending,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          0,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.screenPadding +
              MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: SkySemanticSpacing.itemGap,
            children: <Widget>[
              Text(l10n.mailSend, style: theme.textTheme.titleMedium),
              Text(
                l10n.mailRecipients(widget.bookingIds.length),
                style: theme.textTheme.bodyMedium,
              ),
              Text(
                l10n.mailHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              TextField(
                controller: _subject,
                enabled: !_sending,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(labelText: l10n.mailSubject),
              ),
              TextField(
                controller: _body,
                enabled: !_sending,
                onChanged: (_) => setState(() {}),
                minLines: _bodyLines,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: l10n.mailBody,
                  alignLabelWithHint: true,
                ),
              ),
              SkyButton(
                label: l10n.mailSend,
                icon: LucideIcons.send,
                isLoading: _sending,
                onPressed: _ready && !_sending ? _send : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const int _bodyLines = 8;
