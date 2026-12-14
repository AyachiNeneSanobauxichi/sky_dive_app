import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/registration/domain/index.dart";

part "registration_dto.freezed.dart";
part "registration_dto.g.dart";

@freezed
abstract class ParticipationDto with _$ParticipationDto {
  const ParticipationDto._();

  const factory ParticipationDto({
    required String participationId,
    required String bookingId,
    required String businessDate,
    required String customerName,
    num? weight,
    required String arrivedAt,
    required bool paid,
    String? paymentConfirmedAt,
    required String state,
    required int revision,
    String? admittedAt,
    required bool documentsConfirmed,
    @Default(0) int cameraRequired,
    num? confirmedWeightKg,
    String? weightConfirmedAt,
  }) = _ParticipationDto;

  factory ParticipationDto.fromJson(Map<String, dynamic> json) =>
      _$ParticipationDtoFromJson(json);

  Participation toEntity() => Participation(
    participationId: participationId,
    bookingId: bookingId,
    businessDate: businessDate,
    customerName: customerName,
    weight: weight?.toDouble(),
    arrivedAt: DateTime.parse(arrivedAt),
    paid: paid,
    paymentConfirmedAt: DateTime.tryParse(paymentConfirmedAt ?? ""),
    state: state,
    revision: revision,
    admittedAt: DateTime.tryParse(admittedAt ?? ""),
    documentsConfirmed: documentsConfirmed,
    cameraRequired: cameraRequired,
    confirmedWeightKg: confirmedWeightKg?.toDouble(),
    weightConfirmedAt: DateTime.tryParse(weightConfirmedAt ?? ""),
  );
}

@freezed
abstract class CheckinTermsDto with _$CheckinTermsDto {
  const CheckinTermsDto._();

  const factory CheckinTermsDto({
    required String locale,
    required String version,
    @Default(<String, String>{}) Map<String, String> documents,
    required int revision,
  }) = _CheckinTermsDto;

  factory CheckinTermsDto.fromJson(Map<String, dynamic> json) =>
      _$CheckinTermsDtoFromJson(json);

  CheckinTerms toEntity() => CheckinTerms(
    locale: locale,
    version: version,
    documents: documents,
    revision: revision,
  );
}

@freezed
abstract class GiftSettlementDto with _$GiftSettlementDto {
  const GiftSettlementDto._();

  const factory GiftSettlementDto({
    required bool valid,
    String? reason,
    required String orderAt,
    required num faceAmount,
    required num deductedAmount,
    required num grossAmount,
    required num payableAmount,
  }) = _GiftSettlementDto;

  factory GiftSettlementDto.fromJson(Map<String, dynamic> json) =>
      _$GiftSettlementDtoFromJson(json);

  GiftSettlement toEntity() => GiftSettlement(
    valid: valid,
    reason: reason,
    orderAt: DateTime.parse(orderAt),
    faceAmount: faceAmount.toDouble(),
    deductedAmount: deductedAmount.toDouble(),
    grossAmount: grossAmount.toDouble(),
    payableAmount: payableAmount.toDouble(),
  );
}

/// 现场书类确认（三份文书 + 证件正反面 + 签名 + PDF 的文件 id）。
class ConsentFormDto {
  const ConsentFormDto({
    required this.requestId,
    required this.revision,
    required this.locale,
    required this.termsVersion,
    required this.identityDocumentId,
    required this.identityBackDocumentId,
    required this.signatureDocumentId,
    required this.pdfDocumentId,
    required this.signedAt,
  });

  final String requestId;
  final int revision;
  final String locale;
  final String termsVersion;
  final String identityDocumentId;
  final String identityBackDocumentId;
  final String signatureDocumentId;
  final String pdfDocumentId;
  final String signedAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
    "requestId": requestId,
    "revision": revision,
    "locale": locale,
    "termsVersion": termsVersion,
    "identityDocumentId": identityDocumentId,
    "identityBackDocumentId": identityBackDocumentId,
    "signatureDocumentId": signatureDocumentId,
    "pdfDocumentId": pdfDocumentId,
    "signedAt": signedAt,
    // 三项确认只有全部勾选才能提交，服务端要求必须为 true。
    "privacyConfirmed": true,
    "termsConfirmed": true,
    "pledgeConfirmed": true,
  };
}
