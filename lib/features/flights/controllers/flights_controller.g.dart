// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flights_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(flightsRepository)
final flightsRepositoryProvider = FlightsRepositoryProvider._();

final class FlightsRepositoryProvider
    extends
        $FunctionalProvider<
          FlightsRepository,
          FlightsRepository,
          FlightsRepository
        >
    with $Provider<FlightsRepository> {
  FlightsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flightsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flightsRepositoryHash();

  @$internal
  @override
  $ProviderElement<FlightsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlightsRepository create(Ref ref) {
    return flightsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlightsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlightsRepository>(value),
    );
  }
}

String _$flightsRepositoryHash() => r'38137d5f79c3f71b1435d9869cb59fa9cd2c85e7';

/// 每秒一跳的时钟，只给"正在倒计时"的航班卡订阅。
///
/// 用一个共享的流而不是每张卡各开一个 Timer：十几张卡同屏时只有一个定时器在跑；
/// 没有卡订阅时 autoDispose 自动停掉。

@ProviderFor(secondClock)
final secondClockProvider = SecondClockProvider._();

/// 每秒一跳的时钟，只给"正在倒计时"的航班卡订阅。
///
/// 用一个共享的流而不是每张卡各开一个 Timer：十几张卡同屏时只有一个定时器在跑；
/// 没有卡订阅时 autoDispose 自动停掉。

final class SecondClockProvider
    extends
        $FunctionalProvider<AsyncValue<DateTime>, DateTime, Stream<DateTime>>
    with $FutureModifier<DateTime>, $StreamProvider<DateTime> {
  /// 每秒一跳的时钟，只给"正在倒计时"的航班卡订阅。
  ///
  /// 用一个共享的流而不是每张卡各开一个 Timer：十几张卡同屏时只有一个定时器在跑；
  /// 没有卡订阅时 autoDispose 自动停掉。
  SecondClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secondClockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secondClockHash();

  @$internal
  @override
  $StreamProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DateTime> create(Ref ref) {
    return secondClock(ref);
  }
}

String _$secondClockHash() => r'f7b436e6283a3ca1dee7c8346ca29fa9ae42a193';

/// 航班页筛选。默认今天；没有"未完成"范围权限的人默认看已执行（对齐 CC）。

@ProviderFor(FlightFilterController)
final flightFilterControllerProvider = FlightFilterControllerProvider._();

/// 航班页筛选。默认今天；没有"未完成"范围权限的人默认看已执行（对齐 CC）。
final class FlightFilterControllerProvider
    extends $NotifierProvider<FlightFilterController, FlightFilter> {
  /// 航班页筛选。默认今天；没有"未完成"范围权限的人默认看已执行（对齐 CC）。
  FlightFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flightFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flightFilterControllerHash();

  @$internal
  @override
  FlightFilterController create() => FlightFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlightFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlightFilter>(value),
    );
  }
}

String _$flightFilterControllerHash() =>
    r'6f1c8dd66af4011247fe5a6a28ed9f5fafedb5d0';

/// 航班页筛选。默认今天；没有"未完成"范围权限的人默认看已执行（对齐 CC）。

abstract class _$FlightFilterController extends $Notifier<FlightFilter> {
  FlightFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FlightFilter, FlightFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FlightFilter, FlightFilter>,
              FlightFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 航班看板数据。日期范围或统计口径变化时重取；地点与状态是本地过滤，不重取。

@ProviderFor(FlightBoardController)
final flightBoardControllerProvider = FlightBoardControllerProvider._();

/// 航班看板数据。日期范围或统计口径变化时重取；地点与状态是本地过滤，不重取。
final class FlightBoardControllerProvider
    extends $AsyncNotifierProvider<FlightBoardController, FlightBoard> {
  /// 航班看板数据。日期范围或统计口径变化时重取；地点与状态是本地过滤，不重取。
  FlightBoardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flightBoardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flightBoardControllerHash();

  @$internal
  @override
  FlightBoardController create() => FlightBoardController();
}

String _$flightBoardControllerHash() =>
    r'f09fd9072dd0c38befc65336504a6ef41ae12b97';

/// 航班看板数据。日期范围或统计口径变化时重取；地点与状态是本地过滤，不重取。

abstract class _$FlightBoardController extends $AsyncNotifier<FlightBoard> {
  FutureOr<FlightBoard> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<FlightBoard>, FlightBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FlightBoard>, FlightBoard>,
              AsyncValue<FlightBoard>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(flightOptions)
final flightOptionsProvider = FlightOptionsProvider._();

final class FlightOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<FlightOptions>,
          FlightOptions,
          FutureOr<FlightOptions>
        >
    with $FutureModifier<FlightOptions>, $FutureProvider<FlightOptions> {
  FlightOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flightOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flightOptionsHash();

  @$internal
  @override
  $FutureProviderElement<FlightOptions> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FlightOptions> create(Ref ref) {
    return flightOptions(ref);
  }
}

String _$flightOptionsHash() => r'b2fb3cb5ac48001baaf162d91679633be75bf539';

/// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。

@ProviderFor(flightDetail)
final flightDetailProvider = FlightDetailFamily._();

/// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。

final class FlightDetailProvider
    extends $FunctionalProvider<AsyncValue<Flight>, Flight, FutureOr<Flight>>
    with $FutureModifier<Flight>, $FutureProvider<Flight> {
  /// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。
  FlightDetailProvider._({
    required FlightDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'flightDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$flightDetailHash();

  @override
  String toString() {
    return r'flightDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Flight> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Flight> create(Ref ref) {
    final argument = this.argument as String;
    return flightDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FlightDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$flightDetailHash() => r'7d9b5d1f14eba944bbf665e30cb205e5b26952d6';

/// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。

final class FlightDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Flight>, String> {
  FlightDetailFamily._()
    : super(
        retry: null,
        name: r'flightDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 单个航班（编辑页 / 名单页按 id 读取，支持深链接直达）。

  FlightDetailProvider call(String flightId) =>
      FlightDetailProvider._(argument: flightId, from: this);

  @override
  String toString() => r'flightDetailProvider';
}
