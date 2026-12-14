import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/equipment/controllers/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/features/equipment/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 主伞池（对齐 CC `ServiceMainParachutes`）。
///
/// - 按主伞状态切换（默认「需要叠伞」）；需要叠伞的伞包可「叠伞完成提交」；
/// - 右上角「+」把备伞可用、尚未入池的伞包加入主伞池；滑动移出（按删除策略）；
/// - 今日叠伞数：叠伞员只看到本人，管理身份看到当日全部人员。
class MainParachutesScreen extends ConsumerStatefulWidget {
  const MainParachutesScreen({super.key});

  @override
  ConsumerState<MainParachutesScreen> createState() =>
      _MainParachutesScreenState();
}

class _MainParachutesScreenState extends ConsumerState<MainParachutesScreen> {
  MainParachuteStatus _status = MainParachuteStatus.needsPacking;
  bool _busy = false;

  MainPoolController get _controller =>
      ref.read(mainPoolControllerProvider.notifier);

  Future<void> _setIncluded(
    MainPoolItem item, {
    required bool included,
    DeletionMode? mode,
  }) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await _controller.setIncluded(item, included: included, mode: mode);
      if (mounted && !included) SkyToast.success(context, l10n.deletionDone);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(mainPoolControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows("mainParachutes", op) ?? false;
    final canPack = allows("modify");
    final pool = state.value;
    final addable = <MainPoolItem>[
      ...?pool?.items.where((i) => !i.included && i.available),
    ];

    final Widget body;
    if (pool == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(mainPoolControllerProvider),
          ),
        ],
      );
    } else if (pool == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                leading: const Icon(LucideIcons.backpack),
                title: Text(BoneMock.name),
                subtitle: Text(BoneMock.words(3)),
              ),
          ],
        ),
      );
    } else {
      body = _content(
        context,
        pool,
        canPack: canPack,
        canDelete: allows("delete") && !_busy,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleMainParachutes),
        actions: <Widget>[
          if (allows("add") && pool != null)
            PopupMenuButton<String>(
              tooltip: l10n.addToPool,
              icon: const Icon(LucideIcons.plus),
              enabled: !_busy,
              itemBuilder: (_) => addable.isEmpty
                  ? <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        enabled: false,
                        child: Text(l10n.noEligibleEquipment),
                      ),
                    ]
                  : <PopupMenuEntry<String>>[
                      for (final item in addable)
                        PopupMenuItem<String>(
                          value: item.id,
                          child: Text(item.rigName ?? l10n.gearUnnamed),
                        ),
                    ],
              onSelected: (id) {
                final item = addable.where((i) => i.id == id).firstOrNull;
                if (item != null) _setIncluded(item, included: true);
              },
            ),
        ],
      ),
      body: body,
    );
  }

  Widget _content(
    BuildContext context,
    MainPoolState pool, {
    required bool canPack,
    required bool canDelete,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final items = pool.items
        .where((i) => i.included && i.status == _status.code)
        .toList();
    final today = pool.counts.fold<int>(0, (sum, c) => sum + c.count);

    return RefreshIndicator(
      onRefresh: () => _controller.refresh().catchError((Object _) {
        // 失败由错误态展示。
      }),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          Text(l10n.packingHint, style: muted),
          if (canPack) ...<Widget>[
            const SizedBox(height: SkySpacing.s8),
            _CountRow(
              label: l10n.todayPackingCount,
              count: today,
              strong: true,
            ),
            for (final c in pool.counts)
              _CountRow(label: c.name, count: c.count),
          ],
          const SizedBox(height: SkySemanticSpacing.itemGap),
          Text(
            canPack ? l10n.packingModule : l10n.moduleMainParachutes,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: SkySpacing.s8),
          SegmentedButton<MainParachuteStatus>(
            segments: <ButtonSegment<MainParachuteStatus>>[
              for (final s in MainParachuteStatus.values)
                ButtonSegment<MainParachuteStatus>(
                  value: s,
                  label: Text(mainStatusLabel(s, l10n)),
                ),
            ],
            selected: <MainParachuteStatus>{_status},
            showSelectedIcon: false,
            onSelectionChanged: (s) => setState(() => _status = s.first),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          if (items.isEmpty)
            SkyEmptyState(
              icon: LucideIcons.backpack,
              title: mainStatusLabel(_status, l10n),
              description: l10n.noEligibleEquipment,
            ),
          for (final item in items)
            Padding(
              key: ValueKey(item.id),
              padding: const EdgeInsets.only(bottom: SkySpacing.s8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(SkyRadius.card),
                child: DeletionSwipe(
                  scope: DeletionScope.cancellation,
                  enabled: canDelete,
                  onDelete: (mode) =>
                      _setIncluded(item, included: false, mode: mode),
                  child: Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(
                        SkySemanticSpacing.cardPadding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: SkySpacing.s8,
                        children: <Widget>[
                          MainPoolSummary(item: item),
                          if (_status == MainParachuteStatus.needsPacking &&
                              canPack)
                            TextButton.icon(
                              onPressed: item.available && !_busy
                                  ? () => context.push(
                                      context.childLocation(<String>[
                                        RoutePath.packingSegment,
                                        item.id,
                                      ]),
                                    )
                                  : null,
                              icon: const Icon(
                                LucideIcons.camera,
                                size: SkyIconSize.md,
                              ),
                              label: Text(l10n.submitPacking),
                            ),
                          if (item.lastPackedAt case final at?)
                            Text(
                              "${item.lastPackedBy ?? missingValue} · "
                              "${BusinessTime.formatDate(at, locale)} "
                              "${BusinessTime.formatTime(at, locale)}",
                              style: muted,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CountRow extends StatelessWidget {
  const _CountRow({
    required this.label,
    required this.count,
    this.strong = false,
  });

  final String label;
  final int count;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = strong
        ? theme.textTheme.titleSmall
        : theme.textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s4),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(label, style: style)),
          Text(count.toString(), style: style),
        ],
      ),
    );
  }
}

const int _skeletonRows = 5;
