import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/registration/data/index.dart";

part "member_dto.freezed.dart";
part "member_dto.g.dart";

@freezed
abstract class MemberSummaryDto with _$MemberSummaryDto {
  const MemberSummaryDto._();

  const factory MemberSummaryDto({
    required String memberId,
    required String loginNo,
    required String registrationType,
    required String name,
    String? nickname,
    String? documentReviewedAt,
  }) = _MemberSummaryDto;

  factory MemberSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$MemberSummaryDtoFromJson(json);

  MemberSummary toEntity() => MemberSummary(
    memberId: memberId,
    loginNo: loginNo,
    type: MemberType.fromCode(registrationType),
    name: name,
    nickname: nickname,
    documentReviewedAt: documentReviewedAt == null
        ? null
        : DateTime.parse(documentReviewedAt!),
  );
}

@freezed
abstract class MemberApplicationDto with _$MemberApplicationDto {
  const MemberApplicationDto._();

  const factory MemberApplicationDto({
    required String applicationId,
    required int revision,
    required String kind,
    required String submittedAt,
    @Default(false) bool legacyReceipt,
  }) = _MemberApplicationDto;

  factory MemberApplicationDto.fromJson(Map<String, dynamic> json) =>
      _$MemberApplicationDtoFromJson(json);

  MemberApplication toEntity() => MemberApplication(
    applicationId: applicationId,
    revision: revision,
    kind: kind,
    submittedAt: DateTime.parse(submittedAt),
    legacyReceipt: legacyReceipt,
  );
}

@freezed
abstract class MemberFileDto with _$MemberFileDto {
  const MemberFileDto._();

  const factory MemberFileDto({
    required String fileId,
    required String category,
    required String fileName,
    required String contentType,
    required int byteSize,
    required String sha256,
  }) = _MemberFileDto;

  factory MemberFileDto.fromJson(Map<String, dynamic> json) =>
      _$MemberFileDtoFromJson(json);

  MemberFile toEntity() => MemberFile(
    fileId: fileId,
    category: category,
    fileName: fileName,
    contentType: contentType,
    byteSize: byteSize,
    sha256: sha256,
  );
}

/// 快照是会员端提交时的原样 JSON（snake_case）。
@freezed
abstract class MemberSnapshotDto with _$MemberSnapshotDto {
  const MemberSnapshotDto._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory MemberSnapshotDto({
    String? firstName,
    String? lastName,
    String? email,
    String? mobilePhone,
    String? streetLine1,
    String? birthDate,
    num? height,
    num? exitWeight,
    String? associationName,
    String? associationNumber,
    String? licenseNumber,
    String? licenseDateRow,
    int? totalJumps,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? medicationsStatus,
    String? medications,
    String? medicationAllergiesStatus,
    String? medicationAllergies,
    String? insuranceCompany,
    String? insurancePolicyNumber,
    String? insuranceExpirationDate,
    String? otherNotes,
  }) = _MemberSnapshotDto;

  factory MemberSnapshotDto.fromJson(Map<String, dynamic> json) =>
      _$MemberSnapshotDtoFromJson(json);

  MemberSnapshot toEntity() => MemberSnapshot(
    firstName: firstName,
    lastName: lastName,
    email: email,
    mobilePhone: mobilePhone,
    streetLine1: streetLine1,
    birthDate: birthDate,
    height: height?.toDouble(),
    exitWeight: exitWeight?.toDouble(),
    associationName: associationName,
    associationNumber: associationNumber,
    licenseNumber: licenseNumber,
    licenseDateRow: licenseDateRow,
    totalJumps: totalJumps,
    emergencyContactName: emergencyContactName,
    emergencyContactPhone: emergencyContactPhone,
    medicationsStatus: medicationsStatus,
    medications: medications,
    medicationAllergiesStatus: medicationAllergiesStatus,
    medicationAllergies: medicationAllergies,
    insuranceCompany: insuranceCompany,
    insurancePolicyNumber: insurancePolicyNumber,
    insuranceExpirationDate: insuranceExpirationDate,
    otherNotes: otherNotes,
  );
}

@freezed
abstract class MemberApplicationDetailDto with _$MemberApplicationDetailDto {
  const MemberApplicationDetailDto._();

  const factory MemberApplicationDetailDto({
    required String applicationId,
    required String memberId,
    required int revision,
    MemberSnapshotDto? snapshot,
    @Default(false) bool legacyReceipt,
    @Default(<MemberFileDto>[]) List<MemberFileDto> files,
  }) = _MemberApplicationDetailDto;

  factory MemberApplicationDetailDto.fromJson(Map<String, dynamic> json) =>
      _$MemberApplicationDetailDtoFromJson(json);

  MemberApplicationDetail toEntity() => MemberApplicationDetail(
    applicationId: applicationId,
    memberId: memberId,
    revision: revision,
    snapshot: snapshot?.toEntity(),
    legacyReceipt: legacyReceipt,
    files: files.map((f) => f.toEntity()).toList(growable: false),
  );
}

@freezed
abstract class MemberReviewEventDto with _$MemberReviewEventDto {
  const MemberReviewEventDto._();

  const factory MemberReviewEventDto({
    required String eventId,
    required String module,
    required String decision,
    @Default("") String reason,
    required String actorName,
    required String completedAt,
  }) = _MemberReviewEventDto;

  factory MemberReviewEventDto.fromJson(Map<String, dynamic> json) =>
      _$MemberReviewEventDtoFromJson(json);

  MemberReviewEvent toEntity() => MemberReviewEvent(
    eventId: eventId,
    module: module,
    decision: decision,
    reason: reason,
    actorName: actorName,
    completedAt: DateTime.parse(completedAt),
  );
}

@freezed
abstract class MemberOriginDto with _$MemberOriginDto {
  const factory MemberOriginDto({
    required String applicationId,
    required int revision,
  }) = _MemberOriginDto;

  factory MemberOriginDto.fromJson(Map<String, dynamic> json) =>
      _$MemberOriginDtoFromJson(json);
}

@freezed
abstract class MemberModuleReviewDto with _$MemberModuleReviewDto {
  const factory MemberModuleReviewDto({@Default(0) int status}) =
      _MemberModuleReviewDto;

  factory MemberModuleReviewDto.fromJson(Map<String, dynamic> json) =>
      _$MemberModuleReviewDtoFromJson(json);
}

@freezed
abstract class MemberFacilityDto with _$MemberFacilityDto {
  const factory MemberFacilityDto({
    String? establishedEndDate,
    @Default(false) bool legacyReviewRequired,
    @Default(<String, MemberModuleReviewDto>{})
    Map<String, MemberModuleReviewDto> moduleReviews,
  }) = _MemberFacilityDto;

  factory MemberFacilityDto.fromJson(Map<String, dynamic> json) =>
      _$MemberFacilityDtoFromJson(json);
}

@freezed
abstract class MemberInsuranceDto with _$MemberInsuranceDto {
  const factory MemberInsuranceDto({String? establishedEndDate}) =
      _MemberInsuranceDto;

  factory MemberInsuranceDto.fromJson(Map<String, dynamic> json) =>
      _$MemberInsuranceDtoFromJson(json);
}

@freezed
abstract class MemberSettlementDto with _$MemberSettlementDto {
  const MemberSettlementDto._();

  const factory MemberSettlementDto({
    required String memberId,
    required String registrationType,
    required int applicationRevision,
    required int operationsRevision,
    required bool documentsApproved,
    required bool facilityPending,
    required bool insurancePending,
    required bool coursePending,
    required bool giftPending,
    GiftSettlementDto? giftCard,
    MemberOriginDto? facilityOrigin,
    MemberOriginDto? insuranceOrigin,
    MemberOriginDto? courseOrigin,
    required MemberFacilityDto facility,
    required MemberInsuranceDto insurance,
  }) = _MemberSettlementDto;

  factory MemberSettlementDto.fromJson(Map<String, dynamic> json) =>
      _$MemberSettlementDtoFromJson(json);

  MemberSettlement toEntity() {
    MemberOrigin? origin(MemberOriginDto? o) => o == null
        ? null
        : MemberOrigin(applicationId: o.applicationId, revision: o.revision);
    return MemberSettlement(
      memberId: memberId,
      type: MemberType.fromCode(registrationType),
      applicationRevision: applicationRevision,
      operationsRevision: operationsRevision,
      documentsApproved: documentsApproved,
      facilityPending: facilityPending,
      insurancePending: insurancePending,
      coursePending: coursePending,
      giftPending: giftPending,
      giftCard: giftCard?.toEntity(),
      facilityOrigin: origin(facilityOrigin),
      insuranceOrigin: origin(insuranceOrigin),
      courseOrigin: origin(courseOrigin),
      facilityEndDate: facility.establishedEndDate,
      insuranceEndDate: insurance.establishedEndDate,
      legacyReviewRequired: facility.legacyReviewRequired,
      moduleReviews: <String, int>{
        for (final e in facility.moduleReviews.entries) e.key: e.value.status,
      },
    );
  }
}

@freezed
abstract class MemberPaymentResultDto with _$MemberPaymentResultDto {
  const factory MemberPaymentResultDto({String? facilityKind}) =
      _MemberPaymentResultDto;

  factory MemberPaymentResultDto.fromJson(Map<String, dynamic> json) =>
      _$MemberPaymentResultDtoFromJson(json);
}

@freezed
abstract class MemberPaymentEventDto with _$MemberPaymentEventDto {
  const MemberPaymentEventDto._();

  const factory MemberPaymentEventDto({
    required String eventId,
    required String paidAt,
    required String actorName,
    @Default("") String note,
    MemberPaymentResultDto? result,
  }) = _MemberPaymentEventDto;

  factory MemberPaymentEventDto.fromJson(Map<String, dynamic> json) =>
      _$MemberPaymentEventDtoFromJson(json);

  MemberPaymentEvent toEntity() => MemberPaymentEvent(
    eventId: eventId,
    paidAt: DateTime.parse(paidAt),
    actorName: actorName,
    note: note,
    facilityKind: result?.facilityKind,
  );
}

@freezed
abstract class MemberHealthDto with _$MemberHealthDto {
  const MemberHealthDto._();

  const factory MemberHealthDto({
    required int applicationRevision,
    required bool healthy,
    required int revision,
    required String confirmedAt,
  }) = _MemberHealthDto;

  factory MemberHealthDto.fromJson(Map<String, dynamic> json) =>
      _$MemberHealthDtoFromJson(json);

  MemberHealth toEntity() => MemberHealth(
    applicationRevision: applicationRevision,
    healthy: healthy,
    revision: revision,
    confirmedAt: DateTime.parse(confirmedAt),
  );
}

@freezed
abstract class MemberEligibilityDto with _$MemberEligibilityDto {
  const MemberEligibilityDto._();

  const factory MemberEligibilityDto({
    required String memberId,
    required String loginNo,
    required String name,
    String? nickname,
    required String registrationType,
    required String businessDate,
    required int applicationRevision,
    required int operationsRevision,
    required bool eligibleForPool,
    @Default(<String>[]) List<String> issues,
    MemberHealthDto? health,
  }) = _MemberEligibilityDto;

  factory MemberEligibilityDto.fromJson(Map<String, dynamic> json) =>
      _$MemberEligibilityDtoFromJson(json);

  MemberEligibility toEntity() => MemberEligibility(
    memberId: memberId,
    loginNo: loginNo,
    name: name,
    nickname: nickname,
    type: MemberType.fromCode(registrationType),
    businessDate: businessDate,
    applicationRevision: applicationRevision,
    operationsRevision: operationsRevision,
    eligibleForPool: eligibleForPool,
    issues: issues,
    health: health?.toEntity(),
  );
}

@freezed
abstract class SchoolEvaluationDto with _$SchoolEvaluationDto {
  const SchoolEvaluationDto._();

  const factory SchoolEvaluationDto({
    required String id,
    required String memberId,
    required String flightId,
    required String businessDate,
    required int flightNumber,
    required String studentName,
    required String loginNo,
    required String instructorName,
    required String subject,
    required String result,
    required int lessonMinutes,
    @Default("") String comments,
    required String createdAt,
  }) = _SchoolEvaluationDto;

  factory SchoolEvaluationDto.fromJson(Map<String, dynamic> json) =>
      _$SchoolEvaluationDtoFromJson(json);

  SchoolEvaluation toEntity() => SchoolEvaluation(
    id: id,
    memberId: memberId,
    flightId: flightId,
    businessDate: businessDate,
    flightNumber: flightNumber,
    studentName: studentName,
    loginNo: loginNo,
    instructorName: instructorName,
    subject: subject,
    result: result,
    lessonMinutes: lessonMinutes,
    comments: comments,
    createdAt: DateTime.parse(createdAt),
  );
}

@freezed
abstract class SchoolEvaluationCandidateDto
    with _$SchoolEvaluationCandidateDto {
  const SchoolEvaluationCandidateDto._();

  const factory SchoolEvaluationCandidateDto({
    required String flightId,
    required String businessDate,
    required int flightNumber,
    @Default("") String subject,
    required int revision,
  }) = _SchoolEvaluationCandidateDto;

  factory SchoolEvaluationCandidateDto.fromJson(Map<String, dynamic> json) =>
      _$SchoolEvaluationCandidateDtoFromJson(json);

  SchoolEvaluationCandidate toEntity() => SchoolEvaluationCandidate(
    flightId: flightId,
    businessDate: businessDate,
    flightNumber: flightNumber,
    subject: subject,
    revision: revision,
  );
}
