import "package:freezed_annotation/freezed_annotation.dart";

part "open_meteo_dto.freezed.dart";
part "open_meteo_dto.g.dart";

/// Open-Meteo `v1/forecast` 响应里我们用到的部分。
@freezed
abstract class OpenMeteoResponseDto with _$OpenMeteoResponseDto {
  const factory OpenMeteoResponseDto({required OpenMeteoCurrentDto current}) =
      _OpenMeteoResponseDto;

  factory OpenMeteoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoResponseDtoFromJson(json);
}

@freezed
abstract class OpenMeteoCurrentDto with _$OpenMeteoCurrentDto {
  const factory OpenMeteoCurrentDto({
    @JsonKey(name: "temperature_2m") required double temperature,
    @JsonKey(name: "wind_speed_10m") required double windSpeed,
    @JsonKey(name: "wind_direction_10m") required double windDirection,
    @JsonKey(name: "weather_code") required int weatherCode,
    @JsonKey(name: "is_day") required int isDay,

    /// Unix 秒（请求时指定了 `timeformat=unixtime`）。
    required int time,
  }) = _OpenMeteoCurrentDto;

  factory OpenMeteoCurrentDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoCurrentDtoFromJson(json);
}
