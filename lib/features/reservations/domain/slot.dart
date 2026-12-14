import "package:freezed_annotation/freezed_annotation.dart";

part "slot.freezed.dart";

/// 预约航线（BB `management/slots`，对齐 CC `SlotDTO`）：顾客在官网预约的集合时段。
///
/// 和"实际航班"（flights）是两套数据：航线管名额与价格，航班管起飞与名单。
/// 唯一标识只用 [loadId]（航班代号，形如 `202612141300`）。
@freezed
abstract class Slot with _$Slot {
  const Slot._();

  const factory Slot({
    required int loadId,
    required String planeNo,
    required DateTime startAt,
    required DateTime endAt,

    /// 双人伞名额 / 摄影师名额。
    required int capacity,
    required int cameraCapacity,

    /// 1 开放预约，2 关闭（只停止新预约，不影响已有预约）。
    required int status,

    /// 价格日类型，见 [PricingDayType]。
    required int pricingDayType,
    required int revision,
    required int bookedPeople,
    required int bookedCamera,
    String? baseId,
    String? aircraftId,
    String? baseName,
    String? aircraftName,
  }) = _Slot;

  bool get isOpen => status == SlotRules.statusOpen;

  /// 已有预约的航线不能直接改日期时间（需新建航线再移动顾客）。
  bool get timeLocked => bookedPeople > 0;
}

/// 新建 / 修改航线的表单。
@freezed
abstract class SlotDraft with _$SlotDraft {
  const factory SlotDraft({
    required String planeNo,
    required DateTime startAt,
    required DateTime endAt,
    required int capacity,
    required int cameraCapacity,
    required bool open,
    required int pricingDayType,
    required int revision,
    String? baseId,
    String? aircraftId,
  }) = _SlotDraft;
}

/// 航线表单规则（对齐 CC `RemoteSlotEditor`）。
abstract final class SlotRules {
  static const int statusOpen = 1;
  static const int statusClosed = 2;

  static const int defaultCapacity = 6;
  static const int defaultCameraCapacity = 6;
  static const int maxCapacity = 500;
  static const int maxCameraCapacity = 1000;

  /// 新建默认 9:00 集合；时长沿用原航线，新建 1 小时。
  static const int defaultHour = 9;
  static const Duration defaultDuration = Duration(hours: 1);

  /// 没有 `reservations.unlimited` 时，航线日期只能在今天前后 7 天内。
  static const int limitedDaysBefore = 7;
  static const int limitedDaysAfter = 7;
}

/// 价格日类型：1 按日本星期自动，2 平日，3 红日，4–6 特殊日一 / 二 / 三。
enum PricingDayType {
  automatic(1),
  weekday(2),
  holiday(3),
  specialFirst(4),
  specialSecond(5),
  specialThird(6);

  const PricingDayType(this.code);

  final int code;

  static PricingDayType? fromCode(int code) {
    for (final type in values) {
      if (type.code == code) return type;
    }
    return null;
  }

  /// 在东京星期 [weekday]（[DateTime.monday]..[DateTime.sunday]）实际适用的价格档。
  ///
  /// 自动模式只把周六日算红日，不识别法定节假日（对齐 CC `pricingVariant`）。
  PricingDayType effectiveOn(int weekday) {
    if (this != automatic) return this;
    return weekday == DateTime.saturday || weekday == DateTime.sunday
        ? holiday
        : PricingDayType.weekday;
  }
}
