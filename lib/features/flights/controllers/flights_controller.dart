import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/data/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "flights_controller.freezed.dart";
part "flights_controller.g.dart";

@riverpod
FlightsRepository flightsRepository(Ref ref) =>
    FlightsRepository(FlightsRemoteDataSource(ref.watch(dioClientProvider)));

/// 每秒一跳的时钟，只给"正在倒计时"的航班卡订阅。
///
/// 用一个共享的流而不是每张卡各开一个 Timer：十几张卡同屏时只有一个定时器在跑；
/// 没有卡订阅时 autoDispose 自动停掉。
@riverpod
Stream<DateTime> secondClock(Ref ref) =>
    Stream<DateTime>.periodic(_tick, (_) => DateTime.now());

const Duration _tick = Duration(seconds: 1);

/// 航班页的筛选条件。
@freezed
abstract class FlightFilter with _$FlightFilter {
  const factory FlightFilter({
    /// 起止营业日（`yyyy-MM-dd`）。
    required String from,
    required String to,

    /// 跳伞地点；null = 全部。
    String? baseId,

    /// true = 已执行，false = 未完成。
    required bool executed,
  }) = _FlightFilter;
}

/// 航班页筛选。默认今天；没有"未完成"范围权限的人默认看已执行（对齐 CC）。
@riverpod
class FlightFilterController extends _$FlightFilterController {
  @override
  FlightFilter build() {
    final session = ref.read(authControllerProvider).value?.sessionOrNull;
    final today = BusinessTime.todayKey();
    return FlightFilter(
      from: today,
      to: today,
      executed: !(session?.allows("flights", "unfinishedUse") ?? false),
    );
  }

  /// 改开始日；结束日早于它时一起推后（对齐 CC `onChange(of: from)`）。
  void setFrom(String day) => state = state.copyWith(
    from: day,
    to: state.to.compareTo(day) < 0 ? day : state.to,
  );

  void setTo(String day) => state = state.copyWith(
    to: day.compareTo(state.from) < 0 ? state.from : day,
  );

  void setBase(String? baseId) => state = state.copyWith(baseId: baseId);

  void setExecuted(bool executed) => state = state.copyWith(executed: executed);
}

/// 航班看板：所选日期范围内的航班 + 地点选项 + 每个航班的名单汇总。
@freezed
abstract class FlightBoard with _$FlightBoard {
  const factory FlightBoard({
    required List<Flight> flights,
    required List<OperationalOption> bases,

    /// 航班 id → 名单。读失败的航班没有条目，卡片上显示"—"。
    required Map<String, Roster> rosters,
  }) = _FlightBoard;
}

/// 航班看板数据。日期范围或统计口径变化时重取；地点与状态是本地过滤，不重取。
@riverpod
class FlightBoardController extends _$FlightBoardController {
  @override
  Future<FlightBoard> build() async {
    final range = ref.watch(
      flightFilterControllerProvider.select((f) => (f.from, f.to)),
    );
    // 统计口径切换会改变列表内容（对齐 CC `onChange(of: statisticsCorrected)`）。
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    final repo = ref.read(flightsRepositoryProvider);
    final results = await Future.wait<Object>(<Future<Object>>[
      repo.flights(from: range.$1, to: range.$2),
      repo.options(_locations),
    ]);
    final flights = results[0] as List<Flight>;
    final bases = results[1] as List<OperationalOption>;
    final rosters = await _loadRosters(repo, flights);
    return FlightBoard(flights: flights, bases: bases, rosters: rosters);
  }

  /// 并发最多 [_rosterConcurrency] 个地取名单：一天几十班时不至于一次打满连接，
  /// 也不用"容量"冒充人数。单个失败不影响其他航班。
  Future<Map<String, Roster>> _loadRosters(
    FlightsRepository repo,
    List<Flight> flights,
  ) async {
    final result = <String, Roster>{};
    final queue = flights.toList();
    Future<void> worker() async {
      while (queue.isNotEmpty) {
        final flight = queue.removeLast();
        try {
          result[flight.flightId] = await repo.roster(flight.flightId);
        } on Object {
          // 名单读不出来时卡片显示"—"，航班本身照常展示。
        }
      }
    }

    await Future.wait(<Future<void>>[
      for (var i = 0; i < _rosterConcurrency; i++) worker(),
    ]);
    return result;
  }

  /// 下拉刷新：先刷新本人模式（删除种类、口径），再重取。
  Future<void> refresh() async {
    try {
      await ref.read(operatorModeControllerProvider.notifier).refresh();
    } on Object {
      // 模式刷新失败不阻塞列表刷新；删除动作在模式缺失时自动隐藏。
    }
    ref.invalidateSelf();
    await future;
  }

  /// 删除 / 取消航班。失败以 [Failure] 抛出。
  Future<void> delete(Flight flight, DeletionMode mode) async {
    await ref.read(flightsRepositoryProvider).deleteFlight(flight, mode);
    ref.invalidateSelf();
  }

  /// 新建 / 修改航班，成功后并入看板。[requestId] 由编辑页持有（重试复用）。
  Future<Flight> save({
    String? flightId,
    required FlightDraft draft,
    required String requestId,
  }) async {
    final saved = await ref
        .read(flightsRepositoryProvider)
        .saveFlight(flightId: flightId, draft: draft, requestId: requestId);
    applySaved(saved);
    return saved;
  }

  /// 编辑页保存后先把服务端结果放进列表，再后台重取名单（对齐 CC `applySaved`）。
  void applySaved(Flight saved) {
    final board = state.value;
    if (board != null) {
      final exists = board.flights.any((f) => f.flightId == saved.flightId);
      state = AsyncData(
        board.copyWith(
          flights: exists
              ? <Flight>[
                  for (final f in board.flights)
                    f.flightId == saved.flightId ? saved : f,
                ]
              : <Flight>[...board.flights, saved],
        ),
      );
    }
    ref.invalidateSelf();
  }
}

const String _locations = "locations";
const String _aircraft = "aircraft";
const int _rosterConcurrency = 4;

/// 看板里按当前筛选可见的航班：执行中的置顶，再按起飞时刻、航班号。
List<Flight> visibleFlights(
  FlightBoard board,
  FlightFilter filter,
  DateTime now,
) {
  final list = board.flights
      .where(
        (f) =>
            (filter.baseId == null || f.baseId == filter.baseId) &&
            f.isExecuted == filter.executed,
      )
      .toList();
  bool inProgress(Flight f) => f.countdownAt(now)?.isInProgress ?? false;
  list.sort((a, b) {
    final ap = inProgress(a), bp = inProgress(b);
    if (ap != bp) return ap ? -1 : 1;
    final ad = a.departureAt, bd = b.departureAt;
    if (ad != null && bd != null && ad != bd) return ad.compareTo(bd);
    return a.flightNumber.compareTo(b.flightNumber);
  });
  return list;
}

/// 编辑航班用的地点与机型。
@freezed
abstract class FlightOptions with _$FlightOptions {
  const factory FlightOptions({
    required List<OperationalOption> bases,
    required List<OperationalOption> aircraft,
  }) = _FlightOptions;
}

@riverpod
Future<FlightOptions> flightOptions(Ref ref) async {
  final repo = ref.watch(flightsRepositoryProvider);
  final results = await Future.wait<List<OperationalOption>>(
    <Future<List<OperationalOption>>>[
      repo.options(_locations),
      repo.options(_aircraft),
    ],
  );
  return FlightOptions(bases: results[0], aircraft: results[1]);
}

/// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。
@riverpod
Future<Flight> flightDetail(Ref ref, String flightId) =>
    ref.watch(flightsRepositoryProvider).flight(flightId);
