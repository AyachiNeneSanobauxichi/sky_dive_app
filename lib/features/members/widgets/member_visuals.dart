import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

String memberTypeLabel(MemberType type, AppLocalizations l10n) =>
    type == MemberType.school ? l10n.memberStudent : l10n.memberIndependent;

/// 审核模块 / 附件分类的显示名（对齐 CC `memberModuleTitle`）。
String memberModuleLabel(String code, AppLocalizations l10n) => switch (code) {
  MemberModule.basicInfo => l10n.memberBasicInfo,
  MemberModule.licenseHistory => l10n.memberLicense,
  MemberModule.equipment => l10n.memberEquipment,
  MemberModule.medicalInfo => l10n.memberMedical,
  MemberModule.signature => l10n.memberSignature,
  MemberModule.registrationPdf => l10n.memberPdf,
  _ => l10n.memberDocuments,
};

String memberDecisionLabel(String decision, AppLocalizations l10n) =>
    decision == MemberDecision.approved
    ? l10n.memberApproved
    : l10n.memberRejected;

/// 模块当前审核状态（0 待审、1 通过、2 驳回）。
String memberReviewStatusLabel(int status, AppLocalizations l10n) =>
    switch (status) {
      MemberReviewStatus.approved => l10n.memberApproved,
      MemberReviewStatus.rejected => l10n.memberRejected,
      _ => l10n.memberPendingReview,
    };

/// 资格不满足原因（对齐 CC `memberEligibilityIssue`）。
String memberIssueLabel(String code, AppLocalizations l10n) => switch (code) {
  MemberIssue.suspended => l10n.memberLegacySuspended,
  MemberIssue.noFly => l10n.memberNoFlyBlocked,
  MemberIssue.documentsNotApproved => l10n.memberReviewBeforePay,
  MemberIssue.legacyReview => l10n.memberLegacyHint,
  MemberIssue.facilityNotActive ||
  MemberIssue.facilityExpired => l10n.memberFacilityInvalid,
  MemberIssue.licenseInvalid => l10n.memberLicenseInvalid,
  MemberIssue.insuranceInvalid => l10n.memberInsuranceInvalid,
  MemberIssue.annualUpdate => l10n.memberAnnualUpdate,
  MemberIssue.healthMissing => l10n.memberHealthMissing,
  MemberIssue.equipmentPending => l10n.memberEquipmentPending,
  MemberIssue.coursePending => l10n.memberCoursePending,
  _ => l10n.memberEligibilityBlocked,
};
