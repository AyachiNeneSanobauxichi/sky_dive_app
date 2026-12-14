import "package:sky_dive/core/network/index.dart";

/// Open-Meteo 当前天气。走**公共**通道（不带业务令牌 / 门禁 Cookie）：
/// 第三方接口绝不能收到我们的凭据。
class WeatherRemoteDataSource {
  const WeatherRemoteDataSource(this._client);

  final DioClient _client;

  static const String _forecastUrl = "https://api.open-meteo.com/v1/forecast";

  /// 当前要素与 CC 一致：气温、天气码、10 米风速与风向、昼夜。
  static const String _currentFields =
      "temperature_2m,weather_code,wind_speed_10m,wind_direction_10m,is_day";

  Future<Map<String, dynamic>> current({
    required double latitude,
    required double longitude,
  }) => _client.get<Map<String, dynamic>>(
    _forecastUrl,
    query: <String, dynamic>{
      "latitude": latitude,
      "longitude": longitude,
      "current": _currentFields,
      "wind_speed_unit": "ms",
      "timeformat": "unixtime",
      "forecast_days": 1,
    },
  );
}
