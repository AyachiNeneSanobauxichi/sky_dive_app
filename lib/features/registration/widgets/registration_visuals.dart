import "package:intl/intl.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

String participationStateLabel(String state, AppLocalizations l10n) =>
    switch (state) {
      ParticipationState.ready => l10n.participationReady,
      ParticipationState.assigned => l10n.participationAssigned,
      ParticipationState.completed => l10n.statusCompleted,
      ParticipationState.withdrawn => l10n.participationWithdrawn,
      _ => l10n.participationArrived,
    };

/// 登记确认页的套餐名：按摄影人数区分（对齐 CC `VisitorRegistrationIdentityCard`）。
String packageLabel(int cameras, AppLocalizations l10n) => switch (cameras) {
  0 => l10n.packageHand,
  1 => l10n.packagePhotographer,
  _ => l10n.packageMulti,
};

String checkinDocumentTitle(CheckinDocument d, AppLocalizations l10n) =>
    switch (d) {
      CheckinDocument.privacy => l10n.privacyPolicy,
      CheckinDocument.terms => l10n.termsOfUse,
      CheckinDocument.pledge => l10n.pledge,
    };

/// 生日 + 按东京日期计算的实足年龄；生日缺失或格式不对时原样返回。
String? birthdayWithAge(
  String? birthDate,
  AppLocalizations l10n, {
  DateTime? on,
}) {
  final born = birthDate == null ? null : BusinessTime.dateOf(birthDate);
  if (born == null) return birthDate;
  final today = BusinessTime.wall(on ?? DateTime.now());
  var age = today.year - born.year;
  if (today.month < born.month ||
      (today.month == born.month && today.day < born.day)) {
    age--;
  }
  return l10n.birthdayWithAge(birthDate!, age);
}

/// 日元金额（整数，千分位）。
String yen(num? amount, String locale) => amount == null
    ? "—"
    : NumberFormat.currency(
        locale: locale,
        symbol: "¥",
        decimalDigits: 0,
      ).format(amount);
