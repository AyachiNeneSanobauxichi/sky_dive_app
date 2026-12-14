import "dart:ui";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/overview/data/device_location.dart";
import "package:sky_dive/features/overview/data/dto/index.dart";
import "package:sky_dive/features/overview/data/overview_remote_data_source.dart";
import "package:sky_dive/features/overview/data/weather_remote_data_source.dart";
import "package:sky_dive/features/overview/domain/index.dart";

/// 概要仓库：预约汇总（BB）+ 当地天气（定位 + Open-Meteo）。
class OverviewRepository {
  const OverviewRepository(this._overview, this._weather, this._location);

  final OverviewRemoteDataSource _overview;
  final WeatherRemoteDataSource _weather;
  final DeviceLocation _location;

  /// 预约汇总。失败抛 [Failure]。
  Future<BookingOverview> bookingOverview() async {
    try {
      return OverviewDto.fromJson(await _overview.overview()).toEntity();
    } on AppException catch (e) {
      throw e.toFailure();
    } on TypeError {
      throw const Failure.unknown();
    }
  }

  /// 当地天气。失败抛 [WeatherException]（原因决定界面给的下一步）。
  Future<LocalWeather> localWeather(Locale locale) async {
    final position = await _location.current();
    final OpenMeteoCurrentDto current;
    try {
      current = OpenMeteoResponseDto.fromJson(
        await _weather.current(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      ).current;
    } on Object {
      throw const WeatherException(WeatherError.loadFailed);
    }
    final place = await _location.placeName(position, locale);
    return LocalWeather(
      temperature: current.temperature,
      windSpeed: current.windSpeed,
      windDirection: current.windDirection,
      condition: WeatherCondition.fromCode(current.weatherCode),
      isDay: current.isDay == 1,
      observedAt: DateTime.fromMillisecondsSinceEpoch(
        current.time * Duration.millisecondsPerSecond,
      ),
      locationName:
          place ??
          "${position.latitude.toStringAsFixed(2)}°, "
              "${position.longitude.toStringAsFixed(2)}°",
    );
  }

  Future<bool> openAppSettings() => _location.openAppSettings();

  Future<bool> openLocationSettings() => _location.openLocationSettings();
}
