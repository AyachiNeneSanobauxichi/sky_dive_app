// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberSummaryDto _$MemberSummaryDtoFromJson(Map<String, dynamic> json) =>
    _MemberSummaryDto(
      memberId: json['memberId'] as String,
      loginNo: json['loginNo'] as String,
      registrationType: json['registrationType'] as String,
      name: json['name'] as String,
      nickname: json['nickname'] as String?,
      documentReviewedAt: json['documentReviewedAt'] as String?,
    );

Map<String, dynamic> _$MemberSummaryDtoToJson(_MemberSummaryDto instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'loginNo': instance.loginNo,
      'registrationType': instance.registrationType,
      'name': instance.name,
      'nickname': instance.nickname,
      'documentReviewedAt': instance.documentReviewedAt,
    };

_MemberApplicationDto _$MemberApplicationDtoFromJson(
  Map<String, dynamic> json,
) => _MemberApplicationDto(
  applicationId: json['applicationId'] as String,
  revision: (json['revision'] as num).toInt(),
  kind: json['kind'] as String,
  submittedAt: json['submittedAt'] as String,
  legacyReceipt: json['legacyReceipt'] as bool? ?? false,
);

Map<String, dynamic> _$MemberApplicationDtoToJson(
  _MemberApplicationDto instance,
) => <String, dynamic>{
  'applicationId': instance.applicationId,
  'revision': instance.revision,
  'kind': instance.kind,
  'submittedAt': instance.submittedAt,
  'legacyReceipt': instance.legacyReceipt,
};

_MemberFileDto _$MemberFileDtoFromJson(Map<String, dynamic> json) =>
    _MemberFileDto(
      fileId: json['fileId'] as String,
      category: json['category'] as String,
      fileName: json['fileName'] as String,
      contentType: json['contentType'] as String,
      byteSize: (json['byteSize'] as num).toInt(),
      sha256: json['sha256'] as String,
    );

Map<String, dynamic> _$MemberFileDtoToJson(_MemberFileDto instance) =>
    <String, dynamic>{
      'fileId': instance.fileId,
      'category': instance.category,
      'fileName': instance.fileName,
      'contentType': instance.contentType,
      'byteSize': instance.byteSize,
      'sha256': instance.sha256,
    };

_MemberSnapshotDto _$MemberSnapshotDtoFromJson(Map<String, dynamic> json) =>
    _MemberSnapshotDto(
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      email: json['email'] as String?,
      mobilePhone: json['mobile_phone'] as String?,
      streetLine1: json['street_line1'] as String?,
      birthDate: json['birth_date'] as String?,
      height: json['height'] as num?,
      exitWeight: json['exit_weight'] as num?,
      associationName: json['association_name'] as String?,
      associationNumber: json['association_number'] as String?,
      licenseNumber: json['license_number'] as String?,
      licenseDateRow: json['license_date_row'] as String?,
      totalJumps: (json['total_jumps'] as num?)?.toInt(),
      emergencyContactName: json['emergency_contact_name'] as String?,
      emergencyContactPhone: json['emergency_contact_phone'] as String?,
      medicationsStatus: json['medications_status'] as String?,
      medications: json['medications'] as String?,
      medicationAllergiesStatus: json['medication_allergies_status'] as String?,
      medicationAllergies: json['medication_allergies'] as String?,
      insuranceCompany: json['insurance_company'] as String?,
      insurancePolicyNumber: json['insurance_policy_number'] as String?,
      insuranceExpirationDate: json['insurance_expiration_date'] as String?,
      otherNotes: json['other_notes'] as String?,
    );

Map<String, dynamic> _$MemberSnapshotDtoToJson(_MemberSnapshotDto instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'mobile_phone': instance.mobilePhone,
      'street_line1': instance.streetLine1,
      'birth_date': instance.birthDate,
      'height': instance.height,
      'exit_weight': instance.exitWeight,
      'association_name': instance.associationName,
      'association_number': instance.associationNumber,
      'license_number': instance.licenseNumber,
      'license_date_row': instance.licenseDateRow,
      'total_jumps': instance.totalJumps,
      'emergency_contact_name': instance.emergencyContactName,
      'emergency_contact_phone': instance.emergencyContactPhone,
      'medications_status': instance.medicationsStatus,
      'medications': instance.medications,
      'medication_allergies_status': instance.medicationAllergiesStatus,
      'medication_allergies': instance.medicationAllergies,
      'insurance_company': instance.insuranceCompany,
      'insurance_policy_number': instance.insurancePolicyNumber,
      'insurance_expiration_date': instance.insuranceExpirationDate,
      'other_notes': instance.otherNotes,
    };

_MemberApplicationDetailDto _$MemberApplicationDetailDtoFromJson(
  Map<String, dynamic> json,
) => _MemberApplicationDetailDto(
  applicationId: json['applicationId'] as String,
  memberId: json['memberId'] as String,
  revision: (json['revision'] as num).toInt(),
  snapshot: json['snapshot'] == null
      ? null
      : MemberSnapshotDto.fromJson(json['snapshot'] as Map<String, dynamic>),
  legacyReceipt: json['legacyReceipt'] as bool? ?? false,
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => MemberFileDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MemberFileDto>[],
);

Map<String, dynamic> _$MemberApplicationDetailDtoToJson(
  _MemberApplicationDetailDto instance,
) => <String, dynamic>{
  'applicationId': instance.applicationId,
  'memberId': instance.memberId,
  'revision': instance.revision,
  'snapshot': instance.snapshot,
  'legacyReceipt': instance.legacyReceipt,
  'files': instance.files,
};

_MemberReviewEventDto _$MemberReviewEventDtoFromJson(
  Map<String, dynamic> json,
) => _MemberReviewEventDto(
  eventId: json['eventId'] as String,
  module: json['module'] as String,
  decision: json['decision'] as String,
  reason: json['reason'] as String? ?? "",
  actorName: json['actorName'] as String,
  completedAt: json['completedAt'] as String,
);

Map<String, dynamic> _$MemberReviewEventDtoToJson(
  _MemberReviewEventDto instance,
) => <String, dynamic>{
  'eventId': instance.eventId,
  'module': instance.module,
  'decision': instance.decision,
  'reason': instance.reason,
  'actorName': instance.actorName,
  'completedAt': instance.completedAt,
};

_MemberOriginDto _$MemberOriginDtoFromJson(Map<String, dynamic> json) =>
    _MemberOriginDto(
      applicationId: json['applicationId'] as String,
      revision: (json['revision'] as num).toInt(),
    );

Map<String, dynamic> _$MemberOriginDtoToJson(_MemberOriginDto instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'revision': instance.revision,
    };

_MemberModuleReviewDto _$MemberModuleReviewDtoFromJson(
  Map<String, dynamic> json,
) => _MemberModuleReviewDto(status: (json['status'] as num?)?.toInt() ?? 0);

Map<String, dynamic> _$MemberModuleReviewDtoToJson(
  _MemberModuleReviewDto instance,
) => <String, dynamic>{'status': instance.status};

_MemberFacilityDto _$MemberFacilityDtoFromJson(Map<String, dynamic> json) =>
    _MemberFacilityDto(
      establishedEndDate: json['establishedEndDate'] as String?,
      legacyReviewRequired: json['legacyReviewRequired'] as bool? ?? false,
      moduleReviews:
          (json['moduleReviews'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              MemberModuleReviewDto.fromJson(e as Map<String, dynamic>),
            ),
          ) ??
          const <String, MemberModuleReviewDto>{},
    );

Map<String, dynamic> _$MemberFacilityDtoToJson(_MemberFacilityDto instance) =>
    <String, dynamic>{
      'establishedEndDate': instance.establishedEndDate,
      'legacyReviewRequired': instance.legacyReviewRequired,
      'moduleReviews': instance.moduleReviews,
    };

_MemberInsuranceDto _$MemberInsuranceDtoFromJson(Map<String, dynamic> json) =>
    _MemberInsuranceDto(
      establishedEndDate: json['establishedEndDate'] as String?,
    );

Map<String, dynamic> _$MemberInsuranceDtoToJson(_MemberInsuranceDto instance) =>
    <String, dynamic>{'establishedEndDate': instance.establishedEndDate};

_MemberSettlementDto _$MemberSettlementDtoFromJson(
  Map<String, dynamic> json,
) => _MemberSettlementDto(
  memberId: json['memberId'] as String,
  registrationType: json['registrationType'] as String,
  applicationRevision: (json['applicationRevision'] as num).toInt(),
  operationsRevision: (json['operationsRevision'] as num).toInt(),
  documentsApproved: json['documentsApproved'] as bool,
  facilityPending: json['facilityPending'] as bool,
  insurancePending: json['insurancePending'] as bool,
  coursePending: json['coursePending'] as bool,
  giftPending: json['giftPending'] as bool,
  giftCard: json['giftCard'] == null
      ? null
      : GiftSettlementDto.fromJson(json['giftCard'] as Map<String, dynamic>),
  facilityOrigin: json['facilityOrigin'] == null
      ? null
      : MemberOriginDto.fromJson(
          json['facilityOrigin'] as Map<String, dynamic>,
        ),
  insuranceOrigin: json['insuranceOrigin'] == null
      ? null
      : MemberOriginDto.fromJson(
          json['insuranceOrigin'] as Map<String, dynamic>,
        ),
  courseOrigin: json['courseOrigin'] == null
      ? null
      : MemberOriginDto.fromJson(json['courseOrigin'] as Map<String, dynamic>),
  facility: MemberFacilityDto.fromJson(
    json['facility'] as Map<String, dynamic>,
  ),
  insurance: MemberInsuranceDto.fromJson(
    json['insurance'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$MemberSettlementDtoToJson(
  _MemberSettlementDto instance,
) => <String, dynamic>{
  'memberId': instance.memberId,
  'registrationType': instance.registrationType,
  'applicationRevision': instance.applicationRevision,
  'operationsRevision': instance.operationsRevision,
  'documentsApproved': instance.documentsApproved,
  'facilityPending': instance.facilityPending,
  'insurancePending': instance.insurancePending,
  'coursePending': instance.coursePending,
  'giftPending': instance.giftPending,
  'giftCard': instance.giftCard,
  'facilityOrigin': instance.facilityOrigin,
  'insuranceOrigin': instance.insuranceOrigin,
  'courseOrigin': instance.courseOrigin,
  'facility': instance.facility,
  'insurance': instance.insurance,
};

_MemberPaymentResultDto _$MemberPaymentResultDtoFromJson(
  Map<String, dynamic> json,
) => _MemberPaymentResultDto(facilityKind: json['facilityKind'] as String?);

Map<String, dynamic> _$MemberPaymentResultDtoToJson(
  _MemberPaymentResultDto instance,
) => <String, dynamic>{'facilityKind': instance.facilityKind};

_MemberPaymentEventDto _$MemberPaymentEventDtoFromJson(
  Map<String, dynamic> json,
) => _MemberPaymentEventDto(
  eventId: json['eventId'] as String,
  paidAt: json['paidAt'] as String,
  actorName: json['actorName'] as String,
  note: json['note'] as String? ?? "",
  result: json['result'] == null
      ? null
      : MemberPaymentResultDto.fromJson(json['result'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MemberPaymentEventDtoToJson(
  _MemberPaymentEventDto instance,
) => <String, dynamic>{
  'eventId': instance.eventId,
  'paidAt': instance.paidAt,
  'actorName': instance.actorName,
  'note': instance.note,
  'result': instance.result,
};

_MemberHealthDto _$MemberHealthDtoFromJson(Map<String, dynamic> json) =>
    _MemberHealthDto(
      applicationRevision: (json['applicationRevision'] as num).toInt(),
      healthy: json['healthy'] as bool,
      revision: (json['revision'] as num).toInt(),
      confirmedAt: json['confirmedAt'] as String,
    );

Map<String, dynamic> _$MemberHealthDtoToJson(_MemberHealthDto instance) =>
    <String, dynamic>{
      'applicationRevision': instance.applicationRevision,
      'healthy': instance.healthy,
      'revision': instance.revision,
      'confirmedAt': instance.confirmedAt,
    };

_MemberEligibilityDto _$MemberEligibilityDtoFromJson(
  Map<String, dynamic> json,
) => _MemberEligibilityDto(
  memberId: json['memberId'] as String,
  loginNo: json['loginNo'] as String,
  name: json['name'] as String,
  nickname: json['nickname'] as String?,
  registrationType: json['registrationType'] as String,
  businessDate: json['businessDate'] as String,
  applicationRevision: (json['applicationRevision'] as num).toInt(),
  operationsRevision: (json['operationsRevision'] as num).toInt(),
  eligibleForPool: json['eligibleForPool'] as bool,
  issues:
      (json['issues'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  health: json['health'] == null
      ? null
      : MemberHealthDto.fromJson(json['health'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MemberEligibilityDtoToJson(
  _MemberEligibilityDto instance,
) => <String, dynamic>{
  'memberId': instance.memberId,
  'loginNo': instance.loginNo,
  'name': instance.name,
  'nickname': instance.nickname,
  'registrationType': instance.registrationType,
  'businessDate': instance.businessDate,
  'applicationRevision': instance.applicationRevision,
  'operationsRevision': instance.operationsRevision,
  'eligibleForPool': instance.eligibleForPool,
  'issues': instance.issues,
  'health': instance.health,
};

_SchoolEvaluationDto _$SchoolEvaluationDtoFromJson(Map<String, dynamic> json) =>
    _SchoolEvaluationDto(
      id: json['id'] as String,
      memberId: json['memberId'] as String,
      flightId: json['flightId'] as String,
      businessDate: json['businessDate'] as String,
      flightNumber: (json['flightNumber'] as num).toInt(),
      studentName: json['studentName'] as String,
      loginNo: json['loginNo'] as String,
      instructorName: json['instructorName'] as String,
      subject: json['subject'] as String,
      result: json['result'] as String,
      lessonMinutes: (json['lessonMinutes'] as num).toInt(),
      comments: json['comments'] as String? ?? "",
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$SchoolEvaluationDtoToJson(
  _SchoolEvaluationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'memberId': instance.memberId,
  'flightId': instance.flightId,
  'businessDate': instance.businessDate,
  'flightNumber': instance.flightNumber,
  'studentName': instance.studentName,
  'loginNo': instance.loginNo,
  'instructorName': instance.instructorName,
  'subject': instance.subject,
  'result': instance.result,
  'lessonMinutes': instance.lessonMinutes,
  'comments': instance.comments,
  'createdAt': instance.createdAt,
};

_SchoolEvaluationCandidateDto _$SchoolEvaluationCandidateDtoFromJson(
  Map<String, dynamic> json,
) => _SchoolEvaluationCandidateDto(
  flightId: json['flightId'] as String,
  businessDate: json['businessDate'] as String,
  flightNumber: (json['flightNumber'] as num).toInt(),
  subject: json['subject'] as String? ?? "",
  revision: (json['revision'] as num).toInt(),
);

Map<String, dynamic> _$SchoolEvaluationCandidateDtoToJson(
  _SchoolEvaluationCandidateDto instance,
) => <String, dynamic>{
  'flightId': instance.flightId,
  'businessDate': instance.businessDate,
  'flightNumber': instance.flightNumber,
  'subject': instance.subject,
  'revision': instance.revision,
};
