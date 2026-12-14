import "dart:typed_data";

import "package:dio/dio.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/registration/data/dto/index.dart";

/// 登记数据源（BB `VisitorOperationsController` 与会员扫码动作）。
class RegistrationRemoteDataSource {
  const RegistrationRemoteDataSource(this._client);

  final DioClient _client;

  static const String _registration = "management/registration";
  static String _participation(String id) => "management/participations/$id";

  /// 扫码 / 手动登记：内容为预约 id。重复扫同一位返回同一条现场记录。
  Future<Map<String, dynamic>> scan({
    required String requestId,
    required String content,
  }) => _client.post<Map<String, dynamic>>(
    "$_registration/scan",
    data: <String, dynamic>{"requestId": requestId, "content": content},
  );

  /// 会员码扫码动作（排队 / 入场）。
  Future<Map<String, dynamic>> memberScanAction({
    required String requestId,
    required String code,
  }) => _client.post<Map<String, dynamic>>(
    "management/members/scan-action",
    data: <String, dynamic>{"requestId": requestId, "code": code},
  );

  Future<Map<String, dynamic>> booking(String bookingId) =>
      _client.get<Map<String, dynamic>>("$_registration/bookings/$bookingId");

  Future<Map<String, dynamic>> giftCard(String bookingId) =>
      _client.get<Map<String, dynamic>>(
        "$_registration/bookings/$bookingId/gift-card",
      );

  Future<Map<String, dynamic>> terms(String locale) =>
      _client.get<Map<String, dynamic>>(
        "$_registration/terms",
        query: <String, dynamic>{"locale": locale},
      );

  Future<Map<String, dynamic>> participation(String id) =>
      _client.get<Map<String, dynamic>>(_participation(id));

  Future<Map<String, dynamic>> weight(
    String id, {
    required String requestId,
    required int revision,
    required double weightKg,
  }) => _client.put<Map<String, dynamic>>(
    "${_participation(id)}/weight",
    data: <String, dynamic>{
      "requestId": requestId,
      "revision": revision,
      "weightKg": weightKg,
    },
  );

  Future<Map<String, dynamic>> profile(
    String id, {
    required String requestId,
    required int revision,
    required int bookingRevision,
    required Map<String, dynamic> info,
  }) => _client.put<Map<String, dynamic>>(
    "${_participation(id)}/profile",
    data: <String, dynamic>{
      "requestId": requestId,
      "revision": revision,
      "bookingRevision": bookingRevision,
      "info": info,
    },
  );

  Future<Map<String, dynamic>> payment(
    String id, {
    required String requestId,
    required int revision,
    required bool paid,
  }) => _client.put<Map<String, dynamic>>(
    "${_participation(id)}/payment",
    data: <String, dynamic>{
      "requestId": requestId,
      "revision": revision,
      "paid": paid,
    },
  );

  Future<Map<String, dynamic>> documents(String id, ConsentFormDto body) =>
      _client.put<Map<String, dynamic>>(
        "${_participation(id)}/documents",
        data: body.toJson(),
      );

  Future<Map<String, dynamic>> admission(
    String id, {
    required String requestId,
    required int revision,
  }) => _client.put<Map<String, dynamic>>(
    "${_participation(id)}/admission",
    data: <String, dynamic>{
      "requestId": requestId,
      "revision": revision,
      "admit": true,
    },
  );

  /// 上传一份私有文件（multipart：`kind` + `file`）。同一 [documentId] 重传幂等。
  Future<void> uploadDocument({
    required String bookingId,
    required String documentId,
    required String kind,
    required Uint8List bytes,
    required String fileName,
    required String contentType,
  }) async {
    await _client.post<dynamic>(
      "management/bookings/$bookingId/documents/$documentId",
      data: FormData.fromMap(<String, dynamic>{
        "kind": kind,
        "file": MultipartFile.fromBytes(
          bytes,
          filename: fileName,
          contentType: DioMediaType.parse(contentType),
        ),
      }),
    );
  }
}
