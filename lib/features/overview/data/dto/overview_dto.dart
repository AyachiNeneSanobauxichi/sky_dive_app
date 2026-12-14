import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/overview/domain/index.dart";

part "overview_dto.freezed.dart";
part "overview_dto.g.dart";

/// `GET management/overview` 响应 `data`。
@freezed
abstract class OverviewDto with _$OverviewDto {
  const OverviewDto._();

  const factory OverviewDto({
    required OverviewCountsDto future,
    required OverviewCountsDto month,
    @Default(<OverviewDayDto>[]) List<OverviewDayDto> days,
  }) = _OverviewDto;

  factory OverviewDto.fromJson(Map<String, dynamic> json) =>
      _$OverviewDtoFromJson(json);

  /// 没有预约的日子不展示（与 CC 一致：表格只列"有人约"的营业日）；
  /// 日期解析不了的条目丢弃，不让一条脏数据把整张表弄挂。
  BookingOverview toEntity() => BookingOverview(
    future: future.toEntity(),
    month: month.toEntity(),
    days: days
        .where((d) => d.people > 0)
        .map((d) => d.toEntity())
        .whereType<DailyBookingCounts>()
        .toList(growable: false),
  );
}

@freezed
abstract class OverviewCountsDto with _$OverviewCountsDto {
  const OverviewCountsDto._();

  const factory OverviewCountsDto({
    @Default(0) int people,
    @Default(0) int cameras,
  }) = _OverviewCountsDto;

  factory OverviewCountsDto.fromJson(Map<String, dynamic> json) =>
      _$OverviewCountsDtoFromJson(json);

  BookingCounts toEntity() => BookingCounts(people: people, cameras: cameras);
}

@freezed
abstract class OverviewDayDto with _$OverviewDayDto {
  const OverviewDayDto._();

  const factory OverviewDayDto({
    /// 营业日 `yyyy-MM-dd`（东京时区的日历日）。
    required String date,
    @Default(0) int people,
    @Default(0) int cameras,
  }) = _OverviewDayDto;

  factory OverviewDayDto.fromJson(Map<String, dynamic> json) =>
      _$OverviewDayDtoFromJson(json);

  DailyBookingCounts? toEntity() {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return null;
    return DailyBookingCounts(
      date: DateTime(parsed.year, parsed.month, parsed.day),
      counts: BookingCounts(people: people, cameras: cameras),
    );
  }
}
