import "package:freezed_annotation/freezed_annotation.dart";

part "local_weather.freezed.dart";

/// 天气状况分类（由 WMO 天气码归并，对齐 CC `CurrentLocalWeather.condition`）。
enum WeatherCondition {
  clear,
  cloudy,
  fog,
  drizzle,
  rain,
  snow,
  thunderstorm,
  unknown;

  /// WMO 天气码 → 分类。码表见 Open-Meteo 文档 `weather_code`。
  static WeatherCondition fromCode(int code) => switch (code) {
    0 || 1 => clear,
    2 || 3 => cloudy,
    45 || 48 => fog,
    >= 51 && <= 57 => drizzle,
    (>= 61 && <= 67) || (>= 80 && <= 82) => rain,
    (>= 71 && <= 77) || 85 || 86 => snow,
    >= 95 && <= 99 => thunderstorm,
    _ => unknown,
  };
}

/// 设备所在地的当前天气。
///
/// 定位只用于这一次天气查询，**不写入**业务数据库（与 CC 一致）。
@freezed
abstract class LocalWeather with _$LocalWeather {
  const factory LocalWeather({
    /// 气温（°C）。
    required double temperature,

    /// 10 米风速（m/s）——跳伞判断起跳条件看的就是它，单位必须是 m/s 而不是 km/h。
    required double windSpeed,

    /// 风向（度，0 = 北风）。
    required double windDirection,
    required WeatherCondition condition,
    required bool isDay,

    /// 观测时刻。
    required DateTime observedAt,

    /// 地名（反向地理编码失败时为经纬度文本）。
    required String locationName,
  }) = _LocalWeather;
}

/// 取天气失败的原因。分开是因为每种原因给员工的"下一步"不同。
enum WeatherError {
  /// 定位权限被拒：引导去系统设置打开。
  locationDenied,

  /// 系统定位服务关着：引导去系统定位设置。
  locationServiceDisabled,

  /// 定位本身失败（信号差、超时）：重试。
  locationFailed,

  /// 天气接口失败：重试。
  loadFailed,
}

/// 天气失败的异常载体（controller 用它区分原因）。
class WeatherException implements Exception {
  const WeatherException(this.error);

  final WeatherError error;
}
