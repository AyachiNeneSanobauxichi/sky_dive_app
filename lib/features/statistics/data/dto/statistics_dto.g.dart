// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatisticsSummaryDto _$StatisticsSummaryDtoFromJson(
  Map<String, dynamic> json,
) => _StatisticsSummaryDto(
  plannedCustomers: (json['plannedCustomers'] as num).toInt(),
  completedCustomers: (json['completedCustomers'] as num).toInt(),
  totalFlights: (json['totalFlights'] as num).toInt(),
  workJumps: (json['workJumps'] as num).toInt(),
  benefitJumps: (json['benefitJumps'] as num).toInt(),
  completionPercent: json['completionPercent'] as num,
);

Map<String, dynamic> _$StatisticsSummaryDtoToJson(
  _StatisticsSummaryDto instance,
) => <String, dynamic>{
  'plannedCustomers': instance.plannedCustomers,
  'completedCustomers': instance.completedCustomers,
  'totalFlights': instance.totalFlights,
  'workJumps': instance.workJumps,
  'benefitJumps': instance.benefitJumps,
  'completionPercent': instance.completionPercent,
};

_StaffStatLineDto _$StaffStatLineDtoFromJson(Map<String, dynamic> json) =>
    _StaffStatLineDto(
      accountId: json['accountId'] as String,
      name: json['name'] as String,
      identity: json['identity'] as String?,
      attendanceDays: (json['attendanceDays'] as num).toInt(),
      workJumps: (json['workJumps'] as num).toInt(),
      benefitJumps: (json['benefitJumps'] as num).toInt(),
      drivingCount: (json['drivingCount'] as num).toInt(),
      flightDays: (json['flightDays'] as num).toInt(),
      overridden: json['overridden'] as bool?,
      adjustmentRevision: (json['adjustmentRevision'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StaffStatLineDtoToJson(_StaffStatLineDto instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'name': instance.name,
      'identity': instance.identity,
      'attendanceDays': instance.attendanceDays,
      'workJumps': instance.workJumps,
      'benefitJumps': instance.benefitJumps,
      'drivingCount': instance.drivingCount,
      'flightDays': instance.flightDays,
      'overridden': instance.overridden,
      'adjustmentRevision': instance.adjustmentRevision,
    };

_StatisticsReportDto _$StatisticsReportDtoFromJson(Map<String, dynamic> json) =>
    _StatisticsReportDto(
      summary: StatisticsSummaryDto.fromJson(
        json['summary'] as Map<String, dynamic>,
      ),
      staff:
          (json['staff'] as List<dynamic>?)
              ?.map((e) => StaffStatLineDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StaffStatLineDto>[],
    );

Map<String, dynamic> _$StatisticsReportDtoToJson(
  _StatisticsReportDto instance,
) => <String, dynamic>{'summary': instance.summary, 'staff': instance.staff};

_FinanceCellDto _$FinanceCellDtoFromJson(Map<String, dynamic> json) =>
    _FinanceCellDto(
      day: json['day'] as String,
      amount: json['amount'] as num,
      fileId: json['fileId'] as String?,
      fileName: json['fileName'] as String?,
      submittedBy: json['submittedBy'] as String?,
      revision: (json['revision'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$FinanceCellDtoToJson(_FinanceCellDto instance) =>
    <String, dynamic>{
      'day': instance.day,
      'amount': instance.amount,
      'fileId': instance.fileId,
      'fileName': instance.fileName,
      'submittedBy': instance.submittedBy,
      'revision': instance.revision,
    };

_FinanceMetricDto _$FinanceMetricDtoFromJson(Map<String, dynamic> json) =>
    _FinanceMetricDto(
      key: json['key'] as String,
      itemId: json['itemId'] as String?,
      title: json['title'] as String,
      direction: json['direction'] as String,
      cells:
          (json['cells'] as List<dynamic>?)
              ?.map((e) => FinanceCellDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FinanceCellDto>[],
    );

Map<String, dynamic> _$FinanceMetricDtoToJson(_FinanceMetricDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'itemId': instance.itemId,
      'title': instance.title,
      'direction': instance.direction,
      'cells': instance.cells,
    };

_FinanceRateDto _$FinanceRateDtoFromJson(Map<String, dynamic> json) =>
    _FinanceRateDto(
      code: json['code'] as String,
      amount: json['amount'] as num,
      revision: (json['revision'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$FinanceRateDtoToJson(_FinanceRateDto instance) =>
    <String, dynamic>{
      'code': instance.code,
      'amount': instance.amount,
      'revision': instance.revision,
    };

_FinanceReportDto _$FinanceReportDtoFromJson(Map<String, dynamic> json) =>
    _FinanceReportDto(
      days:
          (json['days'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      metrics:
          (json['metrics'] as List<dynamic>?)
              ?.map((e) => FinanceMetricDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FinanceMetricDto>[],
      total:
          (json['total'] as List<dynamic>?)
              ?.map((e) => FinanceCellDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FinanceCellDto>[],
      totalAmount: json['totalAmount'] as num,
      rates:
          (json['rates'] as List<dynamic>?)
              ?.map((e) => FinanceRateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FinanceRateDto>[],
      missingPriceSnapshots:
          (json['missingPriceSnapshots'] as num?)?.toInt() ?? 0,
      original: json['original'] as bool? ?? false,
    );

Map<String, dynamic> _$FinanceReportDtoToJson(_FinanceReportDto instance) =>
    <String, dynamic>{
      'days': instance.days,
      'metrics': instance.metrics,
      'total': instance.total,
      'totalAmount': instance.totalAmount,
      'rates': instance.rates,
      'missingPriceSnapshots': instance.missingPriceSnapshots,
      'original': instance.original,
    };

_FinanceComparisonDto _$FinanceComparisonDtoFromJson(
  Map<String, dynamic> json,
) => _FinanceComparisonDto(
  original: FinanceReportDto.fromJson(json['original'] as Map<String, dynamic>),
  corrected: FinanceReportDto.fromJson(
    json['corrected'] as Map<String, dynamic>,
  ),
  absoluteDifference: json['absoluteDifference'] as num,
);

Map<String, dynamic> _$FinanceComparisonDtoToJson(
  _FinanceComparisonDto instance,
) => <String, dynamic>{
  'original': instance.original,
  'corrected': instance.corrected,
  'absoluteDifference': instance.absoluteDifference,
};

_StatsSourceRecordDto _$StatsSourceRecordDtoFromJson(
  Map<String, dynamic> json,
) => _StatsSourceRecordDto(
  kind: json['kind'] as String,
  id: json['id'] as String,
  day: json['day'] as String,
  label: json['label'] as String,
  identity: json['identity'] as String?,
);

Map<String, dynamic> _$StatsSourceRecordDtoToJson(
  _StatsSourceRecordDto instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'id': instance.id,
  'day': instance.day,
  'label': instance.label,
  'identity': instance.identity,
};

_StatsSyncPreviewDto _$StatsSyncPreviewDtoFromJson(
  Map<String, dynamic> json,
) => _StatsSyncPreviewDto(
  from: json['from'] as String,
  to: json['to'] as String,
  records:
      (json['records'] as List<dynamic>?)
          ?.map((e) => StatsSourceRecordDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StatsSourceRecordDto>[],
  token: json['token'] as String,
  retainedCancelledSlots:
      (json['retainedCancelledSlots'] as num?)?.toInt() ?? 0,
  ordinary: StatisticsSummaryDto.fromJson(
    json['ordinary'] as Map<String, dynamic>,
  ),
  original: StatisticsSummaryDto.fromJson(
    json['original'] as Map<String, dynamic>,
  ),
  auditFrom: json['auditFrom'] as String?,
  auditTo: json['auditTo'] as String?,
  administratorRecordCount: (json['administratorRecordCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$StatsSyncPreviewDtoToJson(
  _StatsSyncPreviewDto instance,
) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'records': instance.records,
  'token': instance.token,
  'retainedCancelledSlots': instance.retainedCancelledSlots,
  'ordinary': instance.ordinary,
  'original': instance.original,
  'auditFrom': instance.auditFrom,
  'auditTo': instance.auditTo,
  'administratorRecordCount': instance.administratorRecordCount,
};
