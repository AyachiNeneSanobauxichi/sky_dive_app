import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 航班（对齐 CC `RemoteFlightsView`）：筛选 + 航班卡列表，下拉刷新。
///
/// 卡片左滑取消 / 删除、右滑物理删除（按身份与管理模式）；点卡进名单，铅笔改航班。
class FlightsScreen extends ConsumerWidget {
  const FlightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final board = ref.watch(flightBoardControllerProvider);
    final filter = ref.watch(flightFilterControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final today = BusinessTime.todayKey();
    final canAdd =
        (session?.allows("flights", "add") ?? false) && filter.from == today;
    final canModify = session?.allows("flights", "modify") ?? false;
    final canDelete = session?.allows("flights", "delete") ?? false;

    final List<Widget> content;
    final value = board.value;
    if (value == null && board.hasError) {
      content = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(board.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: board.isLoading,
          onRetry: () => ref.invalidate(flightBoardControllerProvider),
        ),
      ];
    } else if (value == null) {
      content = <Widget>[
        Skeletonizer(
          child: Column(
            spacing: SkySemanticSpacing.itemGap,
            children: <Widget>[
              for (var i = 0; i < _skeletonCount; i++)
                FlightCard(flight: _placeholder, roster: null, onTap: () {}),
            ],
          ),
        ),
      ];
    } else {
      final flights = visibleFlights(value, filter, DateTime.now());
      content = flights.isEmpty
          ? <Widget>[
              SkyEmptyState(
                icon: LucideIcons.plane,
                title: l10n.flightsEmpty,
                description: l10n.flightsEmptyHint,
              ),
            ]
          : <Widget>[
              for (final flight in flights)
                Padding(
                  // 版本变化时重建，倒计时与内容跟着服务端结果走。
                  key: ValueKey("${flight.flightId}|${flight.revision}"),
                  padding: const EdgeInsets.only(
                    bottom: SkySemanticSpacing.itemGap,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(SkyRadius.card),
                    child: DeletionSwipe(
                      scope: DeletionScope.flight,
                      enabled: canDelete,
                      groupTag: _swipeGroup,
                      onDelete: (mode) => _delete(context, ref, flight, mode),
                      child: FlightCard(
                        flight: flight,
                        roster: value.rosters[flight.flightId],
                        onTap: () => context.push(
                          context.childLocation(<String>[flight.flightId]),
                        ),
                        onEdit:
                            canModify &&
                                flight.phase == FlightPhase.planned &&
                                flight.businessDate == today
                            ? () => context.push(
                                context.childLocation(<String>[
                                  flight.flightId,
                                  RoutePath.flightEditSegment,
                                ]),
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
            ];
    }

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => ref
            .read(flightBoardControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由页面的错误态展示，下拉动作本身照常收起。
            }),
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
            FlightFilterBar(bases: value?.bases ?? const <OperationalOption>[]),
            if (canAdd) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.itemGap),
              SkyButton(
                label: l10n.flightsAdd,
                icon: LucideIcons.plus,
                onPressed: () => context.push(
                  context.childLocation(<String>[RoutePath.flightNewSegment]),
                ),
              ),
            ],
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            ...content,
          ],
        ),
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Flight flight,
    DeletionMode mode,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref
          .read(flightBoardControllerProvider.notifier)
          .delete(flight, mode);
      if (context.mounted) SkyToast.success(context, l10n.deletionDone);
    } on Object catch (error) {
      if (context.mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }
}

/// 同一列表里只允许一张卡处于滑开状态。
const Object _swipeGroup = FlightsScreen;
const int _skeletonCount = 3;

/// 骨架屏用的假航班：字段长度接近真实数据，骨架形状才像。
final Flight _placeholder = Flight(
  flightId: "",
  flightNumber: 12,
  businessDate: "",
  baseId: "",
  baseName: BoneMock.city,
  aircraftId: "",
  aircraftName: BoneMock.name,
  flightHeight: FlightRules.defaultHeight,
  maximumPeople: FlightRules.defaultPeople,
  maximumLoadKg: 0,
  requiredPilots: FlightRules.defaultPilots,
  includesPilotWeight: true,
  includesEquipmentWeight: true,
  equipmentWeightKg: 0,
  phase: FlightPhase.completed,
  cancellationStatus: 0,
  revision: 0,
);
