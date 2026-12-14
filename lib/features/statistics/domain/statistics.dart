import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "statistics.freezed.dart";

/// 员工统计指标（对齐 CC `StatisticMetric`）。
enum StatisticMetric {
  attendanceDays,
  workJumps,
  benefitJumps,
  packingCount,
  drivingCount,
  flightDays,
  rigPackageA,
  rigPackageB,
  rigPackageC;

  /// 人工调整只覆盖这几项（BB `display-values`）。
  static const Set<StatisticMetric> editable = <StatisticMetric>{
    attendanceDays,
    workJumps,
    benefitJumps,
    drivingCount,
    flightDays,
  };

  /// 身份对应的指标；没有身份的行是纯出勤。
  static List<StatisticMetric> supported(String? identity) =>
      switch (identity) {
        null || StaffIdentity.employee => const <StatisticMetric>[
          attendanceDays,
          workJumps,
        ],
        StaffIdentity.benefit => const <StatisticMetric>[
          attendanceDays,
          benefitJumps,
        ],
        StaffIdentity.packer => const <StatisticMetric>[
          attendanceDays,
          packingCount,
        ],
        StaffIdentity.driver => const <StatisticMetric>[
          attendanceDays,
          drivingCount,
        ],
        StaffIdentity.pilot => const <StatisticMetric>[
          attendanceDays,
          flightDays,
        ],
        StaffIdentity.rigger => const <StatisticMetric>[
          attendanceDays,
          rigPackageA,
          rigPackageB,
          rigPackageC,
        ],
        StaffIdentity.office ||
        StaffIdentity.frontDesk => const <StatisticMetric>[attendanceDays],
        _ => const <StatisticMetric>[attendanceDays, workJumps],
      };
}

@freezed
abstract class StatisticsSummary with _$StatisticsSummary {
  const factory StatisticsSummary({
    required int plannedCustomers,
    required int completedCustomers,
    required int totalFlights,
    required int workJumps,
    required int benefitJumps,
    required double completionPercent,
  }) = _StatisticsSummary;
}

/// 员工某个身份（或出勤）的一行统计。
@freezed
abstract class StaffStatLine with _$StaffStatLine {
  const StaffStatLine._();

  const factory StaffStatLine({
    required String accountId,
    required String name,
    String? identity,
    required int attendanceDays,
    required int workJumps,
    required int benefitJumps,
    required int drivingCount,
    required int flightDays,
    required bool overridden,
    required int adjustmentRevision,
  }) = _StaffStatLine;

  /// 可显示的指标：身份支持且后端有数据的（套餐 a/b/c 暂无数据，不显示空值）。
  List<StatisticMetric> get metrics => StatisticMetric.supported(
    identity,
  ).where(StatisticMetric.editable.contains).toList(growable: false);

  int value(StatisticMetric metric) => switch (metric) {
    StatisticMetric.attendanceDays => attendanceDays,
    StatisticMetric.workJumps => workJumps,
    StatisticMetric.benefitJumps => benefitJumps,
    StatisticMetric.drivingCount => drivingCount,
    StatisticMetric.flightDays => flightDays,
    _ => 0,
  };
}

@freezed
abstract class StatisticsReport with _$StatisticsReport {
  const factory StatisticsReport({
    required StatisticsSummary summary,
    required List<StaffStatLine> staff,
  }) = _StatisticsReport;
}

/// 收支矩阵的一格（某日某项）。
@freezed
abstract class FinanceCell with _$FinanceCell {
  const factory FinanceCell({
    required String day,
    required double amount,
    String? fileId,
    String? fileName,
    String? submittedBy,
    required int revision,
  }) = _FinanceCell;
}

/// 收支矩阵的一列：内置指标（`key` 为固定码）或自定义收支项（有 [itemId]，可录入并附证据）。
@freezed
abstract class FinanceMetric with _$FinanceMetric {
  const FinanceMetric._();

  const factory FinanceMetric({
    required String key,
    String? itemId,
    required String title,
    required String direction,
    required List<FinanceCell> cells,
  }) = _FinanceMetric;

  bool get custom => itemId != null;
}

@freezed
abstract class FinanceRate with _$FinanceRate {
  const factory FinanceRate({
    required String code,
    required double amount,
    required int revision,
  }) = _FinanceRate;
}

@freezed
abstract class FinanceReport with _$FinanceReport {
  const factory FinanceReport({
    required List<String> days,
    required List<FinanceMetric> metrics,
    required List<FinanceCell> total,
    required double totalAmount,
    required List<FinanceRate> rates,
    required int missingPriceSnapshots,
    required bool original,
  }) = _FinanceReport;
}

@freezed
abstract class FinanceComparison with _$FinanceComparison {
  const factory FinanceComparison({
    required FinanceReport original,
    required FinanceReport corrected,
    required double absoluteDifference,
  }) = _FinanceComparison;
}

/// 收支方向与支出单价码。
abstract final class FinanceCodes {
  static const String income = "INCOME";
  static const String expense = "EXPENSE";
  static const String tandem = "TANDEM";
  static const String camera = "CAMERA";
  static const String packing = "PACKING";
}

/// 统一预览里的一条差异记录。
@freezed
abstract class StatsSourceRecord with _$StatsSourceRecord {
  const factory StatsSourceRecord({
    required String kind,
    required String id,
    required String day,
    required String label,
    String? identity,
  }) = _StatsSourceRecord;
}

/// 统一（清理 flag5 + 管理员审计）预览。确认时回传 [token]，服务端据此拒绝过期预览。
@freezed
abstract class StatsSyncPreview with _$StatsSyncPreview {
  const factory StatsSyncPreview({
    required String from,
    required String to,
    required List<StatsSourceRecord> records,
    required String token,
    required int retainedCancelledSlots,
    required StatisticsSummary ordinary,
    required StatisticsSummary original,
    String? auditFrom,
    String? auditTo,
    int? administratorRecordCount,
  }) = _StatsSyncPreview;
}

/// 导出文件（CSV 文本）。
@freezed
abstract class StatisticsExport with _$StatisticsExport {
  const factory StatisticsExport({
    required String filename,
    required String content,
  }) = _StatisticsExport;
}

/// 查询期间（东京营业日，含首尾）。
@freezed
abstract class StatisticsRange with _$StatisticsRange {
  const StatisticsRange._();

  const factory StatisticsRange({required String from, required String to}) =
      _StatisticsRange;

  /// 不限期间的默认值：本周（周一至周日，ISO 周）。
  factory StatisticsRange.currentWeek() {
    final today = BusinessTime.dateOf(BusinessTime.todayKey())!;
    final monday = today.subtract(Duration(days: today.weekday - 1));
    return StatisticsRange(
      from: BusinessTime.keyOf(monday),
      to: BusinessTime.keyOf(monday.add(const Duration(days: _weekDays - 1))),
    );
  }

  /// 受限账号：含今天的最近 [days] 天。
  factory StatisticsRange.recent(int days) {
    final today = BusinessTime.dateOf(BusinessTime.todayKey())!;
    return StatisticsRange(
      from: BusinessTime.keyOf(today.subtract(Duration(days: days - 1))),
      to: BusinessTime.keyOf(today),
    );
  }
}

const int _weekDays = 7;
