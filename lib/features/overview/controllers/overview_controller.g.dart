// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(overviewRepository)
final overviewRepositoryProvider = OverviewRepositoryProvider._();

final class OverviewRepositoryProvider
    extends
        $FunctionalProvider<
          OverviewRepository,
          OverviewRepository,
          OverviewRepository
        >
    with $Provider<OverviewRepository> {
  OverviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overviewRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<OverviewRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OverviewRepository create(Ref ref) {
    return overviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OverviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OverviewRepository>(value),
    );
  }
}

String _$overviewRepositoryHash() =>
    r'c34838300d5bc54bfce9888cc5089eed3bb790b7';

/// 预约汇总。随会话换代（换账号 / 刷新到新权限）自动重取。

@ProviderFor(bookingOverview)
final bookingOverviewProvider = BookingOverviewProvider._();

/// 预约汇总。随会话换代（换账号 / 刷新到新权限）自动重取。

final class BookingOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<BookingOverview>,
          BookingOverview,
          FutureOr<BookingOverview>
        >
    with $FutureModifier<BookingOverview>, $FutureProvider<BookingOverview> {
  /// 预约汇总。随会话换代（换账号 / 刷新到新权限）自动重取。
  BookingOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookingOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookingOverviewHash();

  @$internal
  @override
  $FutureProviderElement<BookingOverview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BookingOverview> create(Ref ref) {
    return bookingOverview(ref);
  }
}

String _$bookingOverviewHash() => r'00d5f91016d81e474e781f0526dbd350b9512407';

/// 当地天气，10 分钟内不重复请求（对齐 CC `LocalWeatherStore`）。
///
/// keepAlive：员工在底栏间来回切，回到概要不该每次都重新定位、重新请求——
/// 天气 10 分钟内变化不大，而定位在室内可能要好几秒。

@ProviderFor(LocalWeatherController)
final localWeatherControllerProvider = LocalWeatherControllerProvider._();

/// 当地天气，10 分钟内不重复请求（对齐 CC `LocalWeatherStore`）。
///
/// keepAlive：员工在底栏间来回切，回到概要不该每次都重新定位、重新请求——
/// 天气 10 分钟内变化不大，而定位在室内可能要好几秒。
final class LocalWeatherControllerProvider
    extends $AsyncNotifierProvider<LocalWeatherController, LocalWeather> {
  /// 当地天气，10 分钟内不重复请求（对齐 CC `LocalWeatherStore`）。
  ///
  /// keepAlive：员工在底栏间来回切，回到概要不该每次都重新定位、重新请求——
  /// 天气 10 分钟内变化不大，而定位在室内可能要好几秒。
  LocalWeatherControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localWeatherControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localWeatherControllerHash();

  @$internal
  @override
  LocalWeatherController create() => LocalWeatherController();
}

String _$localWeatherControllerHash() =>
    r'e07ec4f1de702a8c6b8a514ab0de822e68fe0d65';

/// 当地天气，10 分钟内不重复请求（对齐 CC `LocalWeatherStore`）。
///
/// keepAlive：员工在底栏间来回切，回到概要不该每次都重新定位、重新请求——
/// 天气 10 分钟内变化不大，而定位在室内可能要好几秒。

abstract class _$LocalWeatherController extends $AsyncNotifier<LocalWeather> {
  FutureOr<LocalWeather> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LocalWeather>, LocalWeather>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LocalWeather>, LocalWeather>,
              AsyncValue<LocalWeather>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
