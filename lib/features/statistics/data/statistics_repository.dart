import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/statistics/data/dto/index.dart";
import "package:sky_dive/features/statistics/data/statistics_remote_data_source.dart";
import "package:sky_dive/features/statistics/domain/index.dart";

/// 证据附件（本次新选，保存时上传）。
class FinanceAttachment {
  const FinanceAttachment({
    required this.name,
    required this.type,
    required this.bytes,
  });

  final String name;
  final String type;
  final Uint8List bytes;
}

/// 统计仓库：DTO → 实体，网络异常 → [Failure]。
class StatisticsRepository {
  const StatisticsRepository(this._source);

  final StatisticsRemoteDataSource _source;

  Future<void> setMode({required bool corrected}) =>
      _guard(() => _source.setMode(corrected: corrected));

  Future<StatisticsReport> report(StatisticsRange range) => _guard(
    () async => StatisticsReportDto.fromJson(
      await _source.report(range.from, range.to),
    ).toEntity(),
  );

  Future<FinanceReport> finance(StatisticsRange range) => _guard(
    () async => FinanceReportDto.fromJson(
      await _source.finance(range.from, range.to),
    ).toEntity(),
  );

  Future<FinanceComparison> comparison(StatisticsRange range) => _guard(
    () async => FinanceComparisonDto.fromJson(
      await _source.comparison(range.from, range.to),
    ).toEntity(),
  );

  Future<StatisticsExport> export(StatisticsRange range) => _guard(() async {
    final json = await _source.export(range.from, range.to);
    return StatisticsExport(
      filename: json["filename"] as String,
      content: json["content"] as String,
    );
  });

  /// 人工调整某员工某身份在本期间的显示值。
  Future<void> saveDisplayValues(
    StaffStatLine line,
    StatisticsRange range, {
    required String requestId,
    required Map<StatisticMetric, int> values,
  }) => _guard(
    () => _source.displayValues(<String, dynamic>{
      "requestId": requestId,
      "accountId": line.accountId,
      "identity": line.identity ?? "",
      "from": range.from,
      "to": range.to,
      for (final m in StatisticMetric.editable)
        m.name: values[m] ?? line.value(m),
      "revision": line.adjustmentRevision,
    }),
  );

  Future<void> addItem(
    String id, {
    required String name,
    required String direction,
  }) => _guard(
    () => _source.addItem(id, <String, dynamic>{
      "name": name,
      "direction": direction,
    }),
  );

  /// 录入某日金额；有新证据先上传（[uploadId] 重试复用），再提交。
  Future<void> saveEntry(
    FinanceMetric metric,
    FinanceCell cell, {
    required double amount,
    FinanceAttachment? attachment,
    required String uploadId,
  }) => _guard(() async {
    String? fileId = cell.fileId;
    if (attachment != null) {
      final info = await _source.uploadFile(
        uploadId,
        attachment.bytes,
        name: attachment.name,
        type: attachment.type,
      );
      fileId = info["id"] as String? ?? uploadId;
    }
    await _source.entry(metric.itemId!, cell.day, <String, dynamic>{
      "amount": amount,
      "fileId": fileId,
      "revision": cell.revision,
    });
  });

  Future<void> saveRate(FinanceRate rate, double amount) => _guard(
    () => _source.rate(rate.code, <String, dynamic>{
      "amount": amount,
      "revision": rate.revision,
    }),
  );

  Future<StatsSyncPreview> unifyPreview(StatisticsRange range) => _guard(
    () async => StatsSyncPreviewDto.fromJson(
      await _source.unifyPreview(range.from, range.to),
    ).toEntity(),
  );

  Future<void> unify(StatsSyncPreview preview, {required String requestId}) =>
      _guard(
        () => _source.unify(<String, dynamic>{
          "requestId": requestId,
          "from": preview.from,
          "to": preview.to,
          "previewToken": preview.token,
          "reason": "",
          "auditFrom": preview.auditFrom,
          "auditTo": preview.auditTo,
        }),
      );

  Future<Uint8List> file(String id) =>
      _guard(() async => Uint8List.fromList(await _source.file(id)));

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AppException catch (e) {
      throw e.toFailure();
    } on Failure {
      rethrow;
    } on TypeError {
      throw const Failure.unknown();
    }
  }
}
