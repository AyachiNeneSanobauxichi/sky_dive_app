import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/reservations/data/dto/index.dart";
import "package:sky_dive/features/reservations/data/reservations_remote_data_source.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 预约仓库：DTO → 实体，网络异常 → [Failure]。
class ReservationsRepository {
  const ReservationsRepository(this._source);

  final ReservationsRemoteDataSource _source;

  // —— 航线 ——

  Future<List<Slot>> slots({
    required String from,
    required String to,
    String? baseId,
  }) => _guard(() async {
    final list = await _source.slots(from: from, to: to, baseId: baseId);
    return list
        .map((e) => SlotDto.fromJson(e as Map<String, dynamic>).toEntity())
        .toList(growable: false);
  });

  /// 新建（[loadId] 为 null）或修改航线。[requestId] 由编辑页持有，同内容重试复用。
  Future<void> saveSlot({
    int? loadId,
    required SlotDraft draft,
    required String requestId,
  }) => _guard(() async {
    final body = SlotFormDto.fromDraft(draft, requestId);
    if (loadId == null) {
      await _source.createSlot(body);
    } else {
      await _source.updateSlot(loadId, body);
    }
  });

  Future<SlotDeletionPreview> slotDeletionPreview(
    int loadId,
    DeletionMode mode,
  ) => _guard(
    () async => SlotDeletionPreviewDto.fromJson(
      await _source.slotDeletionPreview(
        loadId,
        physical: mode.isPhysical,
        deletionFlag: mode.flag,
      ),
    ).toEntity(),
  );

  Future<void> deleteSlot(SlotDeletionPreview preview, String requestId) =>
      _guard(
        () => _source.deleteSlot(
          preview.loadId,
          SlotDeleteDto(
            requestId: requestId,
            revision: preview.revision,
            previewToken: preview.token,
            physical: preview.physical,
            deletionFlag: preview.physical || preview.status == 0
                ? null
                : preview.status,
          ),
        ),
      );

  Future<List<BookingSummary>> slotBookings(int loadId) => _guard(
    () => readAllPages(
      (page) => _source.slotBookings(loadId, page: page, size: defaultPageSize),
      (json) => BookingSummaryDto.fromJson(json).toEntity(),
    ),
  );

  Future<void> contactMail(
    int loadId, {
    required String requestId,
    required List<String> bookingIds,
    required String subject,
    required String body,
  }) => _guard(
    () => _source.contactMail(
      loadId,
      requestId: requestId,
      bookingIds: bookingIds,
      subject: subject,
      body: body,
    ),
  );

  // —— 顾客 ——

  Future<List<BookingSummary>> searchBookings({
    required String from,
    required String to,
    required String query,
    String? baseId,
  }) => _guard(
    () => readAllPages(
      (page) => _source.searchBookings(
        from: from,
        to: to,
        name: query,
        baseId: baseId,
        page: page,
        size: defaultPageSize,
      ),
      (json) => BookingSummaryDto.fromJson(json).toEntity(),
    ),
  );

  Future<BookingDetails> booking(String id) => _guard(
    () async =>
        BookingDetailsDto.fromJson(await _source.booking(id)).toEntity(),
  );

  Future<void> updateBooking({
    required BookingDetails details,
    required int loadId,
    required ReserverInfo info,
    int? changeCount,
    required String requestId,
  }) => _guard(
    () => _source.updateBooking(
      details.booking.bookingId,
      BookingEditDto(
        requestId: requestId,
        revision: details.booking.revision,
        loadId: loadId,
        info: ReserverInfoDto.fromEntity(info),
        changeCount: changeCount,
      ),
    ),
  );

  Future<void> deleteBooking(String id, int revision, DeletionMode mode) =>
      _guard(
        () => _source.deleteBooking(
          id,
          MutationDto(
            requestId: newRequestId(),
            revision: revision,
            physical: mode.isPhysical,
            deletionFlag: mode.flag,
          ),
        ),
      );

  Future<BookingRemarks> remarks(String id) => _guard(() async {
    final json = await _source.remarks(id);
    return _remarks(json);
  });

  Future<BookingRemarks> saveRemarks(String id, BookingRemarks remarks) =>
      _guard(
        () async => _remarks(
          await _source.saveRemarks(
            id,
            content: remarks.content,
            revision: remarks.revision,
          ),
        ),
      );

  static BookingRemarks _remarks(Map<String, dynamic> json) => BookingRemarks(
    content: json["content"] as String? ?? "",
    revision: (json["revision"] as num?)?.toInt() ?? 0,
  );

  Future<void> moveSection(BookingSummary booking, BookingSection section) =>
      _guard(
        () => _source.moveSection(
          booking.bookingId,
          requestId: newRequestId(),
          revision: booking.revision,
          section: section.code,
        ),
      );

  Future<List<OverdueBooking>> overdue() => _guard(
    () => readAllPages(
      (page) => _source.overdue(page: page, size: defaultPageSize),
      (json) => OverdueBookingDto.fromJson(json).toEntity(),
    ),
  );

  /// 只要总数（入口卡片上的数字）：取一条，读 `total`。
  Future<int> overdueCount() => _guard(() async {
    final json = await _source.overdue(page: 0, size: 1);
    return PageDto<Object?>.fromJson(json, (e) => e).total;
  });

  Future<void> markNoShow(OverdueBooking booking) => _guard(
    () => _source.markNoShow(
      booking.bookingId,
      MutationDto(requestId: newRequestId(), revision: booking.revision),
    ),
  );

  // —— 素材 ——

  Future<MediaOverview> media(String bookingId) => _guard(
    () async =>
        MediaOverviewDto.fromJson(await _source.media(bookingId)).toEntity(),
  );

  Future<MediaAsset> startUpload(String bookingId, MediaDraft draft) => _guard(
    () async => MediaAssetDto.fromJson(
      await _source.startUpload(
        bookingId,
        draft.id,
        fileName: draft.name,
        contentType: draft.contentType,
        byteSize: draft.byteSize,
        sha256: draft.sha256,
      ),
    ).toEntity(),
  );

  Future<MediaAsset> uploadChunk(
    String bookingId,
    String assetId,
    int offset,
    List<int> bytes,
  ) => _guard(
    () async => MediaAssetDto.fromJson(
      await _source.uploadChunk(
        bookingId,
        assetId,
        offset: offset,
        bytes: bytes,
      ),
    ).toEntity(),
  );

  Future<void> assetAction(String bookingId, String assetId, String action) =>
      _guard(() => _source.assetAction(bookingId, assetId, action));

  Future<void> deliver(
    String bookingId, {
    required String requestId,
    required List<String> assetIds,
  }) => _guard(
    () => _source.deliver(bookingId, requestId: requestId, assetIds: assetIds),
  );

  /// 手动登记，返回现场记录 id（详情由登记模块读取）。
  Future<String> manualRegistration(
    String bookingId, {
    required String requestId,
  }) => _guard(() async {
    final json = await _source.manualRegistration(
      bookingId,
      requestId: requestId,
    );
    return json["participationId"] as String;
  });

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AppException catch (e) {
      throw e.toFailure();
    } on Failure {
      rethrow;
    } on TypeError {
      throw const Failure.unknown();
    }
  }
}

/// 素材单个操作名（BB `media/{assetId}/{action}`）。
abstract final class MediaAction {
  static const String complete = "complete";
  static const String retry = "retry";
  static const String cancel = "cancel";
}
