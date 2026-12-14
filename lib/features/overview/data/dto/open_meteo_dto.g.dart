// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenMeteoResponseDto _$OpenMeteoResponseDtoFromJson(
  Map<String, dynamic> json,
) => _OpenMeteoResponseDto(
  current: OpenMeteoCurrentDto.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$OpenMeteoResponseDtoToJson(
  _OpenMeteoResponseDto instance,
) => <String, dynamic>{'current': instance.current};

_OpenMeteoCurrentDto _$OpenMeteoCurrentDtoFromJson(Map<String, dynamic> json) =>
    _OpenMeteoCurrentDto(
      temperature: (json['temperature_2m'] as num).toDouble(),
      windSpeed: (json['wind_speed_10m'] as num).toDouble(),
      windDirection: (json['wind_direction_10m'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toInt(),
      isDay: (json['is_day'] as num).toInt(),
      time: (json['time'] as num).toInt(),
    );

Map<String, dynamic> _$OpenMeteoCurrentDtoToJson(
  _OpenMeteoCurrentDto instance,
) => <String, dynamic>{
  'temperature_2m': instance.temperature,
  'wind_speed_10m': instance.windSpeed,
  'wind_direction_10m': instance.windDirection,
  'weather_code': instance.weatherCode,
  'is_day': instance.isDay,
  'time': instance.time,
};
