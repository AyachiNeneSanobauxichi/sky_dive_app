import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 管理员广播通知（对齐 CC `BroadcastNoticeEditor`）。同一页面重试复用通知 id。
Future<bool?> showNoticeEditor(BuildContext context) =>
    Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        fullscreenDialog: true,
        builder: (_) => const _NoticeEditor(),
      ),
    );

class _NoticeEditor extends ConsumerStatefulWidget {
  const _NoticeEditor();

  @override
  ConsumerState<_NoticeEditor> createState() => _NoticeEditorState();
}

class _NoticeEditorState extends ConsumerState<_NoticeEditor> {
  final _id = newRequestId();
  final _title = TextEditingController();
  final _content = TextEditingController();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
    _content.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  bool get _dirty => _title.text.isNotEmpty || _content.text.isNotEmpty;

  bool get _valid =>
      _title.text.trim().isNotEmpty &&
      _title.text.length <= PendingRules.maxTitleLength &&
      _content.text.length <= PendingRules.maxContentLength;

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _sending = true);
    try {
      await ref
          .read(workspaceControllerProvider.notifier)
          .publishNotice(_id, _title.text, _content.text);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.pendingNoticePublished);
      Navigator.of(context).pop(true);
    } on Object catch (error) {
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
    return PopScope(
      canPop: !_sending && !_dirty,
      onPopInvokedWithResult: _sending
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _title.clear();
                _content.clear();
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.pendingPublishNotice),
          actions: <Widget>[
            TextButton(
              onPressed: _sending || !_valid ? null : _send,
              child: Text(l10n.pendingPublish),
            ),
          ],
        ),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            TextField(
              controller: _title,
              enabled: !_sending,
              maxLength: PendingRules.maxTitleLength,
              decoration: InputDecoration(labelText: l10n.pendingItemTitle),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextField(
              controller: _content,
              enabled: !_sending,
              maxLength: PendingRules.maxContentLength,
              minLines: _contentLines,
              maxLines: null,
              decoration: InputDecoration(labelText: l10n.pendingItemContent),
            ),
          ],
        ),
      ),
    );
  }
}

const int _contentLines = 6;
