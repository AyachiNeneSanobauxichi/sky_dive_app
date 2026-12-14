import "dart:ui";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/core/settings/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/overview/data/index.dart";
import "package:sky_dive/features/overview/domain/index.dart";

part "overview_controller.g.dart";

@riverpod
OverviewRepository overviewRepository(Ref ref) => OverviewRepository(
  OverviewRemoteDataSource(ref.watch(dioClientProvider)),
  WeatherRemoteDataSource(ref.watch(publicDioClientProvider)),
  const DeviceLocation(),
);

/// 预约汇总。随会话换代（换账号 / 刷新到新权限）自动重取。
@riverpod
Future<BookingOverview> bookingOverview(Ref ref) {
  ref.watch(
    authControllerProvider.select(
      (s) => s.value?.sessionOrNull?.account.accountId,
    ),
  );
  return ref.watch(overviewRepositoryProvider).bookingOverview();
}

/// 当地天气，10 分钟内不重复请求（对齐 CC `LocalWeatherStore`）。
///
/// keepAlive：员工在底栏间来回切，回到概要不该每次都重新定位、重新请求——
/// 天气 10 分钟内变化不大，而定位在室内可能要好几秒。
@Riverpod(keepAlive: true)
class LocalWeatherController extends _$LocalWeatherController {
  /// 天气的新鲜期：过了才在进入页面时自动重取。
  static const Duration freshness = Duration(minutes: 10);

  DateTime? _loadedAt;

  @override
  Future<LocalWeather> build() async {
    // 语言变了要重取：地名是按界面语言反向地理编码的。
    final locale =
        ref.watch(appSettingsControllerProvider.select((s) => s.locale)) ??
        PlatformDispatcher.instance.locale;
    final weather = await ref
        .watch(overviewRepositoryProvider)
        .localWeather(locale);
    _loadedAt = DateTime.now();
    return weather;
  }

  /// 进入页面时调用：数据过期（或上次失败）才重取。[force] 用于下拉刷新与重试。
  Future<void> refresh({bool force = false}) async {
    final loadedAt = _loadedAt;
    final fresh =
        loadedAt != null &&
        state.hasValue &&
        !state.hasError &&
        DateTime.now().difference(loadedAt) < freshness;
    if (state.isLoading || (!force && fresh)) return;
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // 失败已体现在 state 里，由卡片展示原因与下一步。
    }
  }

  /// 定位权限被拒 / 定位服务关闭时，带员工去对应的系统设置。
  Future<void> openSettings(WeatherError error) {
    final repo = ref.read(overviewRepositoryProvider);
    return error == WeatherError.locationServiceDisabled
        ? repo.openLocationSettings()
        : repo.openAppSettings();
  }
}
