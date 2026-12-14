import "dart:async";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 预约（对齐 CC `RemoteSlotsView`）。
///
/// - 搜索框有内容时：按顾客姓名或生日搜索，列出顾客（不受航线日期限制）；
/// - 否则：开放 / 关闭航线切换、地点、起止日期、添加航线、未到场顾客入口、航线卡。
/// - 顾客卡左滑取消 / 删除；航线卡滑动后进入删除预览确认页。
class ReservationsScreen extends ConsumerStatefulWidget {
  const ReservationsScreen({super.key});

  @override
  ConsumerState<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ConsumerState<ReservationsScreen> {
  final _search = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _search.text = ref.read(reservationFilterControllerProvider).query;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  /// 输入停顿后再查（对齐 CC 250ms），避免每敲一个字打一次接口。
  void _onQueryChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(_searchDelay, () {
      ref.read(reservationFilterControllerProvider.notifier).setQuery(value);
    });
  }

  void _clearQuery() {
    _debounce?.cancel();
    _search.clear();
    setState(() {});
    ref.read(reservationFilterControllerProvider.notifier).setQuery("");
  }

  Future<void> _deleteBooking(BookingSummary booking, DeletionMode mode) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref
          .read(reservationBoardControllerProvider.notifier)
          .deleteBooking(booking, mode);
      if (mounted) SkyToast.success(context, l10n.deletionDone);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(reservationFilterControllerProvider);
    final board = ref.watch(reservationBoardControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows("reservations", op) ?? false;
    final typing = _search.text.trim().isNotEmpty;
    final value = board.value;

    final List<Widget> content;
    if (value == null && board.hasError) {
      content = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(board.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: board.isLoading,
          onRetry: () => ref.invalidate(reservationBoardControllerProvider),
        ),
      ];
    } else if (value == null) {
      content = <Widget>[
        Skeletonizer(
          child: Column(
            spacing: SkySemanticSpacing.itemGap,
            children: <Widget>[
              for (var i = 0; i < _skeletonCount; i++)
                SlotCard(slot: _placeholder, onTap: () {}),
            ],
          ),
        ),
      ];
    } else if (value.searching) {
      content = _customers(value.customers, canDelete: allows("delete"));
    } else {
      content = _slots(
        visibleSlots(value, filter),
        canEdit: allows("modify"),
        canDelete: allows("routeDelete"),
        overdue: value.overdueCount,
      );
    }

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => ref
            .read(reservationBoardControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由页面错误态展示，下拉动作本身照常收起。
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
            if (!allows("unlimited"))
              Padding(
                padding: const EdgeInsets.only(bottom: SkySpacing.s8),
                child: _Note(
                  icon: LucideIcons.calendar,
                  text: l10n.reservationWindow,
                ),
              ),
            TextField(
              controller: _search,
              onChanged: _onQueryChanged,
              onTapOutside: skyDismissKeyboardOnTapOutside,
              textInputAction: TextInputAction.search,
              autocorrect: false,
              decoration: InputDecoration(
                hintText: l10n.reservationSearch,
                prefixIcon: const Icon(
                  LucideIcons.search,
                  size: SkyIconSize.md,
                ),
                suffixIcon: typing
                    ? IconButton(
                        tooltip: l10n.commonCancel,
                        onPressed: _clearQuery,
                        icon: const Icon(LucideIcons.x, size: SkyIconSize.md),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            if (typing)
              _Note(icon: LucideIcons.info, text: l10n.reservationSearchHint)
            else
              _Filters(
                filter: filter,
                bases: value?.bases ?? const <OperationalOption>[],
                canAdd: allows("add"),
              ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            ...content,
          ],
        ),
      ),
    );
  }

  List<Widget> _customers(
    List<BookingSummary> customers, {
    required bool canDelete,
  }) {
    final l10n = AppLocalizations.of(context);
    if (customers.isEmpty) {
      return <Widget>[
        SkyEmptyState(
          icon: LucideIcons.userX,
          title: l10n.reservationNoPeople,
          description: l10n.reservationSearchHint,
        ),
      ];
    }
    return <Widget>[
      for (final booking in customers)
        Padding(
          key: ValueKey(booking.bookingId),
          padding: const EdgeInsets.only(bottom: SkySpacing.s8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(SkyRadius.card),
            child: DeletionSwipe(
              scope: DeletionScope.cancellation,
              enabled: canDelete,
              groupTag: _swipeGroup,
              onDelete: (mode) => _deleteBooking(booking, mode),
              child: Card(
                margin: EdgeInsets.zero,
                child: InkWell(
                  onTap: () => context.push(
                    context.childLocation(<String>[
                      RoutePath.bookingsSegment,
                      booking.bookingId,
                    ]),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: CustomerLabel(
                            name: booking.customerName,
                            group: booking.groupName,
                            cameras: booking.cameraCount,
                            status: booking.bookingStatus,
                          ),
                        ),
                        Icon(
                          LucideIcons.chevronRight,
                          size: SkyIconSize.sm,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
    ];
  }

  List<Widget> _slots(
    List<Slot> slots, {
    required bool canEdit,
    required bool canDelete,
    required int? overdue,
  }) {
    final l10n = AppLocalizations.of(context);
    return <Widget>[
      _OverdueEntry(
        count: overdue,
        onTap: () => context.push(
          context.childLocation(<String>[RoutePath.overdueSegment]),
        ),
      ),
      const SizedBox(height: SkySemanticSpacing.itemGap),
      if (slots.isEmpty)
        SkyEmptyState(
          icon: LucideIcons.calendar,
          title: l10n.reservationNoSlots,
          description: l10n.reservationNoSlotsHint,
        ),
      for (final slot in slots)
        Padding(
          key: ValueKey("${slot.loadId}|${slot.revision}"),
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(SkyRadius.card),
            child: DeletionSwipe(
              scope: DeletionScope.flight,
              enabled: canDelete,
              groupTag: _swipeGroup,
              // 航线删除先看服务端预览（会波及哪些顾客），确认在预览页做。
              confirm: false,
              onDelete: (mode) => context.push(
                Uri(
                  path: context.childLocation(<String>[
                    RoutePath.slotsSegment,
                    slot.loadId.toString(),
                    RoutePath.slotDeleteSegment,
                  ]),
                  queryParameters: <String, String>{RouteQuery.mode: mode.name},
                ).toString(),
              ),
              child: SlotCard(
                slot: slot,
                onTap: () => context.push(
                  context.childLocation(<String>[
                    RoutePath.slotsSegment,
                    slot.loadId.toString(),
                  ]),
                ),
                onEdit: canEdit
                    ? () => context.push(
                        context.childLocation(<String>[
                          RoutePath.slotsSegment,
                          slot.loadId.toString(),
                          RoutePath.slotEditSegment,
                        ]),
                      )
                    : null,
              ),
            ),
          ),
        ),
    ];
  }
}

const Duration _searchDelay = Duration(milliseconds: 250);
const Object _swipeGroup = ReservationsScreen;
const int _skeletonCount = 3;

final Slot _placeholder = Slot(
  loadId: 202601010900,
  planeNo: "",
  startAt: DateTime.utc(2026),
  endAt: DateTime.utc(2026),
  capacity: SlotRules.defaultCapacity,
  cameraCapacity: SlotRules.defaultCameraCapacity,
  status: SlotRules.statusOpen,
  pricingDayType: PricingDayType.automatic.code,
  revision: 0,
  bookedPeople: 0,
  bookedCamera: 0,
  baseName: BoneMock.city,
  aircraftName: BoneMock.name,
);

/// 开放 / 关闭、地点、起止日期、添加航线。
class _Filters extends ConsumerWidget {
  const _Filters({
    required this.filter,
    required this.bases,
    required this.canAdd,
  });

  final ReservationFilter filter;
  final List<OperationalOption> bases;
  final bool canAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(reservationFilterControllerProvider.notifier);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String label(String key) {
      final date = BusinessTime.dateOf(key);
      return date == null ? key : DateFormat.yMMMd(locale).format(date);
    }

    Future<String?> pick(String current, {String? first}) async {
      final initial = BusinessTime.dateOf(current) ?? DateTime.now();
      final firstDate =
          (first == null ? null : BusinessTime.dateOf(first)) ??
          DateTime(_minYear);
      final picked = await showDatePicker(
        context: context,
        initialDate: initial.isBefore(firstDate) ? firstDate : initial,
        firstDate: firstDate,
        lastDate: DateTime(_maxYear),
      );
      return picked == null ? null : BusinessTime.keyOf(picked);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySpacing.s8,
      children: <Widget>[
        SegmentedButton<bool>(
          segments: <ButtonSegment<bool>>[
            ButtonSegment<bool>(value: true, label: Text(l10n.reservationOpen)),
            ButtonSegment<bool>(
              value: false,
              label: Text(l10n.reservationClosed),
            ),
          ],
          selected: <bool>{filter.showOpen},
          showSelectedIcon: false,
          onSelectionChanged: (v) {
            HapticFeedback.selectionClick();
            notifier.setShowOpen(v.first);
          },
        ),
        PopupMenuButton<String>(
          initialValue: filter.baseId ?? _allBases,
          tooltip: l10n.slotLocation,
          onSelected: (id) {
            HapticFeedback.selectionClick();
            notifier.setBase(id == _allBases ? null : id);
          },
          itemBuilder: (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: _allBases,
              child: Text(l10n.flightsAllBases),
            ),
            for (final b in bases)
              PopupMenuItem<String>(value: b.id, child: Text(b.name)),
          ],
          child: _Field(
            caption: l10n.slotLocation,
            value:
                bases
                    .where((b) => b.id == filter.baseId)
                    .map((b) => b.name)
                    .firstOrNull ??
                l10n.flightsAllBases,
            trailing: LucideIcons.chevronDown,
          ),
        ),
        Row(
          spacing: SkySpacing.s8,
          children: <Widget>[
            Expanded(
              child: _Field(
                caption: l10n.flightsFrom,
                value: label(filter.from),
                onTap: () async {
                  final day = await pick(filter.from);
                  if (day != null) notifier.setFrom(day);
                },
              ),
            ),
            Expanded(
              child: _Field(
                caption: l10n.flightsTo,
                value: label(filter.to),
                onTap: () async {
                  final day = await pick(filter.to, first: filter.from);
                  if (day != null) notifier.setTo(day);
                },
              ),
            ),
          ],
        ),
        if (canAdd)
          SkyButton(
            label: l10n.slotAdd,
            icon: LucideIcons.plus,
            onPressed: () => context.push(
              context.childLocation(RoutePath.slotNewPath.split("/")),
            ),
          ),
      ],
    );
  }
}

const String _allBases = "";
const int _minYear = 2020;
const int _maxYear = 2100;

class _Field extends StatelessWidget {
  const _Field({
    required this.caption,
    required this.value,
    this.onTap,
    this.trailing,
  });

  final String caption;
  final String value;
  final VoidCallback? onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final body = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: SkyControlSize.input),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SkySpacing.s12,
          vertical: SkySpacing.s6,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    caption,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (trailing != null)
              Icon(
                trailing,
                size: SkyIconSize.sm,
                color: theme.colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
    return Material(
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(SkyRadius.input),
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? body : InkWell(onTap: onTap, child: body),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SkySpacing.s6,
      children: <Widget>[
        Icon(icon, size: SkyIconSize.xs, color: color),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

/// 未到场顾客入口（带人数）。
class _OverdueEntry extends StatelessWidget {
  const _OverdueEntry({required this.count, required this.onTap});

  final int? count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final count = this.count;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: SkyControlSize.input),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: SkySemanticSpacing.cardPadding,
            ),
            child: Row(
              spacing: SkySpacing.s8,
              children: <Widget>[
                const Icon(LucideIcons.calendarClock, size: SkyIconSize.md),
                Expanded(
                  child: Text(
                    l10n.overdueTitle,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                if (count != null)
                  Text(
                    count.toString(),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: count > 0
                          ? context.statusColors.warning
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                Icon(
                  LucideIcons.chevronRight,
                  size: SkyIconSize.sm,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
