import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:share_plus/share_plus.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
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

/// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）：兑换卷 ID 检索 / 扫码、
/// 官网礼品开关、合计、四分类列表、导出未售出 CSV、滑动删除。
/// 面额 / 售卖金额不混入业务统计。
class GiftCardsScreen extends ConsumerStatefulWidget {
  const GiftCardsScreen({super.key});

  @override
  ConsumerState<GiftCardsScreen> createState() => _GiftCardsScreenState();
}

class _GiftCardsScreenState extends ConsumerState<GiftCardsScreen> {
  final _query = TextEditingController();
  GiftCategory _category = GiftCategory.unsold;
  bool _featureSaving = false;
  bool _exporting = false;

  @override
  void initState() {
    super.initState();
    _query.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  bool _allows(String op) =>
      ref
          .read(authControllerProvider)
          .value
          ?.sessionOrNull
          ?.allows(_module, op) ??
      false;

  Future<void> _run(Future<void> Function() action) async {
    final l10n = AppLocalizations.of(context);
    try {
      await action();
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  Future<void> _setFeature(bool enabled) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _featureSaving = true);
    await _run(() async {
      await ref
          .read(giftCardsControllerProvider.notifier)
          .setFeature(enabled: enabled);
      if (mounted) SkyToast.success(context, l10n.giftFeatureSaved);
    });
    if (mounted) setState(() => _featureSaving = false);
  }

  Future<void> _scan() async {
    final l10n = AppLocalizations.of(context);
    final raw = (await scanGiftQuery(context))?.trim();
    if (raw == null || !mounted) return;
    if (raw.length != GiftCardRules.queryIdLength ||
        !RegExp(r"^[0-9]+$").hasMatch(raw)) {
      SkyToast.error(context, l10n.giftQueryInvalid);
      return;
    }
    _query.text = raw;
  }

  /// 服务端按未售出与当前口径筛好 CSV，交给系统分享 / 保存。
  Future<void> _export() async {
    setState(() => _exporting = true);
    await _run(() async {
      final file = await ref
          .read(giftCardsControllerProvider.notifier)
          .exportUnsold();
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[
            XFile.fromData(
              Uint8List.fromList(utf8.encode(file.content)),
              mimeType: _csv,
              name: file.filename,
            ),
          ],
          fileNameOverrides: <String>[file.filename],
        ),
      );
    });
    if (mounted) setState(() => _exporting = false);
  }

  Future<void> _remove(GiftCard card, DeletionMode mode) => _run(() async {
    await ref.read(giftCardsControllerProvider.notifier).remove(card, mode);
    if (mounted) {
      SkyToast.success(context, AppLocalizations.of(context).giftDeleted);
    }
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(giftCardsControllerProvider);
    ref.watch(authControllerProvider.select((s) => s.value?.sessionOrNull));
    final view = state.value;
    final query = _query.text;
    final now = DateTime.now();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final List<Widget> content;
    if (view == null && state.hasError) {
      content = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(giftCardsControllerProvider),
        ),
      ];
    } else if (view == null) {
      content = <Widget>[
        Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(2)),
                  subtitle: Text(BoneMock.words(4)),
                ),
            ],
          ),
        ),
      ];
    } else {
      final cards = view.cards
          .where(
            (c) => query.isEmpty
                ? c.category(now) == _category
                : c.queryId.contains(query),
          )
          .toList();
      final t = view.totals;
      String amount(num v) => yen(v, locale);
      content = <Widget>[
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SwitchListTile(
                title: Text(l10n.giftFeatureSwitch),
                subtitle: Text(l10n.giftFeatureHint),
                value: view.feature.enabled,
                onChanged:
                    _featureSaving || state.isLoading || !_allows("modify")
                    ? null
                    : _setFeature,
              ),
            ],
          ),
        ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        if (query.isEmpty) ...<Widget>[
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              leading: const Icon(LucideIcons.chartColumn),
              title: Text(l10n.giftTotals),
              subtitle: Text(
                "${l10n.giftIssuedAmount} ${amount(t.issuedAmount)}",
              ),
              childrenPadding: const EdgeInsets.fromLTRB(
                SkySemanticSpacing.cardPadding,
                0,
                SkySemanticSpacing.cardPadding,
                SkySemanticSpacing.cardPadding,
              ),
              children: <Widget>[
                InfoRow(l10n.giftIssuedAmount, amount(t.issuedAmount)),
                InfoRow(l10n.giftValidAmount, amount(t.validAmount)),
                InfoRow(l10n.giftInvalidAmount, amount(t.invalidAmount)),
                InfoRow(l10n.giftSoldAmount, amount(t.soldAmount)),
                InfoRow(l10n.giftUsedAmount, amount(t.usedAmount)),
                InfoRow(
                  l10n.giftUnusedValidAmount,
                  amount(t.unusedValidAmount),
                ),
                InfoRow(
                  l10n.giftUnusedInvalidAmount,
                  amount(t.unusedInvalidAmount),
                ),
                InfoRow(l10n.giftIssuedCount, "${t.issuedCount}"),
                InfoRow(l10n.giftValidCount, "${t.validCount}"),
                InfoRow(l10n.giftInvalidCount, "${t.invalidCount}"),
                InfoRow(l10n.giftSoldCount, "${t.soldCount}"),
                InfoRow(l10n.giftUsedCount, "${t.usedCount}"),
                InfoRow(l10n.giftUnusedValidCount, "${t.unusedValidCount}"),
                InfoRow(l10n.giftUnusedInvalidCount, "${t.unusedInvalidCount}"),
              ],
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          SegmentedButton<GiftCategory>(
            showSelectedIcon: false,
            segments: <ButtonSegment<GiftCategory>>[
              for (final c in GiftCategory.values)
                ButtonSegment<GiftCategory>(
                  value: c,
                  label: Text(giftCategoryLabel(c, l10n)),
                ),
            ],
            selected: <GiftCategory>{_category},
            onSelectionChanged: (s) => setState(() => _category = s.first),
          ),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _exporting || state.isLoading ? null : _export,
            icon: const Icon(LucideIcons.download),
            label: Text(l10n.giftExportUnsold),
          ),
        ),
        if (cards.isEmpty)
          SkyEmptyState(
            icon: LucideIcons.gift,
            title: query.isEmpty ? l10n.giftEmpty : l10n.giftNotFound,
            description: query.isEmpty
                ? l10n.giftEmptyHint
                : l10n.giftQueryHint,
          )
        else
          for (final card in cards)
            Padding(
              key: ValueKey(card.id),
              padding: const EdgeInsets.only(bottom: SkySpacing.s12),
              child: DeletionSwipe(
                scope: DeletionScope.flight,
                enabled: _allows("delete") && !state.isLoading,
                onDelete: (mode) => _remove(card, mode),
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () =>
                        context.push(context.childLocation(<String>[card.id])),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        SkySemanticSpacing.cardPadding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: SkySpacing.s12,
                        children: <Widget>[
                          GiftCodeRow(
                            title: l10n.giftQueryId,
                            value: card.queryId,
                            copyValue: card.queryId,
                          ),
                          GiftCodeRow(
                            title: l10n.giftCdk,
                            value: card.formattedCdk ?? "-",
                            copyValue: card.cdk,
                          ),
                          Text(
                            "${amount(card.faceAmount)} · "
                            "${giftPlatformLabel(card.platform, l10n)} · "
                            "${card.saleAmount == 0 ? l10n.giftGift : l10n.giftSale}",
                            style: theme.textTheme.bodyMedium,
                          ),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  "${l10n.giftExpires}: "
                                  "${BusinessTime.formatDate(card.lastValidAt, locale)}",
                                  style: muted,
                                ),
                              ),
                              Text(
                                giftCategoryLabel(card.category(now), l10n),
                                style: muted,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleGiftCards),
        actions: <Widget>[
          if (_allows("add"))
            IconButton(
              tooltip: l10n.giftNew,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => context.push(
                context.childLocation(<String>[RoutePath.giftNewSegment]),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref
            .read(giftCardsControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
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
              controller: _query,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(GiftCardRules.queryIdLength),
              ],
              decoration: InputDecoration(
                hintText: l10n.giftQueryId,
                prefixIcon: const Icon(LucideIcons.search),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (query.isNotEmpty)
                      IconButton(
                        tooltip: l10n.commonClose,
                        icon: const Icon(LucideIcons.x),
                        onPressed: _query.clear,
                      ),
                    IconButton(
                      tooltip: l10n.scanTitle,
                      icon: const Icon(LucideIcons.scanLine),
                      onPressed: _scan,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            ...content,
          ],
        ),
      ),
    );
  }
}

const String _module = "giftCards";
const String _csv = "text/csv";
const int _skeletonRows = 4;
