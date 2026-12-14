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
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/screens/slot_roster/contact_mail_sheet.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 航线顾客名单（对齐 CC `RemoteSlotRosterView`）：顾客区 + 待联系区。
///
/// - 长按已预约的顾客 → 在两区之间移动（CC 是拖柄拖动，这里换成更可靠的长按菜单）；
/// - 右上角「选择」→ 多选 / 全选 → 给选中的顾客发联系邮件；
/// - 滑动取消 / 删除预约。
class SlotRosterScreen extends ConsumerStatefulWidget {
  const SlotRosterScreen({super.key, required this.loadId});

  final int loadId;

  @override
  ConsumerState<SlotRosterScreen> createState() => _SlotRosterScreenState();
}

class _SlotRosterScreenState extends ConsumerState<SlotRosterScreen> {
  bool _selecting = false;
  final Set<String> _selected = <String>{};
  bool _changing = false;

  SlotRosterController get _controller =>
      ref.read(slotRosterControllerProvider(widget.loadId).notifier);

  Future<void> _run(Future<void> Function() action, {String? success}) async {
    if (_changing) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _changing = true);
    try {
      await action();
      if (mounted && success != null) SkyToast.success(context, success);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _changing = false);
    }
  }

  Future<void> _showMoveMenu(BookingSummary booking) async {
    final l10n = AppLocalizations.of(context);
    HapticFeedback.mediumImpact();
    final target = booking.section.other;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: ListTile(
          leading: const Icon(LucideIcons.arrowLeftRight),
          title: Text(
            target == BookingSection.customers
                ? l10n.slotMoveToCustomers
                : l10n.slotMoveToUnconfirmed,
          ),
          subtitle: Text(booking.customerName),
          onTap: () => Navigator.of(sheetContext).pop(true),
        ),
      ),
    );
    if (confirmed != true) return;
    await _run(() => _controller.move(booking, target));
  }

  void _toggleSelecting() {
    HapticFeedback.selectionClick();
    setState(() {
      _selecting = !_selecting;
      _selected.clear();
    });
  }

  Future<void> _compose() async {
    final ids = _selected.toList()..sort();
    final sent = await showContactMailSheet(
      context,
      loadId: widget.loadId,
      bookingIds: ids,
    );
    if (sent && mounted) {
      setState(() {
        _selecting = false;
        _selected.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(slotRosterControllerProvider(widget.loadId));
    final slot = ref.watch(slotByLoadIdProvider(widget.loadId));
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canModify = session?.allows("reservations", "modify") ?? false;
    final canDelete = session?.allows("reservations", "delete") ?? false;
    final items = state.value;

    final Widget body;
    if (items == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () =>
                ref.invalidate(slotRosterControllerProvider(widget.loadId)),
          ),
        ],
      );
    } else {
      final list = items ?? _placeholders;
      _selected.retainWhere((id) => list.any((b) => b.bookingId == id));
      body = Skeletonizer(
        enabled: items == null,
        child: RefreshIndicator(
          onRefresh: () => _controller.refresh().catchError((Object _) {
            // 失败由页面错误态展示。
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
              if (slot != null) _RouteInfo(slot: slot),
              if (canModify) ...<Widget>[
                Text(
                  l10n.slotMoveHint,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: SkySemanticSpacing.itemGap),
              ],
              for (final section in BookingSection.values)
                ..._section(
                  section,
                  list.where((b) => b.section == section).toList(),
                  canModify: canModify,
                  canDelete: canDelete,
                ),
            ],
          ),
        ),
      );
    }

    final total = items?.length ?? 0;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.loadId.toString()),
        actions: <Widget>[
          if (canModify)
            TextButton(
              onPressed: items == null || _changing ? null : _toggleSelecting,
              child: Text(_selecting ? l10n.commonCancel : l10n.commonSelect),
            ),
        ],
      ),
      body: body,
      bottomNavigationBar: _selecting
          ? Material(
              color: Theme.of(context).colorScheme.surface,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: SkySemanticSpacing.screenPadding,
                    vertical: SkySpacing.s8,
                  ),
                  child: Row(
                    spacing: SkySpacing.s8,
                    children: <Widget>[
                      Text("${_selected.length}/$total"),
                      const Spacer(),
                      TextButton(
                        onPressed: total == 0
                            ? null
                            : () => setState(() {
                                // 再按一次 = 取消全选（对齐 CC）。
                                final all = items!
                                    .map((b) => b.bookingId)
                                    .toSet();
                                if (_selected.length == all.length) {
                                  _selected.clear();
                                } else {
                                  _selected.addAll(all);
                                }
                              }),
                        child: Text(l10n.commonSelectAll),
                      ),
                      SkyButton(
                        label: l10n.mailSend,
                        icon: LucideIcons.mail,
                        size: SkyButtonSize.small,
                        isFullWidth: false,
                        onPressed: _selected.isEmpty ? null : _compose,
                      ),
                    ],
                  ),
                ),
              ),
            )
          : null,
    );
  }

  List<Widget> _section(
    BookingSection section,
    List<BookingSummary> bookings, {
    required bool canModify,
    required bool canDelete,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return <Widget>[
      Padding(
        padding: const EdgeInsets.only(bottom: SkySpacing.s8),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                section == BookingSection.customers
                    ? l10n.slotCustomers
                    : l10n.slotUnconfirmed,
                style: theme.textTheme.titleSmall,
              ),
            ),
            Text(
              bookings.length.toString(),
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      if (bookings.isEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: SkySpacing.s16),
          child: Text(
            l10n.slotEmptySection,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      for (final booking in bookings)
        Padding(
          key: ValueKey(booking.bookingId),
          padding: const EdgeInsets.only(bottom: SkySpacing.s8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(SkyRadius.md),
            child: DeletionSwipe(
              scope: DeletionScope.cancellation,
              enabled: canDelete && !_changing && !_selecting,
              groupTag: widget.loadId,
              onDelete: (mode) => _run(
                () => _controller.remove(booking, mode),
                success: l10n.deletionDone,
              ),
              child: Material(
                color: theme.colorScheme.surfaceContainer,
                child: InkWell(
                  onTap: _selecting
                      ? () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (!_selected.remove(booking.bookingId)) {
                              _selected.add(booking.bookingId);
                            }
                          });
                        }
                      : () => context.push(
                          context.childLocation(<String>[
                            RoutePath.bookingsSegment,
                            booking.bookingId,
                          ]),
                        ),
                  onLongPress:
                      canModify &&
                          booking.isReserved &&
                          !_changing &&
                          !_selecting
                      ? () => _showMoveMenu(booking)
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(SkySpacing.s12),
                    child: Row(
                      children: <Widget>[
                        if (_selecting)
                          Padding(
                            padding: const EdgeInsets.only(
                              right: SkySpacing.s8,
                            ),
                            child: Icon(
                              _selected.contains(booking.bookingId)
                                  ? LucideIcons.circleCheck
                                  : LucideIcons.circle,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        Expanded(
                          child: CustomerLabel(
                            name: booking.customerName,
                            group: booking.groupName,
                            cameras: booking.cameraCount,
                            status: booking.bookingStatus,
                          ),
                        ),
                        if (!_selecting)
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
            ),
          ),
        ),
      const SizedBox(height: SkySemanticSpacing.itemGap),
    ];
  }
}

/// 可折叠的航线信息（对齐 CC `ReservationRouteInformation`，默认收起）。
class _RouteInfo extends StatelessWidget {
  const _RouteInfo({required this.slot});

  final Slot slot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          title: Text(
            l10n.slotRouteInfo,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          childrenPadding: const EdgeInsets.symmetric(
            horizontal: SkySemanticSpacing.cardPadding,
          ),
          children: <Widget>[
            InfoRow(l10n.slotLocation, slot.baseName),
            InfoRow(
              l10n.slotDate,
              BusinessTime.formatDate(slot.startAt, locale),
            ),
            InfoRow(
              l10n.slotTime,
              BusinessTime.formatTime(slot.startAt, locale),
            ),
            InfoRow(l10n.slotCapacity, slot.capacity.toString()),
            InfoRow(l10n.slotCameraCapacity, slot.cameraCapacity.toString()),
            InfoRow(l10n.flightAircraft, slot.aircraftName),
          ],
        ),
      ),
    );
  }
}

/// 骨架屏用的假名单。
final List<BookingSummary> _placeholders = <BookingSummary>[
  for (var i = 0; i < 4; i++)
    BookingSummary(
      bookingId: "$i",
      loadId: 0,
      planeNo: "",
      customerName: BoneMock.name,
      bookingStatus: BookingStatus.reserved,
      changeCount: 0,
      cameraCount: 0,
      groupId: "",
      section: BookingSection.customers,
      revision: 0,
      startAt: DateTime.utc(2026),
      endAt: DateTime.utc(2026),
    ),
];
