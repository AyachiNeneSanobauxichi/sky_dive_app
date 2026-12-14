import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/registration/domain/index.dart";

part "member.freezed.dart";

/// 会员类型（BB `registrationType`）。
enum MemberType {
  funjump("funjump"),
  school("school");

  const MemberType(this.code);

  final String code;

  static MemberType fromCode(String? code) =>
      code == school.code ? school : funjump;
}

String _preferred(String name, String? nickname) {
  final nick = nickname?.trim();
  return nick == null || nick.isEmpty ? name : nick;
}

/// 会员列表项（对齐 CC `MemberSummaryDTO`）。
@freezed
abstract class MemberSummary with _$MemberSummary {
  const MemberSummary._();

  const factory MemberSummary({
    required String memberId,
    required String loginNo,
    required MemberType type,
    required String name,
    String? nickname,
    DateTime? documentReviewedAt,
  }) = _MemberSummary;

  /// 卡片优先显示昵称；真实姓名供详情 / 核验。
  String get preferredName => _preferred(name, nickname);
}

/// 申请版本（新增 / 更新申请）。
@freezed
abstract class MemberApplication with _$MemberApplication {
  const MemberApplication._();

  const factory MemberApplication({
    required String applicationId,
    required int revision,
    required String kind,
    required DateTime submittedAt,
    required bool legacyReceipt,
  }) = _MemberApplication;

  bool get isRegister => kind == "REGISTER";
}

/// 申请附件。
@freezed
abstract class MemberFile with _$MemberFile {
  const factory MemberFile({
    required String fileId,
    required String category,
    required String fileName,
    required String contentType,
    required int byteSize,
    required String sha256,
  }) = _MemberFile;
}

/// 申请提交时的资料快照（只读展示）。
@freezed
abstract class MemberSnapshot with _$MemberSnapshot {
  const factory MemberSnapshot({
    String? firstName,
    String? lastName,
    String? email,
    String? mobilePhone,
    String? streetLine1,
    String? birthDate,
    double? height,
    double? exitWeight,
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
  }) = _MemberSnapshot;
}

@freezed
abstract class MemberApplicationDetail with _$MemberApplicationDetail {
  const factory MemberApplicationDetail({
    required String applicationId,
    required String memberId,
    required int revision,
    MemberSnapshot? snapshot,
    required bool legacyReceipt,
    required List<MemberFile> files,
  }) = _MemberApplicationDetail;
}

/// 审核记录。
@freezed
abstract class MemberReviewEvent with _$MemberReviewEvent {
  const MemberReviewEvent._();

  const factory MemberReviewEvent({
    required String eventId,
    required String module,
    required String decision,
    required String reason,
    required String actorName,
    required DateTime completedAt,
  }) = _MemberReviewEvent;

  bool get approved => decision == MemberDecision.approved;
}

/// 审核模块码与结论码（BB `ReviewForm`）。
abstract final class MemberModule {
  static const String basicInfo = "BASIC_INFO";
  static const String licenseHistory = "LICENSE_HISTORY";
  static const String equipment = "EQUIPMENT";
  static const String medicalInfo = "MEDICAL_INFO";

  /// 整份书类完成确认：只能「通过」。
  static const String document = "DOCUMENT";
  static const String signature = "SIGNATURE";
  static const String registrationPdf = "REGISTRATION_PDF";

  /// 学员没有执照与装备模块。
  static List<String> reviewable(MemberType type) => type == MemberType.school
      ? const <String>[basicInfo, medicalInfo, document]
      : const <String>[
          basicInfo,
          licenseHistory,
          equipment,
          medicalInfo,
          document,
        ];

  /// 模块码 → 结算预览里 `moduleReviews` 的键。
  static String? reviewKey(String module) => switch (module) {
    basicInfo => "basicInfo",
    licenseHistory => "licenseHistory",
    equipment => "equipment",
    medicalInfo => "medicalInfo",
    _ => null,
  };
}

abstract final class MemberDecision {
  static const String approved = "APPROVED";
  static const String rejected = "REJECTED";
}

/// 模块审核状态（`moduleReviews[key].status`）：0 待审、1 通过、2 驳回。
abstract final class MemberReviewStatus {
  static const int approved = 1;
  static const int rejected = 2;
}

/// 收费来源（为空 = 原收费快照缺失，不能确认已缴）。
@freezed
abstract class MemberOrigin with _$MemberOrigin {
  const factory MemberOrigin({
    required String applicationId,
    required int revision,
  }) = _MemberOrigin;
}

/// 权益与待缴结算预览（对齐 CC `MemberSettlementPreviewDTO`）。
@freezed
abstract class MemberSettlement with _$MemberSettlement {
  const factory MemberSettlement({
    required String memberId,
    required MemberType type,
    required int applicationRevision,
    required int operationsRevision,
    required bool documentsApproved,
    required bool facilityPending,
    required bool insurancePending,
    required bool coursePending,
    required bool giftPending,
    GiftSettlement? giftCard,
    MemberOrigin? facilityOrigin,
    MemberOrigin? insuranceOrigin,
    MemberOrigin? courseOrigin,
    String? facilityEndDate,
    String? insuranceEndDate,
    required bool legacyReviewRequired,
    @Default(<String, int>{}) Map<String, int> moduleReviews,
  }) = _MemberSettlement;
}

/// 缴费事实记录。
@freezed
abstract class MemberPaymentEvent with _$MemberPaymentEvent {
  const MemberPaymentEvent._();

  const factory MemberPaymentEvent({
    required String eventId,
    required DateTime paidAt,
    required String actorName,
    required String note,
    String? facilityKind,
  }) = _MemberPaymentEvent;

  /// 首次课程缴费触发的设施赠送。
  bool get giftActivated => facilityKind == "gift";
}

/// 本次缴费勾选。
@freezed
abstract class MemberPaymentDraft with _$MemberPaymentDraft {
  const MemberPaymentDraft._();

  const factory MemberPaymentDraft({
    @Default(false) bool facility,
    @Default(false) bool insurance,
    @Default(false) bool course,
    @Default("") String note,
  }) = _MemberPaymentDraft;

  bool get any => facility || insurance || course;
}

/// 当天健康确认。
@freezed
abstract class MemberHealth with _$MemberHealth {
  const factory MemberHealth({
    required int applicationRevision,
    required bool healthy,
    required int revision,
    required DateTime confirmedAt,
  }) = _MemberHealth;
}

/// 会员资格（对齐 CC `MemberEligibilityDTO`）。业务日来自服务器。
@freezed
abstract class MemberEligibility with _$MemberEligibility {
  const MemberEligibility._();

  const factory MemberEligibility({
    required String memberId,
    required String loginNo,
    required String name,
    String? nickname,
    required MemberType type,
    required String businessDate,
    required int applicationRevision,
    required int operationsRevision,
    required bool eligibleForPool,
    required List<String> issues,
    MemberHealth? health,
  }) = _MemberEligibility;

  String get preferredName => _preferred(name, nickname);

  /// 健康确认属于旧申请版本：需要重新确认。
  bool get healthStale =>
      health != null && health!.applicationRevision != applicationRevision;
}

/// 学习评价。
@freezed
abstract class SchoolEvaluation with _$SchoolEvaluation {
  const factory SchoolEvaluation({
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
    required String comments,
    required DateTime createdAt,
  }) = _SchoolEvaluation;
}

/// 可评价的已完成航班（科目由航班带出）。
@freezed
abstract class SchoolEvaluationCandidate with _$SchoolEvaluationCandidate {
  const factory SchoolEvaluationCandidate({
    required String flightId,
    required String businessDate,
    required int flightNumber,
    required String subject,
    required int revision,
  }) = _SchoolEvaluationCandidate;
}

@freezed
abstract class SchoolEvaluationDraft with _$SchoolEvaluationDraft {
  const SchoolEvaluationDraft._();

  const factory SchoolEvaluationDraft({
    String? flightId,
    @Default("") String subject,
    @Default("") String result,
    int? minutes,
    @Default("") String comments,
  }) = _SchoolEvaluationDraft;

  bool get valid =>
      flightId != null &&
      subject.trim().isNotEmpty &&
      subject.length <= MemberRules.maxSubjectLength &&
      result.trim().isNotEmpty &&
      result.length <= MemberRules.maxSubjectLength &&
      minutes != null &&
      minutes! >= 0 &&
      minutes! <= MemberRules.maxLessonMinutes &&
      comments.length <= MemberRules.maxCommentsLength;
}

/// 输入上限（与 BB 校验一致）。
abstract final class MemberRules {
  static const int maxQueryLength = 100;
  static const int maxReasonLength = 1000;
  static const int maxSubjectLength = 160;
  static const int maxCommentsLength = 6000;
  static const int maxLessonMinutes = 1440;
}

/// 资格不满足的原因码（BB `issues`）。
abstract final class MemberIssue {
  static const String suspended = "MEMBER_SUSPENDED";
  static const String noFly = "NO_FLY";
  static const String documentsNotApproved = "DOCUMENTS_NOT_APPROVED";
  static const String legacyReview = "LEGACY_RIGHTS_REVIEW_REQUIRED";
  static const String facilityNotActive = "FACILITY_NOT_ACTIVE";
  static const String facilityExpired = "FACILITY_EXPIRED";
  static const String licenseInvalid = "LICENSE_NOT_VALID";
  static const String insuranceInvalid = "INSURANCE_NOT_VALID";
  static const String annualUpdate = "ANNUAL_UPDATE_REQUIRED";
  static const String healthMissing = "TODAY_HEALTH_NOT_CONFIRMED";
  static const String equipmentPending = "EQUIPMENT_OPERATIONS_PENDING";
  static const String coursePending = "SCHOOL_COURSE_OPERATIONS_PENDING";
}

/// 分页累积列表（「加载更多」）。
@freezed
abstract class Paged<T> with _$Paged<T> {
  const Paged._();

  const factory Paged({
    required List<T> items,
    required int page,
    required int total,
  }) = _Paged<T>;

  bool get hasMore => items.length < total;
}
