import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 编辑个人事项或发布 / 修改依赖（对齐 CC `PendingServiceEditor`）。保存成功返回 true。
Future<bool?> showPendingEditor(BuildContext context, PendingDraft draft) =>
    Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        fullscreenDialog: true,
        builder: (_) => _PendingEditor(draft: draft),
      ),
    );

class _PendingEditor extends ConsumerStatefulWidget {
  const _PendingEditor({required this.draft});

  final PendingDraft draft;

  @override
  ConsumerState<_PendingEditor> createState() => _PendingEditorState();
}

class _PendingEditorState extends ConsumerState<_PendingEditor> {
  late final _title = TextEditingController(text: widget.draft.title);
  late final _content = TextEditingController(text: widget.draft.content);
  late Set<String> _recipients = widget.draft.recipients;
  bool _saving = false;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    _title.addListener(_touch);
    _content.addListener(_touch);
  }

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  void _touch() => setState(() => _dirty = true);

  PendingDraft get _draft => widget.draft.copyWith(
    title: _title.text,
    content: _content.text,
    recipients: _recipients,
  );

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(workspaceControllerProvider.notifier).save(_draft);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.pendingSaved);
      _dirty = false;
      Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dependency = widget.draft.dependency;
    final me = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.account.accountId,
      ),
    );

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _dirty = false;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            dependency ? l10n.pendingPublishDependency : l10n.pendingPersonal,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: _saving || !_draft.valid ? null : _save,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            TextField(
              controller: _title,
              enabled: !_saving,
              maxLength: PendingRules.maxTitleLength,
              decoration: InputDecoration(labelText: l10n.pendingItemTitle),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextField(
              controller: _content,
              enabled: !_saving,
              maxLength: PendingRules.maxContentLength,
              minLines: _contentLines,
              maxLines: null,
              decoration: InputDecoration(labelText: l10n.pendingItemContent),
            ),
            if (dependency) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              Text(l10n.pendingRecipients, style: theme.textTheme.titleSmall),
              _Recipients(
                me: me,
                selected: _recipients,
                enabled: !_saving,
                onChanged: (v) => setState(() {
                  _recipients = v;
                  _dirty = true;
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Recipients extends ConsumerWidget {
  const _Recipients({
    required this.me,
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  final String? me;
  final Set<String> selected;
  final bool enabled;
  final ValueChanged<Set<String>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(workspaceRecipientsProvider);
    final people = state.value;
    if (people == null && state.hasError) {
      return SkyRetryCard(
        message: localizedFailureMessage(state.error!, l10n),
        retryLabel: l10n.commonRetry,
        isRetrying: state.isLoading,
        onRetry: () => ref.invalidate(workspaceRecipientsProvider),
      );
    }
    if (people == null) {
      return Skeletonizer(
        child: Column(
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(BoneMock.name),
                value: false,
                onChanged: null,
              ),
          ],
        ),
      );
    }
    return Column(
      children: <Widget>[
        for (final p in people.where((p) => p.id != me))
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(p.name),
            value: selected.contains(p.id),
            onChanged: enabled
                ? (v) => onChanged(
                    v ?? false
                        ? <String>{...selected, p.id}
                        : (<String>{...selected}..remove(p.id)),
                  )
                : null,
          ),
      ],
    );
  }
}

const int _contentLines = 6;
const int _skeletonRows = 3;
