import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/statistics/data/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";

part "statistics_controller.freezed.dart";
part "statistics_controller.g.dart";

@riverpod
StatisticsRepository statisticsRepository(Ref ref) => StatisticsRepository(
  StatisticsRemoteDataSource(ref.watch(dioClientProvider)),
);

/// 查询期间。不限期间的账号默认本周、可改；受限账号固定最近 14 / 7 / 1 天。
@riverpod
class StatisticsRangeController extends _$StatisticsRangeController {
  @override
  StatisticsRange build() => _default();

  StatisticsRange _default() {
    final session = ref.read(authControllerProvider).value?.sessionOrNull;
    bool allows(String op) => session?.allows(_module, op) ?? false;
    if (allows("unlimited")) return StatisticsRange.currentWeek();
    final days = allows("limited14Days")
        ? _days14
        : allows("sevenDays")
        ? _days7
        : 1;
    return StatisticsRange.recent(days);
  }

  void set(StatisticsRange range) => state = range;

  void reset() => state = _default();
}

/// 统计页数据：汇总 + 员工明细 + 收支矩阵。
@freezed
abstract class StatisticsData with _$StatisticsData {
  const factory StatisticsData({
    required StatisticsReport report,
    required FinanceReport finance,
  }) = _StatisticsData;
}

/// 统计页（对齐 CC `RemoteStatisticsView`）。期间或统计口径（真实 / 修正）变化即重取。
@riverpod
class StatisticsController extends _$StatisticsController {
  @override
  Future<StatisticsData> build() async {
    final range = ref.watch(statisticsRangeControllerProvider);
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    final repo = ref.read(statisticsRepositoryProvider);
    final (report, finance) = await (
      repo.report(range),
      repo.finance(range),
    ).wait;
    return StatisticsData(report: report, finance: finance);
  }

  StatisticsRepository get _repo => ref.read(statisticsRepositoryProvider);
  StatisticsRange get _range => ref.read(statisticsRangeControllerProvider);

  /// 下拉刷新：先刷新本人口径，再重取。
  Future<void> refresh() async {
    await ref.read(operatorModeControllerProvider.notifier).refresh();
    ref.invalidateSelf();
    await future;
  }

  /// 切换真实 / 修正口径（本人设置，影响所有业务页）。
  Future<void> setCorrected({required bool corrected}) async {
    await _repo.setMode(corrected: corrected);
    await ref.read(operatorModeControllerProvider.notifier).refresh();
    await future;
  }

  Future<void> saveDisplayValues(
    StaffStatLine line, {
    required String requestId,
    required Map<StatisticMetric, int> values,
  }) async {
    await _repo.saveDisplayValues(
      line,
      _range,
      requestId: requestId,
      values: values,
    );
    ref.invalidateSelf();
  }

  Future<void> addItem(
    String id, {
    required String name,
    required String direction,
  }) async {
    await _repo.addItem(id, name: name, direction: direction);
    ref.invalidateSelf();
  }

  Future<void> saveEntry(
    FinanceMetric metric,
    FinanceCell cell, {
    required double amount,
    FinanceAttachment? attachment,
    required String uploadId,
  }) async {
    await _repo.saveEntry(
      metric,
      cell,
      amount: amount,
      attachment: attachment,
      uploadId: uploadId,
    );
    ref.invalidateSelf();
  }

  /// 逐项保存改过的单价；任何一项失败即停止（已保存的保留）。
  Future<void> saveRates(Map<FinanceRate, double> changes) async {
    for (final e in changes.entries) {
      await _repo.saveRate(e.key, e.value);
    }
    ref.invalidateSelf();
  }

  Future<void> unify(StatsSyncPreview preview, String requestId) async {
    await _repo.unify(preview, requestId: requestId);
    ref.invalidateSelf();
  }
}

const String _module = "statistics";
const int _days14 = 14;
const int _days7 = 7;
