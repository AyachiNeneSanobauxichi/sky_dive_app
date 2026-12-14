import "package:intl/intl.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

String metricLabel(StatisticMetric metric, AppLocalizations l10n) =>
    switch (metric) {
      StatisticMetric.attendanceDays => l10n.statsAttendanceDays,
      StatisticMetric.workJumps => l10n.statsWorkJumps,
      StatisticMetric.benefitJumps => l10n.statsBenefitJumps,
      StatisticMetric.packingCount => l10n.statsPackingCount,
      StatisticMetric.drivingCount => l10n.statsDrivingCount,
      StatisticMetric.flightDays => l10n.statsFlightDays,
      StatisticMetric.rigPackageA => l10n.statsRigPackageA,
      StatisticMetric.rigPackageB => l10n.statsRigPackageB,
      StatisticMetric.rigPackageC => l10n.statsRigPackageC,
    };

/// 内置收支列用本地文案；自定义收支项用服务端名称。
String financeTitle(FinanceMetric metric, AppLocalizations l10n) =>
    switch (metric.key) {
      "booked" => l10n.financeBooked,
      "completed" => l10n.financeCompleted,
      "tandemIncome" => l10n.financeTandemIncome,
      "cameraCount" => l10n.financeCameraCount,
      "cameraIncome" => l10n.financeCameraIncome,
      FinanceCodes.tandem => l10n.financeTandemExpense,
      FinanceCodes.camera => l10n.financeCameraExpense,
      FinanceCodes.packing => l10n.financePackingExpense,
      "packingCount" => l10n.statsPackingCount,
      "giftSaleIncome" => l10n.financeGiftSaleIncome,
      "giftFaceExpense" => l10n.financeGiftFaceExpense,
      _ => metric.title,
    };

String rateLabel(String code, AppLocalizations l10n) => switch (code) {
  FinanceCodes.tandem => l10n.financeTandemExpense,
  FinanceCodes.camera => l10n.financeCameraExpense,
  _ => l10n.financePackingExpense,
};

String recordKindLabel(String kind, AppLocalizations l10n) => switch (kind) {
  "BOOKING" => l10n.statsKindBooking,
  "FLIGHT" => l10n.statsKindFlight,
  "MEMBER" => l10n.statsKindMember,
  "GIFT_CARD" => l10n.statsKindGiftCard,
  _ => l10n.statsKindSlot,
};

/// 金额 / 数量：千分位，最多两位小数（与服务器的十进制一致，不四舍五入成整数）。
String formatAmount(double value, String locale) =>
    NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: value == value.roundToDouble() ? 0 : _decimals,
    ).format(value);

const int _decimals = 2;
