import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/registration/data/dto/index.dart";
import "package:sky_dive/features/registration/data/registration_remote_data_source.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/features/reservations/data/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";

/// 待上传的一份文件。
typedef ConsentFile = ({
  String documentId,
  String kind,
  Uint8List bytes,
  String fileName,
  String contentType,
});

/// 登记仓库：DTO → 实体，网络异常 → [Failure]。
class RegistrationRepository {
  const RegistrationRepository(this._source);

  final RegistrationRemoteDataSource _source;

  Future<Participation> scan({
    required String requestId,
    required String bookingId,
  }) => _participation(
    () => _source.scan(requestId: requestId, content: bookingId),
  );

  /// 会员扫码，返回动作（见 [MemberScanAction]）与会员 id（有资格结果时）。
  Future<({String action, String? memberId})> memberScan({
    required String requestId,
    required String code,
  }) => _guard(() async {
    final json = await _source.memberScanAction(
      requestId: requestId,
      code: code,
    );
    final eligibility = json["eligibility"] as Map<String, dynamic>?;
    return (
      action: json["action"] as String,
      memberId: eligibility?["memberId"] as String?,
    );
  });

  Future<Participation> participation(String id) =>
      _participation(() => _source.participation(id));

  Future<BookingDetails> booking(String bookingId) => _guard(
    () async =>
        BookingDetailsDto.fromJson(await _source.booking(bookingId)).toEntity(),
  );

  /// 没有礼品券时为 null。
  Future<GiftSettlement?> giftCard(String bookingId) => _guard(() async {
    final json = await _source.giftCard(bookingId);
    final card = json["giftCard"];
    return card == null
        ? null
        : GiftSettlementDto.fromJson(card as Map<String, dynamic>).toEntity();
  });

  Future<CheckinTerms> terms(String locale) => _guard(
    () async =>
        CheckinTermsDto.fromJson(await _source.terms(locale)).toEntity(),
  );

  Future<Participation> confirmWeight(
    Participation p, {
    required String requestId,
    required double weightKg,
  }) => _participation(
    () => _source.weight(
      p.participationId,
      requestId: requestId,
      revision: p.revision,
      weightKg: weightKg,
    ),
  );

  Future<Participation> correctProfile(
    Participation p, {
    required String requestId,
    required int bookingRevision,
    required ReserverInfo info,
  }) => _participation(
    () => _source.profile(
      p.participationId,
      requestId: requestId,
      revision: p.revision,
      bookingRevision: bookingRevision,
      info: ReserverInfoDto.fromEntity(info).toJson(),
    ),
  );

  Future<Participation> setPaid(
    Participation p, {
    required String requestId,
    required bool paid,
  }) => _participation(
    () => _source.payment(
      p.participationId,
      requestId: requestId,
      revision: p.revision,
      paid: paid,
    ),
  );

  Future<Participation> admit(Participation p, {required String requestId}) =>
      _participation(
        () => _source.admission(
          p.participationId,
          requestId: requestId,
          revision: p.revision,
        ),
      );

  Future<void> uploadDocument(String bookingId, ConsentFile file) => _guard(
    () => _source.uploadDocument(
      bookingId: bookingId,
      documentId: file.documentId,
      kind: file.kind,
      bytes: file.bytes,
      fileName: file.fileName,
      contentType: file.contentType,
    ),
  );

  Future<Participation> confirmDocuments(
    String participationId,
    ConsentFormDto body,
  ) => _participation(() => _source.documents(participationId, body));

  Future<Participation> _participation(
    Future<Map<String, dynamic>> Function() request,
  ) =>
      _guard(() async => ParticipationDto.fromJson(await request()).toEntity());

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
