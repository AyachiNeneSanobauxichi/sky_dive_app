import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/reservations/data/dto/index.dart";

/// 预约数据源（BB `management/slots*`、`management/bookings*`）。
class ReservationsRemoteDataSource {
  const ReservationsRemoteDataSource(this._client);

  final DioClient _client;

  static const String _slots = "management/slots";
  static const String _bookings = "management/bookings";

  static String _slot(int loadId) => "$_slots/$loadId";
  static String _booking(String id) => "$_bookings/$id";
  static String _media(String bookingId) => "${_booking(bookingId)}/media";

  // —— 航线 ——

  Future<List<dynamic>> slots({
    required String from,
    required String to,
    String? baseId,
  }) => _client.get<List<dynamic>>(
    _slots,
    query: <String, dynamic>{"from": from, "to": to, "baseId": ?baseId},
  );

  Future<Map<String, dynamic>> createSlot(SlotFormDto body) =>
      _client.post<Map<String, dynamic>>(_slots, data: body.toJson());

  Future<Map<String, dynamic>> updateSlot(int loadId, SlotFormDto body) =>
      _client.put<Map<String, dynamic>>(_slot(loadId), data: body.toJson());

  Future<Map<String, dynamic>> slotDeletionPreview(
    int loadId, {
    required bool physical,
    int? deletionFlag,
  }) => _client.get<Map<String, dynamic>>(
    "${_slot(loadId)}/deletion-preview",
    query: <String, dynamic>{
      "physical": physical.toString(),
      "deletionFlag": ?deletionFlag?.toString(),
    },
  );

  Future<void> deleteSlot(int loadId, SlotDeleteDto body) async {
    await _client.delete<dynamic>(_slot(loadId), data: body.toJson());
  }

  Future<Map<String, dynamic>> slotBookings(
    int loadId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "${_slot(loadId)}/bookings",
    query: <String, dynamic>{"page": page, "size": size},
  );

  Future<void> contactMail(
    int loadId, {
    required String requestId,
    required List<String> bookingIds,
    required String subject,
    required String body,
  }) async {
    await _client.post<dynamic>(
      "${_slot(loadId)}/contact-mail",
      data: <String, dynamic>{
        "requestId": requestId,
        "bookingIds": bookingIds,
        "subject": subject,
        "body": body,
      },
    );
  }

  // —— 顾客 ——

  /// 按姓名或生日搜索（不受航线日期范围限制以外的条件约束，见 CC）。
  Future<Map<String, dynamic>> searchBookings({
    required String from,
    required String to,
    required String name,
    String? baseId,
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    _bookings,
    query: <String, dynamic>{
      "from": from,
      "to": to,
      "name": name,
      "page": page,
      "size": size,
      "baseId": ?baseId,
    },
  );

  Future<Map<String, dynamic>> booking(String id) =>
      _client.get<Map<String, dynamic>>(_booking(id));

  Future<void> updateBooking(String id, BookingEditDto body) async {
    await _client.put<dynamic>(_booking(id), data: body.toJson());
  }

  Future<void> deleteBooking(String id, MutationDto body) async {
    await _client.delete<dynamic>(_booking(id), data: body.toJson());
  }

  Future<Map<String, dynamic>> remarks(String id) =>
      _client.get<Map<String, dynamic>>("${_booking(id)}/remarks");

  Future<Map<String, dynamic>> saveRemarks(
    String id, {
    required String content,
    required int revision,
  }) => _client.put<Map<String, dynamic>>(
    "${_booking(id)}/remarks",
    data: <String, dynamic>{"content": content, "revision": revision},
  );

  Future<void> moveSection(
    String id, {
    required String requestId,
    required int revision,
    required String section,
  }) async {
    await _client.put<dynamic>(
      "${_booking(id)}/section",
      data: <String, dynamic>{
        "requestId": requestId,
        "revision": revision,
        "section": section,
      },
    );
  }

  Future<Map<String, dynamic>> overdue({
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_bookings/overdue",
    query: <String, dynamic>{"page": page, "size": size},
  );

  Future<void> markNoShow(String id, MutationDto body) async {
    await _client.post<dynamic>("${_booking(id)}/no-show", data: body.toJson());
  }

  // —— 素材 ——

  Future<Map<String, dynamic>> media(String bookingId) =>
      _client.get<Map<String, dynamic>>(_media(bookingId));

  Future<Map<String, dynamic>> startUpload(
    String bookingId,
    String assetId, {
    required String fileName,
    required String contentType,
    required int byteSize,
    required String sha256,
  }) => _client.post<Map<String, dynamic>>(
    "${_media(bookingId)}/$assetId",
    data: <String, dynamic>{
      "fileName": fileName,
      "contentType": contentType,
      "byteSize": byteSize,
      "sha256": sha256,
    },
  );

  Future<Map<String, dynamic>> uploadChunk(
    String bookingId,
    String assetId, {
    required int offset,
    required List<int> bytes,
  }) => _client.putBytes<Map<String, dynamic>>(
    "${_media(bookingId)}/$assetId/content",
    bytes,
    query: <String, dynamic>{"offset": offset},
  );

  /// `complete` / `retry` / `cancel`。
  Future<Map<String, dynamic>> assetAction(
    String bookingId,
    String assetId,
    String action,
  ) => _client.post<Map<String, dynamic>>(
    "${_media(bookingId)}/$assetId/$action",
    data: const <String, dynamic>{},
  );

  Future<void> deliver(
    String bookingId, {
    required String requestId,
    required List<String> assetIds,
  }) async {
    await _client.post<dynamic>(
      "${_media(bookingId)}/deliveries",
      data: <String, dynamic>{"requestId": requestId, "assetIds": assetIds},
    );
  }

  // —— 登记 ——

  /// 手动登记（与扫码同一接口，内容为预约 id），返回现场记录。
  Future<Map<String, dynamic>> manualRegistration(
    String bookingId, {
    required String requestId,
  }) => _client.post<Map<String, dynamic>>(
    "management/registration/scan",
    data: <String, dynamic>{"requestId": requestId, "content": bookingId},
  );
}
