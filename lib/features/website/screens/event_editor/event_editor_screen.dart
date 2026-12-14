import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 活动编辑（对齐 CC `WebsiteEventEditor`）：发布开关；按语言编辑标题、海报、价格表、利用规约。
///
/// 发布需三语标题与海报；可关闭发布先存草稿。已保存的价格行需 `delete` 权限才能删，
/// 本次新增的随时可删。海报压到 3200px、JPEG 90%、≤8MB 后上传，拿到 id 写进当前语言。
class EventEditorScreen extends ConsumerStatefulWidget {
  const EventEditorScreen({super.key, required this.eventId});

  final int eventId;

  @override
  ConsumerState<EventEditorScreen> createState() => _EventEditorScreenState();
}

class _EventEditorScreenState extends ConsumerState<EventEditorScreen> {
  WebsiteEvent? _original;
  WebsiteEvent? _event;
  WebsiteLanguage? _languageChoice;
  bool _saving = false;
  bool _uploading = false;

  WebsiteLanguage get _language => _languageChoice!;

  bool get _dirty => _event != null && _event != _original;

  void _update(WebsiteEvent Function(WebsiteEvent) change) =>
      setState(() => _event = change(_event!));

  void _updateText(EventText Function(EventText) change, [WebsiteLanguage? l]) {
    final target = l ?? _language;
    _update(
      (e) => e.copyWith(
        texts: <WebsiteLanguage, EventText>{
          ...e.texts,
          target: change(e.text(target)),
        },
      ),
    );
  }

  void _updatePrice(String id, EventPrice Function(EventPrice) change) =>
      _updateText(
        (t) => t.copyWith(
          prices: <EventPrice>[
            for (final p in t.prices) p.id == id ? change(p) : p,
          ],
        ),
      );

  Future<void> _pickPoster() async {
    final l10n = AppLocalizations.of(context);
    final target = _language;
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: WebsiteRules.maxPosterPixels.toDouble(),
        maxHeight: WebsiteRules.maxPosterPixels.toDouble(),
        imageQuality: WebsiteRules.posterQuality,
      );
      if (x == null || !mounted) return;
      final bytes = await x.readAsBytes();
      if (bytes.isEmpty || bytes.length > WebsiteRules.maxPosterBytes) {
        if (mounted) SkyToast.error(context, l10n.websitePosterLimit);
        return;
      }
      setState(() => _uploading = true);
      final id = await ref.read(websiteRepositoryProvider).uploadPoster(bytes);
      if (mounted) _updateText((t) => t.copyWith(posterId: id), target);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(
          context,
          error is PlatformException
              ? l10n.websitePosterLimit
              : localizedFailureMessage(error, l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(websiteEventsProvider.notifier).save(_event!);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.websiteSaved);
      _original = _event;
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
    final state = ref.watch(websiteEventsProvider);
    final loaded = state.value
        ?.where((e) => e.id == widget.eventId)
        .firstOrNull;
    if (_event == null && loaded != null) {
      _original = loaded;
      _event = loaded;
    }
    final event = _event;
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canEdit =
        session?.allows(_module, (event?.exists ?? false) ? "modify" : "add") ??
        false;
    final canDeleteSaved = session?.allows(_module, "delete") ?? false;
    final enabled = canEdit && !_saving && !_uploading;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _event = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text("${l10n.websiteEventSlot} ${widget.eventId}"),
          actions: <Widget>[
            TextButton(
              onPressed: enabled && event != null && event.valid && _dirty
                  ? _save
                  : null,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: event == null
            ? Padding(
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                child: state.hasError
                    ? SkyRetryCard(
                        message: localizedFailureMessage(state.error!, l10n),
                        retryLabel: l10n.commonRetry,
                        isRetrying: state.isLoading,
                        onRetry: () => ref.invalidate(websiteEventsProvider),
                      )
                    : state.hasValue
                    ? SkyEmptyState(
                        icon: LucideIcons.searchX,
                        title: l10n.websiteNotFound,
                        description: l10n.websiteNotFoundHint,
                      )
                    : const SizedBox.shrink(),
              )
            : _form(context, event, enabled, canEdit, canDeleteSaved, muted),
      ),
    );
  }

  Widget _form(
    BuildContext context,
    WebsiteEvent event,
    bool enabled,
    bool canEdit,
    bool canDeleteSaved,
    TextStyle? muted,
  ) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = event.text(_language);
    final savedPrices =
        _original?.text(_language).prices.map((p) => p.id).toSet() ??
        const <String>{};
    final posterId = text.posterId;

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        if (!canEdit)
          Text(
            l10n.websitePermissionDenied,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        WebsiteLanguagePicker(
          value: _language,
          onChanged: _saving
              ? null
              : (l) => setState(() => _languageChoice = l),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.websiteEventPublished),
          value: event.visible,
          onChanged: enabled
              ? (v) => _update((e) => e.copyWith(visible: v))
              : null,
        ),
        TextFormField(
          key: ValueKey("title-$_language"),
          initialValue: text.title,
          enabled: enabled,
          maxLength: WebsiteRules.maxShortText,
          decoration: InputDecoration(labelText: l10n.websiteEventTitle),
          onChanged: (v) => _updateText((t) => t.copyWith(title: v)),
        ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        Text(l10n.websiteEventPoster, style: theme.textTheme.titleSmall),
        const SizedBox(height: SkySemanticSpacing.labelGap),
        if (posterId != null) _Poster(id: posterId),
        OutlinedButton.icon(
          onPressed: enabled ? _pickPoster : null,
          icon: _uploading
              ? const SizedBox.square(
                  dimension: SkyIconSize.sm,
                  child: CircularProgressIndicator(
                    strokeWidth: SkyBorderWidth.thick,
                  ),
                )
              : const Icon(LucideIcons.imagePlus),
          label: Text(l10n.websiteEventPoster),
        ),
        const SizedBox(height: SkySemanticSpacing.sectionGap),
        Text(l10n.websiteEventPrices, style: theme.textTheme.titleSmall),
        for (final p in text.prices)
          Card(
            key: ValueKey("${_language.key}-${p.id}"),
            margin: const EdgeInsets.only(top: SkySpacing.s8),
            child: Padding(
              padding: const EdgeInsets.all(SkySpacing.s12),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _PriceField(
                          label: l10n.websiteEventCategory,
                          value: p.category,
                          max: WebsiteRules.maxShortText,
                          enabled: enabled,
                          onChanged: (v) => _updatePrice(
                            p.id,
                            (x) => x.copyWith(category: v),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.pendingRemove,
                        color: theme.colorScheme.error,
                        icon: const Icon(LucideIcons.trash2),
                        onPressed:
                            enabled &&
                                (canDeleteSaved || !savedPrices.contains(p.id))
                            ? () => _updateText(
                                (t) => t.copyWith(
                                  prices: t.prices
                                      .where((x) => x.id != p.id)
                                      .toList(),
                                ),
                              )
                            : null,
                      ),
                    ],
                  ),
                  _PriceField(
                    label: l10n.websiteEventItem,
                    value: p.item,
                    max: WebsiteRules.maxPriceItem,
                    enabled: enabled,
                    onChanged: (v) =>
                        _updatePrice(p.id, (x) => x.copyWith(item: v)),
                  ),
                  _PriceField(
                    label: l10n.websiteEventPrice,
                    value: p.price,
                    max: WebsiteRules.maxPrice,
                    enabled: enabled,
                    onChanged: (v) =>
                        _updatePrice(p.id, (x) => x.copyWith(price: v)),
                  ),
                  _PriceField(
                    label: l10n.websiteEventNote,
                    value: p.note,
                    max: WebsiteRules.maxPriceNote,
                    enabled: enabled,
                    onChanged: (v) =>
                        _updatePrice(p.id, (x) => x.copyWith(note: v)),
                  ),
                ],
              ),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: enabled && text.prices.length < WebsiteRules.maxPriceRows
                ? () => _updateText(
                    (t) => t.copyWith(
                      prices: <EventPrice>[
                        ...t.prices,
                        EventPrice(id: newRequestId()),
                      ],
                    ),
                  )
                : null,
            icon: const Icon(LucideIcons.plus),
            label: Text(l10n.websiteEventAddRow),
          ),
        ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        TextFormField(
          key: ValueKey("terms-$_language"),
          initialValue: text.terms,
          enabled: enabled,
          minLines: _termsLines,
          maxLines: null,
          maxLength: WebsiteRules.maxTerms,
          decoration: InputDecoration(labelText: l10n.websiteEventTerms),
          onChanged: (v) => _updateText((t) => t.copyWith(terms: v)),
        ),
        Text(l10n.websiteEventHint, style: muted),
        if (!event.valid)
          Text(
            l10n.websiteEventPublishRequired,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
      ],
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({
    required this.label,
    required this.value,
    required this.max,
    required this.enabled,
    required this.onChanged,
  });

  final String label;
  final String value;
  final int max;
  final bool enabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: value,
    enabled: enabled,
    maxLength: max,
    minLines: 1,
    maxLines: null,
    decoration: InputDecoration(labelText: label, counterText: ""),
    onChanged: onChanged,
  );
}

/// 海报预览（鉴权下载，按 id 缓存）。
class _Poster extends ConsumerWidget {
  const _Poster({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(eventPosterProvider(id));
    final bytes = state.value;
    if (bytes == null && state.hasError) {
      return SkyRetryCard(
        message: localizedFailureMessage(state.error!, l10n),
        retryLabel: l10n.commonRetry,
        isRetrying: state.isLoading,
        onRetry: () => ref.invalidate(eventPosterProvider(id)),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySpacing.s8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SkyRadius.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: _posterHeight),
          child: bytes == null
              ? const Skeletonizer(
                  child: Bone(height: _posterHeight, width: double.infinity),
                )
              : Image.memory(bytes, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

const String _module = "notifications";
const int _termsLines = 6;
const double _posterHeight = 360;
