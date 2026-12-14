import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/reservations/data/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "reservations_controller.freezed.dart";
part "reservations_controller.g.dart";

@riverpod
ReservationsRepository reservationsRepository(Ref ref) =>
    ReservationsRepository(
      ReservationsRemoteDataSource(ref.watch(dioClientProvider)),
    );

/// 预约页筛选。搜索词非空时进入"顾客搜索"模式（按姓名或生日，CC 同款）。
@freezed
abstract class ReservationFilter with _$ReservationFilter {
  const factory ReservationFilter({
    required String from,
    required String to,
    @Default("") String query,
    String? baseId,

    /// true = 开放航班，false = 关闭航班。
    @Default(true) bool showOpen,
  }) = _ReservationFilter;
}

@riverpod
class ReservationFilterController extends _$ReservationFilterController {
  @override
  ReservationFilter build() {
    final today = BusinessTime.todayKey();
    return ReservationFilter(from: today, to: today);
  }

  void setFrom(String day) => state = state.copyWith(
    from: day,
    to: state.to.compareTo(day) < 0 ? day : state.to,
  );

  void setTo(String day) => state = state.copyWith(
    to: day.compareTo(state.from) < 0 ? state.from : day,
  );

  void setQuery(String query) => state = state.copyWith(query: query.trim());

  void setBase(String? baseId) => state = state.copyWith(baseId: baseId);

  void setShowOpen(bool open) => state = state.copyWith(showOpen: open);
}

/// 预约看板：航线（或搜索到的顾客）+ 地点选项 + 未到场人数。
@freezed
abstract class ReservationBoard with _$ReservationBoard {
  const factory ReservationBoard({
    /// 非搜索模式下的航线。
    @Default(<Slot>[]) List<Slot> slots,

    /// 搜索模式下的顾客。
    @Default(<BookingSummary>[]) List<BookingSummary> customers,
    required bool searching,
    required List<OperationalOption> bases,
    int? overdueCount,
  }) = _ReservationBoard;
}

/// 预约看板数据。日期 / 搜索词 / 地点 / 统计口径变化时重取；开放 / 关闭是本地过滤。
@riverpod
class ReservationBoardController extends _$ReservationBoardController {
  @override
  Future<ReservationBoard> build() async {
    final f = ref.watch(
      reservationFilterControllerProvider.select(
        (f) => (f.from, f.to, f.query, f.baseId),
      ),
    );
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    final repo = ref.read(reservationsRepositoryProvider);
    final bases = await ref.read(flightsRepositoryProvider).options(_locations);
    final searching = f.$3.isNotEmpty;
    final slots = searching
        ? const <Slot>[]
        : await repo.slots(from: f.$1, to: f.$2, baseId: f.$4);
    final customers = searching
        ? await repo.searchBookings(
            from: f.$1,
            to: f.$2,
            query: f.$3,
            baseId: f.$4,
          )
        : const <BookingSummary>[];
    int? overdue;
    try {
      overdue = await repo.overdueCount();
    } on Object {
      // 只是入口上的数字，读不到时不显示，不影响主列表。
    }
    return ReservationBoard(
      slots: slots,
      customers: customers,
      searching: searching,
      bases: bases,
      overdueCount: overdue,
    );
  }

  Future<void> refresh() async {
    try {
      await ref.read(operatorModeControllerProvider.notifier).refresh();
    } on Object {
      // 模式刷新失败不阻塞列表刷新；删除动作在模式缺失时自动隐藏。
    }
    ref.invalidateSelf();
    await future;
  }

  Future<void> deleteBooking(BookingSummary booking, DeletionMode mode) async {
    await ref
        .read(reservationsRepositoryProvider)
        .deleteBooking(booking.bookingId, booking.revision, mode);
    ref.invalidateSelf();
  }

  /// 新建 / 修改航线。[requestId] 由编辑页持有，同内容重试复用。
  Future<void> saveSlot({
    int? loadId,
    required SlotDraft draft,
    required String requestId,
  }) async {
    await ref
        .read(reservationsRepositoryProvider)
        .saveSlot(loadId: loadId, draft: draft, requestId: requestId);
    ref.invalidateSelf();
  }
}

const String _locations = "locations";

/// 当前筛选下可见的航线：按开放 / 关闭过滤，固定按集合时间升序（对齐 CC）。
List<Slot> visibleSlots(ReservationBoard board, ReservationFilter filter) {
  final status = filter.showOpen
      ? SlotRules.statusOpen
      : SlotRules.statusClosed;
  return board.slots.where((s) => s.status == status).toList()
    ..sort((a, b) => a.startAt.compareTo(b.startAt));
}

/// 按 loadId 在看板里找航线（编辑页 / 名单页用）。
@riverpod
Slot? slotByLoadId(Ref ref, int loadId) {
  final board = ref.watch(reservationBoardControllerProvider).value;
  return board?.slots.where((s) => s.loadId == loadId).firstOrNull;
}
