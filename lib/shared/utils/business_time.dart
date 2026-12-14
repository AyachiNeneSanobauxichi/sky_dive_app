import "package:intl/intl.dart";

/// 业务时间（东京）。
///
/// BB 的营业日、航班时刻都按 `Asia/Tokyo` 解释；员工的手机可能停在别的时区
/// （出差、外籍员工没改系统时区），所以"今天是哪天""几点起飞"一律不能用设备时区算。
/// 东京没有夏令时，固定 +9 小时即可，无需引入时区数据库。
///
/// 约定：
/// - **时刻**（instant）一律用 UTC 的 [DateTime] 在代码里传递；
/// - **营业日**用 `yyyy-MM-dd` 字符串（[dayKey]）传递，和 BB 的 `LocalDate` 一致；
/// - 只在展示的最后一步换成东京墙上时间。
abstract final class BusinessTime {
  static const Duration offset = Duration(hours: 9);

  /// 时刻 → 东京墙上时间（返回的 [DateTime] 是 UTC 类型，但各字段读作东京时间）。
  static DateTime wall(DateTime instant) => instant.toUtc().add(offset);

  /// 时刻所在的东京营业日。
  static String dayKey(DateTime instant) => keyOf(wall(instant));

  /// 东京今天。
  static String todayKey() => dayKey(DateTime.now());

  /// 日历日（只看年月日字段，如日期选择器的结果）→ `yyyy-MM-dd`。
  static String keyOf(DateTime date) =>
      "${_pad(date.year, 4)}-${_pad(date.month, 2)}-${_pad(date.day, 2)}";

  /// `yyyy-MM-dd` → 日历日（本地 [DateTime]，只有年月日有意义）。
  static DateTime? dateOf(String key) {
    final parsed = DateTime.tryParse(key);
    return parsed == null
        ? null
        : DateTime(parsed.year, parsed.month, parsed.day);
  }

  /// 东京营业日 [key] 的 [hour]:[minute] → 时刻。
  static DateTime? instantAt(String key, int hour, int minute) {
    final date = dateOf(key);
    if (date == null) return null;
    return DateTime.utc(
      date.year,
      date.month,
      date.day,
      hour,
      minute,
    ).subtract(offset);
  }

  /// BB 返回的 ISO-8601（`OffsetDateTime`）→ UTC 时刻；解析不了返回 null。
  static DateTime? parse(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    return DateTime.tryParse(iso)?.toUtc();
  }

  /// 时刻 → 带 `+09:00` 的 ISO-8601，提交给 BB。
  static String toIso(DateTime instant) {
    final t = wall(instant);
    return "${keyOf(t)}T${_pad(t.hour, 2)}:${_pad(t.minute, 2)}:"
        "${_pad(t.second, 2)}+09:00";
  }

  /// 时刻 → 东京时间 `HH:mm`。
  static String formatTime(DateTime instant, String locale) =>
      DateFormat.Hm(locale).format(wall(instant));

  static String _pad(int value, int width) =>
      value.toString().padLeft(width, "0");
}
