import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 主页通知编辑（对齐 CC `NoticeEditorView`）：日期、可见、链接共用；
/// 类别 / 内容 / 链接文字按语言切换编辑，切换不丢失修改。
class NoticeEditorScreen extends ConsumerStatefulWidget {
  const NoticeEditorScreen({super.key, required this.noticeId});

  final int noticeId;

  @override
  ConsumerState<NoticeEditorScreen> createState() => _NoticeEditorScreenState();
}

class _NoticeEditorScreenState extends ConsumerState<NoticeEditorScreen> {
  HomeNotice? _original;
  HomeNotice? _notice;

  /// 默认编辑当前界面语言。
  WebsiteLanguage? _languageChoice;

  WebsiteLanguage get _language => _languageChoice!;
  bool _saving = false;

  bool get _dirty => _notice != null && _notice != _original;

  void _update(HomeNotice Function(HomeNotice) change) =>
      setState(() => _notice = change(_notice!));

  void _updateText(NoticeText Function(NoticeText) change) => _update(
    (n) => n.copyWith(
      texts: <WebsiteLanguage, NoticeText>{
        ...n.texts,
        _language: change(n.text(_language)),
      },
    ),
  );

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(homeNoticesProvider.notifier).save(_notice!);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.websiteSaved);
      _original = _notice;
      Navigator.of(context).pop();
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
    _languageChoice ??= WebsiteLanguage.of(
      Localizations.localeOf(context).languageCode,
    );
    final state = ref.watch(homeNoticesProvider);
    final loaded = state.value
        ?.where((n) => n.id == widget.noticeId)
        .firstOrNull;
    if (_notice == null && loaded != null) {
      _original = loaded;
      _notice = loaded;
    }
    final notice = _notice;
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canSave =
        session?.allows(
          _module,
          (notice?.exists ?? false) ? "modify" : "add",
        ) ??
        false;
    final enabled = canSave && !_saving;

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _notice = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text("${l10n.websiteHomeNotices} ${widget.noticeId}"),
          actions: <Widget>[
            TextButton(
              onPressed: enabled && notice != null ? _save : null,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: notice == null
            ? Padding(
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                child: state.hasError
                    ? SkyRetryCard(
                        message: localizedFailureMessage(state.error!, l10n),
                        retryLabel: l10n.commonRetry,
                        isRetrying: state.isLoading,
                        onRetry: () => ref.invalidate(homeNoticesProvider),
                      )
                    : state.hasValue
                    ? SkyEmptyState(
                        icon: LucideIcons.searchX,
                        title: l10n.websiteNotFound,
                        description: l10n.websiteNotFoundHint,
                      )
                    : const SizedBox.shrink(),
              )
            : ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(
                  SkySemanticSpacing.screenPadding,
                  SkySpacing.s16,
                  SkySemanticSpacing.screenPadding,
                  SkySemanticSpacing.sectionGap +
                      MediaQuery.paddingOf(context).bottom,
                ),
                children: <Widget>[
                  TextFormField(
                    initialValue: notice.date,
                    enabled: enabled,
                    maxLength: WebsiteRules.maxDateLength,
                    decoration: InputDecoration(labelText: l10n.websiteDate),
                    onChanged: (v) => _update((n) => n.copyWith(date: v)),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.websiteNoticeVisible),
                    value: notice.visible,
                    onChanged: enabled
                        ? (v) => _update((n) => n.copyWith(visible: v))
                        : null,
                  ),
                  TextFormField(
                    initialValue: notice.linkUrl,
                    enabled: enabled,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    maxLength: WebsiteRules.maxUrlLength,
                    decoration: InputDecoration(labelText: l10n.websiteLinkUrl),
                    onChanged: (v) => _update((n) => n.copyWith(linkUrl: v)),
                  ),
                  const SizedBox(height: SkySemanticSpacing.sectionGap),
                  WebsiteLanguagePicker(
                    value: _language,
                    onChanged: _saving
                        ? null
                        : (l) => setState(() => _languageChoice = l),
                  ),
                  const SizedBox(height: SkySemanticSpacing.itemGap),
                  TextFormField(
                    key: ValueKey("category-$_language"),
                    initialValue: notice.text(_language).category,
                    enabled: enabled,
                    maxLength: WebsiteRules.maxShortText,
                    decoration: InputDecoration(
                      labelText: l10n.websiteNoticeCategory,
                    ),
                    onChanged: (v) =>
                        _updateText((t) => t.copyWith(category: v)),
                  ),
                  TextFormField(
                    key: ValueKey("content-$_language"),
                    initialValue: notice.text(_language).content,
                    enabled: enabled,
                    minLines: _contentLines,
                    maxLines: null,
                    maxLength: WebsiteRules.maxNoticeContent,
                    decoration: InputDecoration(
                      labelText: l10n.websiteNoticeContent,
                    ),
                    onChanged: (v) =>
                        _updateText((t) => t.copyWith(content: v)),
                  ),
                  TextFormField(
                    key: ValueKey("linkText-$_language"),
                    initialValue: notice.text(_language).linkText,
                    enabled: enabled,
                    maxLength: WebsiteRules.maxShortText,
                    decoration: InputDecoration(
                      labelText: l10n.websiteLinkText,
                    ),
                    onChanged: (v) =>
                        _updateText((t) => t.copyWith(linkText: v)),
                  ),
                  Text(
                    l10n.websiteHomeNoticesHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

const String _module = "notifications";
const int _contentLines = 4;
