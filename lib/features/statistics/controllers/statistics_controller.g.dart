// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(statisticsRepository)
final statisticsRepositoryProvider = StatisticsRepositoryProvider._();

final class StatisticsRepositoryProvider
    extends
        $FunctionalProvider<
          StatisticsRepository,
          StatisticsRepository,
          StatisticsRepository
        >
    with $Provider<StatisticsRepository> {
  StatisticsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsRepositoryHash();

  @$internal
  @override
  $ProviderElement<StatisticsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StatisticsRepository create(Ref ref) {
    return statisticsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatisticsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatisticsRepository>(value),
    );
  }
}

String _$statisticsRepositoryHash() =>
    r'abfb4d4a04664065518215b9ab72267ed5ba0354';

/// 查询期间。不限期间的账号默认本周、可改；受限账号固定最近 14 / 7 / 1 天。

@ProviderFor(StatisticsRangeController)
final statisticsRangeControllerProvider = StatisticsRangeControllerProvider._();

/// 查询期间。不限期间的账号默认本周、可改；受限账号固定最近 14 / 7 / 1 天。
final class StatisticsRangeControllerProvider
    extends $NotifierProvider<StatisticsRangeController, StatisticsRange> {
  /// 查询期间。不限期间的账号默认本周、可改；受限账号固定最近 14 / 7 / 1 天。
  StatisticsRangeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsRangeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsRangeControllerHash();

  @$internal
  @override
  StatisticsRangeController create() => StatisticsRangeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatisticsRange value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatisticsRange>(value),
    );
  }
}

String _$statisticsRangeControllerHash() =>
    r'e9cab2a8f5ea6c5c5ab3387fc22eee78ead7c834';

/// 查询期间。不限期间的账号默认本周、可改；受限账号固定最近 14 / 7 / 1 天。

abstract class _$StatisticsRangeController extends $Notifier<StatisticsRange> {
  StatisticsRange build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<StatisticsRange, StatisticsRange>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StatisticsRange, StatisticsRange>,
              StatisticsRange,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 统计页（对齐 CC `RemoteStatisticsView`）。期间或统计口径（真实 / 修正）变化即重取。

@ProviderFor(StatisticsController)
final statisticsControllerProvider = StatisticsControllerProvider._();

/// 统计页（对齐 CC `RemoteStatisticsView`）。期间或统计口径（真实 / 修正）变化即重取。
final class StatisticsControllerProvider
    extends $AsyncNotifierProvider<StatisticsController, StatisticsData> {
  /// 统计页（对齐 CC `RemoteStatisticsView`）。期间或统计口径（真实 / 修正）变化即重取。
  StatisticsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsControllerHash();

  @$internal
  @override
  StatisticsController create() => StatisticsController();
}

String _$statisticsControllerHash() =>
    r'd0f6aa9e901f395f43fff286eab6a79329e382a6';

/// 统计页（对齐 CC `RemoteStatisticsView`）。期间或统计口径（真实 / 修正）变化即重取。

abstract class _$StatisticsController extends $AsyncNotifier<StatisticsData> {
  FutureOr<StatisticsData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<StatisticsData>, StatisticsData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<StatisticsData>, StatisticsData>,
              AsyncValue<StatisticsData>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
