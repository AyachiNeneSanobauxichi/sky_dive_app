// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OverviewDto _$OverviewDtoFromJson(Map<String, dynamic> json) => _OverviewDto(
  future: OverviewCountsDto.fromJson(json['future'] as Map<String, dynamic>),
  month: OverviewCountsDto.fromJson(json['month'] as Map<String, dynamic>),
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => OverviewDayDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OverviewDayDto>[],
);

Map<String, dynamic> _$OverviewDtoToJson(_OverviewDto instance) =>
    <String, dynamic>{
      'future': instance.future,
      'month': instance.month,
      'days': instance.days,
    };

_OverviewCountsDto _$OverviewCountsDtoFromJson(Map<String, dynamic> json) =>
    _OverviewCountsDto(
      people: (json['people'] as num?)?.toInt() ?? 0,
      cameras: (json['cameras'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OverviewCountsDtoToJson(_OverviewCountsDto instance) =>
    <String, dynamic>{'people': instance.people, 'cameras': instance.cameras};

_OverviewDayDto _$OverviewDayDtoFromJson(Map<String, dynamic> json) =>
    _OverviewDayDto(
      date: json['date'] as String,
      people: (json['people'] as num?)?.toInt() ?? 0,
      cameras: (json['cameras'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OverviewDayDtoToJson(_OverviewDayDto instance) =>
    <String, dynamic>{
      'date': instance.date,
      'people': instance.people,
      'cameras': instance.cameras,
    };
