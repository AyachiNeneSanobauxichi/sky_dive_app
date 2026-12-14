import "package:freezed_annotation/freezed_annotation.dart";

part "booking_overview.freezed.dart";

/// 预约人次 + 其中带摄像的人次。
@freezed
abstract class BookingCounts with _$BookingCounts {
  const factory BookingCounts({required int people, required int cameras}) =
      _BookingCounts;
}

/// 某个营业日的预约汇总。
@freezed
abstract class DailyBookingCounts with _$DailyBookingCounts {
  const factory DailyBookingCounts({
    /// 营业日（东京日历日）。只有年月日有意义，时分秒恒为 0、时区按本地解释——
    /// 它表示"哪一天"，不是一个时刻，不能拿去做时区换算。
    required DateTime date,
    required BookingCounts counts,
  }) = _DailyBookingCounts;
}

/// 概要页的预约汇总（对齐 CC `ReservationOverview`）：
/// 未来全部、未来一个月，以及未来有预约的 7 个营业日。
@freezed
abstract class BookingOverview with _$BookingOverview {
  const factory BookingOverview({
    required BookingCounts future,
    required BookingCounts month,
    required List<DailyBookingCounts> days,
  }) = _BookingOverview;
}

/// 东京时区的"今天"（年月日）。BB 的营业日都按东京算，设备在别的时区时
/// 也不能用设备日期判断"哪一行是今天"。东京无夏令时，固定 +9 即可。
DateTime businessToday() {
  final tokyo = DateTime.now().toUtc().add(_tokyoOffset);
  return DateTime(tokyo.year, tokyo.month, tokyo.day);
}

const Duration _tokyoOffset = Duration(hours: 9);
