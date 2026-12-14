import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/reservations_controller.dart";
import "package:sky_dive/features/reservations/domain/index.dart";

part "slot_roster_controller.g.dart";

/// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
///
/// 每次写成功都重读名单：分区与版本以服务端为准。
@riverpod
class SlotRosterController extends _$SlotRosterController {
  @override
  Future<List<BookingSummary>> build(int loadId) {
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    return ref.read(reservationsRepositoryProvider).slotBookings(loadId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> _afterWrite() async {
    // 航线卡上的已约人数也跟着变。
    ref.invalidate(reservationBoardControllerProvider);
    await refresh();
  }

  Future<void> move(BookingSummary booking, BookingSection section) async {
    try {
      await ref
          .read(reservationsRepositoryProvider)
          .moveSection(booking, section);
    } finally {
      await _afterWrite();
    }
  }

  Future<void> remove(BookingSummary booking, DeletionMode mode) async {
    try {
      await ref
          .read(reservationsRepositoryProvider)
          .deleteBooking(booking.bookingId, booking.revision, mode);
    } finally {
      await _afterWrite();
    }
  }

  /// 给选中的顾客发联系邮件（逐客发送，成功只表示已入队）。
  Future<void> contactMail({
    required String requestId,
    required List<String> bookingIds,
    required String subject,
    required String body,
  }) => ref
      .read(reservationsRepositoryProvider)
      .contactMail(
        loadId,
        requestId: requestId,
        bookingIds: bookingIds,
        subject: subject,
        body: body,
      );
}

/// 航线删除预览（滑动删除后进入确认页）。
@riverpod
Future<SlotDeletionPreview> slotDeletionPreview(
  Ref ref,
  int loadId,
  DeletionMode mode,
) =>
    ref.watch(reservationsRepositoryProvider).slotDeletionPreview(loadId, mode);
