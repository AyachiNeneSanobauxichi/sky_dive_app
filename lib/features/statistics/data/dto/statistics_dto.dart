import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/statistics/domain/index.dart";

part "statistics_dto.freezed.dart";
part "statistics_dto.g.dart";

@freezed
abstract class StatisticsSummaryDto with _$StatisticsSummaryDto {
  const StatisticsSummaryDto._();

  const factory StatisticsSummaryDto({
    required int plannedCustomers,
    required int completedCustomers,
    required int totalFlights,
    required int workJumps,
    required int benefitJumps,
    required num completionPercent,
  }) = _StatisticsSummaryDto;

  factory StatisticsSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$StatisticsSummaryDtoFromJson(json);

  StatisticsSummary toEntity() => StatisticsSummary(
    plannedCustomers: plannedCustomers,
    completedCustomers: completedCustomers,
    totalFlights: totalFlights,
    workJumps: workJumps,
    benefitJumps: benefitJumps,
    completionPercent: completionPercent.toDouble(),
  );
}

@freezed
abstract class StaffStatLineDto with _$StaffStatLineDto {
  const StaffStatLineDto._();

  const factory StaffStatLineDto({
    required String accountId,
    required String name,
    String? identity,
    required int attendanceDays,
    required int workJumps,
    required int benefitJumps,
    required int drivingCount,
    required int flightDays,
    bool? overridden,
    int? adjustmentRevision,
  }) = _StaffStatLineDto;

  factory StaffStatLineDto.fromJson(Map<String, dynamic> json) =>
      _$StaffStatLineDtoFromJson(json);

  StaffStatLine toEntity() => StaffStatLine(
    accountId: accountId,
    name: name,
    identity: identity,
    attendanceDays: attendanceDays,
    workJumps: workJumps,
    benefitJumps: benefitJumps,
    drivingCount: drivingCount,
    flightDays: flightDays,
    overridden: overridden ?? false,
    adjustmentRevision: adjustmentRevision ?? 0,
  );
}

@freezed
abstract class StatisticsReportDto with _$StatisticsReportDto {
  const StatisticsReportDto._();

  const factory StatisticsReportDto({
    required StatisticsSummaryDto summary,
    @Default(<StaffStatLineDto>[]) List<StaffStatLineDto> staff,
  }) = _StatisticsReportDto;

  factory StatisticsReportDto.fromJson(Map<String, dynamic> json) =>
      _$StatisticsReportDtoFromJson(json);

  StatisticsReport toEntity() => StatisticsReport(
    summary: summary.toEntity(),
    staff: staff.map((s) => s.toEntity()).toList(growable: false),
  );
}

@freezed
abstract class FinanceCellDto with _$FinanceCellDto {
  const FinanceCellDto._();

  const factory FinanceCellDto({
    required String day,
    required num amount,
    String? fileId,
    String? fileName,
    String? submittedBy,
    @Default(0) int revision,
  }) = _FinanceCellDto;

  factory FinanceCellDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceCellDtoFromJson(json);

  FinanceCell toEntity() => FinanceCell(
    day: day,
    amount: amount.toDouble(),
    fileId: fileId,
    fileName: fileName,
    submittedBy: submittedBy,
    revision: revision,
  );
}

@freezed
abstract class FinanceMetricDto with _$FinanceMetricDto {
  const FinanceMetricDto._();

  const factory FinanceMetricDto({
    required String key,
    String? itemId,
    required String title,
    required String direction,
    @Default(<FinanceCellDto>[]) List<FinanceCellDto> cells,
  }) = _FinanceMetricDto;

  factory FinanceMetricDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceMetricDtoFromJson(json);

  FinanceMetric toEntity() => FinanceMetric(
    key: key,
    itemId: itemId,
    title: title,
    direction: direction,
    cells: cells.map((c) => c.toEntity()).toList(growable: false),
  );
}

@freezed
abstract class FinanceRateDto with _$FinanceRateDto {
  const factory FinanceRateDto({
    required String code,
    required num amount,
    @Default(0) int revision,
  }) = _FinanceRateDto;

  factory FinanceRateDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceRateDtoFromJson(json);
}

@freezed
abstract class FinanceReportDto with _$FinanceReportDto {
  const FinanceReportDto._();

  const factory FinanceReportDto({
    @Default(<String>[]) List<String> days,
    @Default(<FinanceMetricDto>[]) List<FinanceMetricDto> metrics,
    @Default(<FinanceCellDto>[]) List<FinanceCellDto> total,
    required num totalAmount,
    @Default(<FinanceRateDto>[]) List<FinanceRateDto> rates,
    @Default(0) int missingPriceSnapshots,
    @Default(false) bool original,
  }) = _FinanceReportDto;

  factory FinanceReportDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceReportDtoFromJson(json);

  FinanceReport toEntity() => FinanceReport(
    days: days,
    metrics: metrics.map((m) => m.toEntity()).toList(growable: false),
    total: total.map((c) => c.toEntity()).toList(growable: false),
    totalAmount: totalAmount.toDouble(),
    rates: <FinanceRate>[
      for (final r in rates)
        FinanceRate(
          code: r.code,
          amount: r.amount.toDouble(),
          revision: r.revision,
        ),
    ],
    missingPriceSnapshots: missingPriceSnapshots,
    original: original,
  );
}

@freezed
abstract class FinanceComparisonDto with _$FinanceComparisonDto {
  const FinanceComparisonDto._();

  const factory FinanceComparisonDto({
    required FinanceReportDto original,
    required FinanceReportDto corrected,
    required num absoluteDifference,
  }) = _FinanceComparisonDto;

  factory FinanceComparisonDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceComparisonDtoFromJson(json);

  FinanceComparison toEntity() => FinanceComparison(
    original: original.toEntity(),
    corrected: corrected.toEntity(),
    absoluteDifference: absoluteDifference.toDouble(),
  );
}

@freezed
abstract class StatsSourceRecordDto with _$StatsSourceRecordDto {
  const factory StatsSourceRecordDto({
    required String kind,
    required String id,
    required String day,
    required String label,
    String? identity,
  }) = _StatsSourceRecordDto;

  factory StatsSourceRecordDto.fromJson(Map<String, dynamic> json) =>
      _$StatsSourceRecordDtoFromJson(json);
}

@freezed
abstract class StatsSyncPreviewDto with _$StatsSyncPreviewDto {
  const StatsSyncPreviewDto._();

  const factory StatsSyncPreviewDto({
    required String from,
    required String to,
    @Default(<StatsSourceRecordDto>[]) List<StatsSourceRecordDto> records,
    required String token,
    @Default(0) int retainedCancelledSlots,
    required StatisticsSummaryDto ordinary,
    required StatisticsSummaryDto original,
    String? auditFrom,
    String? auditTo,
    int? administratorRecordCount,
  }) = _StatsSyncPreviewDto;

  factory StatsSyncPreviewDto.fromJson(Map<String, dynamic> json) =>
      _$StatsSyncPreviewDtoFromJson(json);

  StatsSyncPreview toEntity() => StatsSyncPreview(
    from: from,
    to: to,
    records: <StatsSourceRecord>[
      for (final r in records)
        StatsSourceRecord(
          kind: r.kind,
          id: r.id,
          day: r.day,
          label: r.label,
          identity: r.identity,
        ),
    ],
    token: token,
    retainedCancelledSlots: retainedCancelledSlots,
    ordinary: ordinary.toEntity(),
    original: original.toEntity(),
    auditFrom: auditFrom,
    auditTo: auditTo,
    administratorRecordCount: administratorRecordCount,
  );
}
