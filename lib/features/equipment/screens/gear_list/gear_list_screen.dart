import "package:flutter/material.dart";
import "package:flutter/services.dart";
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

/// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）：搜索 + 属性筛选，
/// 点进详情；超管可物理删除（二次确认）。
class GearListScreen extends ConsumerStatefulWidget {
  const GearListScreen({super.key});

  @override
  ConsumerState<GearListScreen> createState() => _GearListScreenState();
}

class _GearListScreenState extends ConsumerState<GearListScreen> {
  late final _search = TextEditingController(
    text: ref.read(gearFilterControllerProvider).query,
  );
  bool _deleting = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _delete(Gear gear) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteEquipmentPermanently),
        content: Text(l10n.deleteEquipmentPermanentHint),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.deleteEquipmentPermanently),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _deleting = true);
    try {
      await ref.read(gearListControllerProvider.notifier).delete(gear);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.deletionDone);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  void _open(List<String> segments) =>
      context.push(context.childLocation(segments));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(gearListControllerProvider);
    final filter = ref.watch(gearFilterControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows("parachutePacks", op) ?? false;
    final canDelete =
        (session?.account.isSuperAdministrator ?? false) &&
        allows("delete") &&
        !_deleting;
    final gears = state.value;

    final Widget list;
    if (gears == null && state.hasError) {
      list = SliverToBoxAdapter(
        child: SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(gearListControllerProvider),
        ),
      );
    } else if (gears == null) {
      list = SliverToBoxAdapter(
        child: Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  leading: const Icon(LucideIcons.backpack),
                  title: Text(BoneMock.name),
                  subtitle: Text(BoneMock.words(3)),
                ),
            ],
          ),
        ),
      );
    } else if (gears.isEmpty) {
      list = SliverToBoxAdapter(
        child: SkyEmptyState(
          icon: LucideIcons.backpack,
          title: l10n.moduleParachutePacks,
          description: l10n.gearSearchHint,
        ),
      );
    } else {
      list = SliverList.separated(
        itemCount: gears.length,
        separatorBuilder: (_, _) => const SizedBox(height: SkySpacing.s8),
        itemBuilder: (context, index) {
          final gear = gears[index];
          return ClipRRect(
            key: ValueKey(gear.equipmentId),
            borderRadius: BorderRadius.circular(SkyRadius.card),
            child: DeletionSwipe(
              scope: DeletionScope.cancellation,
              enabled: canDelete,
              confirm: false,
              onDelete: (_) => _delete(gear),
              child: Card(
                margin: EdgeInsets.zero,
                child: InkWell(
                  onTap: () =>
                      _open(<String>[RoutePath.gearSegment, gear.equipmentId]),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: GearSummaryTile(gear: gear),
                  ),
                ),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleParachutePacks),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.addEquipment,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => _open(<String>[
                RoutePath.gearSegment,
                RoutePath.gearNewSegment,
              ]),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref
            .read(gearListControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: <Widget>[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                SkySemanticSpacing.screenPadding,
                SkySpacing.s16,
                SkySemanticSpacing.screenPadding,
                SkySemanticSpacing.itemGap,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  spacing: SkySpacing.s8,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: _search,
                        maxLength: GearRules.maxNameLength,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: l10n.gearSearchHint,
                          prefixIcon: const Icon(LucideIcons.search),
                          counterText: "",
                        ),
                        onSubmitted: ref
                            .read(gearFilterControllerProvider.notifier)
                            .setQuery,
                      ),
                    ),
                    // 「全部」用空串占位：PopupMenuButton 选中 null 值不会回调 onSelected。
                    PopupMenuButton<String>(
                      tooltip: l10n.gearCategory,
                      icon: Icon(
                        LucideIcons.listFilter,
                        color: filter.category == null
                            ? null
                            : Theme.of(context).colorScheme.primary,
                      ),
                      itemBuilder: (_) => <PopupMenuEntry<String>>[
                        CheckedPopupMenuItem<String>(
                          value: _allCategories,
                          checked: filter.category == null,
                          child: Text(l10n.gearAllCategories),
                        ),
                        for (final c in GearCategory.values)
                          CheckedPopupMenuItem<String>(
                            value: c.code,
                            checked: filter.category == c,
                            child: Text(gearCategoryLabel(c, l10n)),
                          ),
                      ],
                      onSelected: (code) => ref
                          .read(gearFilterControllerProvider.notifier)
                          .setCategory(GearCategory.fromCode(code)),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                SkySemanticSpacing.screenPadding,
                0,
                SkySemanticSpacing.screenPadding,
                SkySemanticSpacing.sectionGap +
                    MediaQuery.paddingOf(context).bottom,
              ),
              sliver: list,
            ),
          ],
        ),
      ),
    );
  }
}

const int _skeletonRows = 6;
const String _allCategories = "";
