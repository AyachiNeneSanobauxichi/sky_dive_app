import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:qr_flutter/qr_flutter.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/gift_cards/controllers/index.dart";
import "package:sky_dive/features/gift_cards/domain/index.dart";
import "package:sky_dive/features/gift_cards/widgets/index.dart";
import "package:sky_dive/features/registration/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 礼品券新建 / 详情（对齐 CC `RemoteGiftCardEditor`）。
///
/// 新建：批量生成 1–100 张，同一表单 + 数量重试复用请求号。
/// 详情：兑换卷 ID（含二维码）与 CDK、可编辑字段（未使用且未删除才能改）、
/// 使用信息、确认售出、核销与恢复记录。截止日含当天。
class GiftCardEditorScreen extends ConsumerStatefulWidget {
  const GiftCardEditorScreen({super.key, this.cardId});

  final String? cardId;

  @override
  ConsumerState<GiftCardEditorScreen> createState() =>
      _GiftCardEditorScreenState();
}

class _GiftCardEditorScreenState extends ConsumerState<GiftCardEditorScreen> {
  final _face = TextEditingController(text: "0");
  final _sale = TextEditingController(text: "0");
  final _platform = TextEditingController(text: GiftCardRules.offline);
  final _note = TextEditingController();
  late String _start = BusinessTime.todayKey();
  late String _end = _defaultEnd(_start);
  bool _enabled = true;
  int _quantity = 1;
  bool _custom = false;
  bool _saving = false;
  bool _dirty = false;
  bool _loaded = false;

  /// 批量生成的请求号与其对应的表单指纹：内容变了才换新号。
  String _batchRequestId = newRequestId();
  String? _batchFingerprint;

  @override
  void initState() {
    super.initState();
    for (final c in <TextEditingController>[_face, _sale, _platform, _note]) {
      c.addListener(_touch);
    }
  }

  @override
  void dispose() {
    _face.dispose();
    _sale.dispose();
    _platform.dispose();
    _note.dispose();
    super.dispose();
  }

  /// 回填期间（[_loaded] 为 false，发生在 build 内）不触发重建。
  void _touch() {
    if (!_loaded) return;
    setState(() => _dirty = true);
  }

  /// 默认有效期一年：截止日 = 一年后的前一天。
  static String _defaultEnd(String start) {
    final d = BusinessTime.dateOf(start)!;
    return BusinessTime.keyOf(
      DateTime(d.year + 1, d.month, d.day).subtract(const Duration(days: 1)),
    );
  }

  void _fill(GiftCard card) {
    _loaded = false;
    _face.text = "${card.faceAmount.round()}";
    _sale.text = "${card.saleAmount.round()}";
    _platform.text = card.platform;
    _note.text = card.note;
    _start = BusinessTime.dayKey(card.validFrom);
    _end = BusinessTime.dayKey(card.lastValidAt);
    _enabled = card.enabled;
    _custom = !<String>{
      GiftCardRules.online,
      GiftCardRules.offline,
    }.contains(card.platform);
    _loaded = true;
  }

  GiftCardDraft? get _draft {
    final face = int.tryParse(_face.text);
    final sale = int.tryParse(_sale.text);
    if (face == null || sale == null) return null;
    final draft = GiftCardDraft(
      faceAmount: face,
      saleAmount: sale,
      startKey: _start,
      endKey: _end,
      platform: _platform.text,
      note: _note.text,
      enabled: _enabled,
    );
    return draft.valid ? draft : null;
  }

  Future<void> _pickDate({required bool start}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: BusinessTime.dateOf(start ? _start : _end)!,
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (picked == null) return;
    setState(() {
      _dirty = true;
      if (start) {
        _start = BusinessTime.keyOf(picked);
        if (widget.cardId == null) _end = _defaultEnd(_start);
      } else {
        _end = BusinessTime.keyOf(picked);
      }
    });
  }

  Future<void> _submit(Future<void> Function() action, String done) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await action();
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, done);
      _dirty = false;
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

  void _save(GiftCard? card) {
    final draft = _draft;
    if (draft == null) return;
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(giftCardsControllerProvider.notifier);
    if (card != null) {
      _submit(() => notifier.save(card, draft), l10n.giftSaved);
      return;
    }
    final fingerprint = "$draft|$_quantity";
    if (fingerprint != _batchFingerprint) {
      _batchRequestId = newRequestId();
      _batchFingerprint = fingerprint;
    }
    _submit(
      () => notifier.create(
        draft,
        quantity: _quantity,
        requestId: _batchRequestId,
      ),
      l10n.giftCreated(_quantity),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final id = widget.cardId;
    final state = ref.watch(giftCardsControllerProvider);
    final card = id == null
        ? null
        : state.value?.cards.where((c) => c.id == id).firstOrNull;
    final now = DateTime.now();

    if (id != null && card == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.moduleGiftCards)),
        body: Padding(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          child: state.hasError
              ? SkyRetryCard(
                  message: localizedFailureMessage(state.error!, l10n),
                  retryLabel: l10n.commonRetry,
                  isRetrying: state.isLoading,
                  onRetry: () => ref.invalidate(giftCardsControllerProvider),
                )
              : state.isLoading
              ? Skeletonizer(
                  child: Column(
                    children: <Widget>[
                      for (var i = 0; i < _skeletonRows; i++)
                        ListTile(
                          title: Text(BoneMock.words(2)),
                          subtitle: Text(BoneMock.words(4)),
                        ),
                    ],
                  ),
                )
              : SkyEmptyState(
                  icon: LucideIcons.gift,
                  title: l10n.giftNotFound,
                  description: l10n.giftQueryHint,
                ),
        ),
      );
    }
    if (card != null && !_loaded && !_dirty) _fill(card);
    if (id == null) _loaded = true;

    final editable = card == null
        ? allows("add")
        : allows("modify") && !card.isInUse(now) && !card.isDeleted;
    final enabled = editable && !_saving;
    final draft = _draft;
    final canSold =
        card != null &&
        !card.isDeleted &&
        card.soldAt == null &&
        card.usedAt == null &&
        allows("modify");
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
                _dirty = false;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(card == null ? l10n.giftNew : l10n.moduleGiftCards),
          actions: <Widget>[
            if (editable)
              TextButton(
                onPressed: _saving || draft == null ? null : () => _save(card),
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
            if (card != null)
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: SkySpacing.s12,
                    children: <Widget>[
                      GiftCodeRow(
                        title: l10n.giftQueryId,
                        value: card.queryId,
                        copyValue: card.queryId,
                      ),
                      // 二维码只含兑换卷 ID；白底保证深色模式下也能扫。
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(SkySpacing.s12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(SkyRadius.md),
                          ),
                          child: QrImageView(
                            data: card.queryId,
                            size: _qrSize,
                            backgroundColor:
                                theme.colorScheme.surfaceContainerLowest,
                            eyeStyle: QrEyeStyle(
                              eyeShape: QrEyeShape.square,
                              color: theme.colorScheme.onSurface,
                            ),
                            dataModuleStyle: QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.square,
                              color: theme.colorScheme.onSurface,
                            ),
                            semanticsLabel: l10n.giftQueryId,
                          ),
                        ),
                      ),
                      GiftCodeRow(
                        title: l10n.giftCdk,
                        value: card.formattedCdk ?? "-",
                        copyValue: card.cdk,
                      ),
                      SelectableText("UUID ${card.id}", style: muted),
                    ],
                  ),
                ),
              )
            else
              Text(l10n.giftCodeHint, style: muted),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            TextField(
              controller: _face,
              enabled: enabled,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(labelText: l10n.giftFaceAmount),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextField(
              controller: _sale,
              enabled: enabled,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: l10n.giftSaleAmount,
                helperText: l10n.giftSaleHint,
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              enabled: enabled,
              leading: const Icon(LucideIcons.calendarPlus),
              title: Text(l10n.giftStarts),
              trailing: Text(_start),
              onTap: () => _pickDate(start: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              enabled: enabled,
              leading: const Icon(LucideIcons.calendarX),
              title: Text(l10n.giftExpires),
              subtitle: _end.compareTo(_start) < 0
                  ? Text(
                      l10n.giftEndBeforeStart,
                      style: TextStyle(color: theme.colorScheme.error),
                    )
                  : null,
              trailing: Text(_end),
              onTap: () => _pickDate(start: false),
            ),
            Text(l10n.giftPlatform, style: theme.textTheme.labelLarge),
            const SizedBox(height: SkySemanticSpacing.labelGap),
            SegmentedButton<String>(
              showSelectedIcon: false,
              segments: <ButtonSegment<String>>[
                ButtonSegment<String>(
                  value: GiftCardRules.online,
                  label: Text(l10n.giftOnline),
                ),
                ButtonSegment<String>(
                  value: GiftCardRules.offline,
                  label: Text(l10n.giftOffline),
                ),
                ButtonSegment<String>(
                  value: _customValue,
                  label: Text(l10n.giftCustom),
                ),
              ],
              selected: <String>{_custom ? _customValue : _platform.text},
              onSelectionChanged: enabled
                  ? (s) => setState(() {
                      _custom = s.first == _customValue;
                      _platform.text = _custom ? "" : s.first;
                    })
                  : null,
            ),
            if (_custom) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.itemGap),
              TextField(
                controller: _platform,
                enabled: enabled,
                maxLength: GiftCardRules.maxPlatformLength,
                decoration: InputDecoration(labelText: l10n.giftPlatform),
              ),
            ],
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextField(
              controller: _note,
              enabled: enabled,
              maxLength: GiftCardRules.maxNoteLength,
              minLines: _noteLines,
              maxLines: null,
              decoration: InputDecoration(labelText: l10n.giftNote),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.giftEnabled),
              value: _enabled,
              onChanged: enabled
                  ? (v) => setState(() {
                      _enabled = v;
                      _dirty = true;
                    })
                  : null,
            ),
            if (card == null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.giftQuantity),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    IconButton(
                      icon: const Icon(LucideIcons.minus),
                      onPressed: enabled && _quantity > 1
                          ? () => setState(() => _quantity--)
                          : null,
                    ),
                    Text("$_quantity", style: theme.textTheme.titleMedium),
                    IconButton(
                      icon: const Icon(LucideIcons.plus),
                      onPressed:
                          enabled && _quantity < GiftCardRules.maxQuantity
                          ? () => setState(() => _quantity++)
                          : null,
                    ),
                  ],
                ),
              ),
            if (card != null) ...<Widget>[
              if (canSold) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.itemGap),
                SkyButton(
                  label: l10n.giftMarkSold,
                  isLoading: _saving,
                  onPressed: _saving || _dirty
                      ? null
                      : () => _submit(
                          () => ref
                              .read(giftCardsControllerProvider.notifier)
                              .markSold(card),
                          l10n.giftSoldSaved,
                        ),
                ),
              ],
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              InfoSection(
                title: l10n.giftUsageInfo,
                children: <Widget>[
                  InfoRow(
                    l10n.giftUsageState,
                    card.isReserved(now)
                        ? l10n.giftReserved
                        : card.usedAt != null
                        ? l10n.giftRedeemed
                        : giftCategoryLabel(card.category(now), l10n),
                  ),
                  if (card.isReserved(now))
                    InfoRow(
                      l10n.giftReservedUntil,
                      giftTime(card.reservedUntil, locale),
                    ),
                  InfoRow(
                    l10n.giftCreatedBy,
                    "${card.creatorName ?? "-"} · "
                    "${giftTime(card.createdAt, locale)}",
                  ),
                  InfoRow(
                    l10n.giftUpdatedBy,
                    "${card.updaterName ?? "-"} · "
                    "${giftTime(card.updatedAt, locale)}",
                  ),
                  InfoRow(l10n.giftChecks, "${card.verificationCount}"),
                  InfoRow(l10n.giftConsumer, card.consumerName),
                  if (card.consumerEmail != null)
                    InfoRow(l10n.giftConsumerEmail, card.consumerEmail),
                  if (card.consumerType != null)
                    InfoRow(l10n.giftConsumerType, card.consumerType),
                  if (card.bookingId != null)
                    InfoRow(l10n.giftBookingId, card.bookingId),
                  if (card.memberId != null)
                    InfoRow(l10n.giftMemberId, card.memberId),
                  if (card.usedAt != null)
                    InfoRow(l10n.giftRedeemed, giftTime(card.usedAt, locale)),
                ],
              ),
              _History(cardId: card.id),
            ],
          ],
        ),
      ),
    );
  }
}

/// 核销与恢复记录：每次交易保留原价、实际抵扣与最终金额。
class _History extends ConsumerWidget {
  const _History({required this.cardId});

  final String cardId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(giftCardHistoryProvider(cardId));
    final rows = state.value;
    if (rows == null && state.hasError) {
      return SkyRetryCard(
        message: localizedFailureMessage(state.error!, l10n),
        retryLabel: l10n.commonRetry,
        isRetrying: state.isLoading,
        onRetry: () => ref.invalidate(giftCardHistoryProvider(cardId)),
      );
    }
    if (rows == null || rows.isEmpty) return const SizedBox.shrink();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return SkySettingsSection(
      title: l10n.giftHistory,
      children: <Widget>[
        for (final row in rows)
          ListTile(
            title: Text("${row.consumerName} · ${row.consumerType}"),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SkySpacing.s4,
              children: <Widget>[
                SelectableText(row.consumerEmail),
                Text(
                  "${l10n.giftOriginalAmount} ${yen(row.grossAmount, locale)}"
                  " − ${l10n.giftDeduction} ${yen(row.deductedAmount, locale)}"
                  " = ${yen(row.payableAmount < 0 ? 0 : row.payableAmount, locale)}",
                ),
                Text(giftTime(row.usedAt, locale), style: muted),
                if (row.releasedAt != null)
                  Text(
                    "${l10n.giftRestored} · ${giftTime(row.releasedAt, locale)}",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

const String _module = "giftCards";
const String _customValue = "";
const double _qrSize = 180;
const int _noteLines = 2;
const int _skeletonRows = 4;
const int _firstYear = 2020;
const int _lastYear = 2100;
