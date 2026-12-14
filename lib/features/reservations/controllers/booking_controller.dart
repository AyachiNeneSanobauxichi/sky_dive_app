import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/reservations_controller.dart";
import "package:sky_dive/features/reservations/controllers/slot_roster_controller.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "booking_controller.freezed.dart";
part "booking_controller.g.dart";

/// 顾客详情页数据：预约 + 人员备注（备注有独立版本）。
@freezed
abstract class BookingView with _$BookingView {
  const factory BookingView({
    required BookingDetails details,
    required BookingRemarks remarks,
  }) = _BookingView;
}

/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。
@riverpod
class BookingController extends _$BookingController {
  @override
  Future<BookingView> build(String bookingId) async {
    final repo = ref.read(reservationsRepositoryProvider);
    final results = await Future.wait<Object>(<Future<Object>>[
      repo.booking(bookingId),
      repo.remarks(bookingId),
    ]);
    return BookingView(
      details: results[0] as BookingDetails,
      remarks: results[1] as BookingRemarks,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// 列表、航线名单、未到场列表都可能显示这位顾客：一起失效。
  void _invalidateLists(int loadId) {
    ref
      ..invalidate(reservationBoardControllerProvider)
      ..invalidate(slotRosterControllerProvider(loadId))
      ..invalidate(overdueControllerProvider);
  }

  Future<void> saveRemarks(String content) async {
    final view = state.requireValue;
    final saved = await ref
        .read(reservationsRepositoryProvider)
        .saveRemarks(bookingId, view.remarks.copyWith(content: content));
    state = AsyncData(view.copyWith(remarks: saved));
  }

  Future<void> delete(DeletionMode mode) async {
    final booking = state.requireValue.details.booking;
    await ref
        .read(reservationsRepositoryProvider)
        .deleteBooking(booking.bookingId, booking.revision, mode);
    _invalidateLists(booking.loadId);
  }

  /// 手动登记：返回现场记录 id。成功后刷新详情（状态可能随之变化）。
  Future<String> register(String requestId) async {
    final id = await ref
        .read(reservationsRepositoryProvider)
        .manualRegistration(bookingId, requestId: requestId);
    _invalidateLists(state.requireValue.details.booking.loadId);
    ref.invalidateSelf();
    return id;
  }

  /// 保存编辑。[requestId] 由编辑页持有（同内容重试复用）。
  Future<void> saveBooking({
    required int loadId,
    required ReserverInfo info,
    int? changeCount,
    required String requestId,
  }) async {
    final details = state.requireValue.details;
    await ref
        .read(reservationsRepositoryProvider)
        .updateBooking(
          details: details,
          loadId: loadId,
          info: info,
          changeCount: changeCount,
          requestId: requestId,
        );
    _invalidateLists(details.booking.loadId);
    if (loadId != details.booking.loadId) _invalidateLists(loadId);
    await refresh();
  }
}

/// 修改预约时可选的航线：今天起 7 天（对齐 CC）。
@riverpod
Future<List<Slot>> slotChoices(Ref ref) {
  final today = BusinessTime.todayKey();
  final end = BusinessTime.keyOf(
    BusinessTime.dateOf(
      today,
    )!.add(const Duration(days: BookingRules.slotChoiceDays - 1)),
  );
  return ref.watch(reservationsRepositoryProvider).slots(from: today, to: end);
}

/// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）。
@riverpod
class OverdueController extends _$OverdueController {
  @override
  Future<List<OverdueBooking>> build() =>
      ref.read(reservationsRepositoryProvider).overdue();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// 逐条标记爽约：每条都由服务端校验结束时间与版本，遇错即停（已成功的保留）。
  /// 返回成功标记的 id。
  Future<Set<String>> markNoShow(Iterable<OverdueBooking> bookings) async {
    final done = <String>{};
    final repo = ref.read(reservationsRepositoryProvider);
    try {
      for (final booking in bookings) {
        await repo.markNoShow(booking);
        done.add(booking.bookingId);
      }
    } finally {
      ref.invalidate(reservationBoardControllerProvider);
      ref.invalidateSelf();
    }
    return done;
  }
}
