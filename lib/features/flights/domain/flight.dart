import "package:freezed_annotation/freezed_annotation.dart";

part "flight.freezed.dart";

/// 航班阶段（BB `phase`）。顺序即正常流转：计划 → 登机 → 空中 → 完成；
/// [notFlown] 是"未执飞"终态。认不出的值归 [unknown]，界面按只读处理。
enum FlightPhase {
  planned("PLANNED"),
  boarding("BOARDING"),
  airborne("AIRBORNE"),
  completed("COMPLETED"),
  notFlown("NOT_FLOWN"),
  unknown("");

  const FlightPhase(this.code);

  final String code;

  static FlightPhase fromCode(String code) {
    for (final phase in values) {
      if (phase.code == code && phase != unknown) return phase;
    }
    return unknown;
  }
}

/// 实际航班（BB `management/flights`，对齐 CC `ExecutionFlightDTO`）。
///
/// 时刻字段都是 UTC 时刻，展示时换成东京时间（见 `BusinessTime`）。
@freezed
abstract class Flight with _$Flight {
  const Flight._();

  const factory Flight({
    required String flightId,
    required int flightNumber,

    /// 营业日 `yyyy-MM-dd`（东京）。
    required String businessDate,
    required String baseId,
    required String baseName,
    required String aircraftId,
    required String aircraftName,

    /// 预计移动（去登机）时刻——倒计时的基准。
    DateTime? movementAt,
    DateTime? departureAt,
    DateTime? expectedReturnAt,
    required int flightHeight,
    required int maximumPeople,
    required double maximumLoadKg,
    required int requiredPilots,
    required bool includesPilotWeight,
    required bool includesEquipmentWeight,
    required double equipmentWeightKg,
    required FlightPhase phase,

    /// 非 0 表示已被取消（flag4 / flag5）。
    required int cancellationStatus,
    required int revision,
  }) = _Flight;

  bool get isExecuted => phase == FlightPhase.completed;

  /// 显示用航班号，如 `NO 12`。
  String get code => "NO $flightNumber";

  /// 移动倒计时：只给"有效、未完成、有移动时刻"的航班（对齐 CC `countdown`）。
  FlightCountdown? countdownAt(DateTime now) {
    final movement = movementAt;
    if (movement == null ||
        phase == FlightPhase.completed ||
        phase == FlightPhase.notFlown ||
        cancellationStatus != 0) {
      return null;
    }
    return FlightCountdown(movement.difference(now));
  }
}

/// 距预计移动时刻的倒计时。过点后为负数（超时），仍继续计。
class FlightCountdown {
  const FlightCountdown(this.remaining);

  final Duration remaining;

  /// 到点即视为进行中（排序时置顶）。
  bool get isInProgress => remaining <= Duration.zero;

  /// 已过点（不足一秒不算，避免提前一秒闪红）。
  bool get isOverdue => remaining < Duration.zero;

  /// `HH:mm:ss`，超时带前导 `-`。秒数向上取整：还剩 0.4 秒时显示 00:00:01 而不是到点。
  String get text {
    final micro = remaining.inMicroseconds.abs();
    final seconds =
        (micro + Duration.microsecondsPerSecond - 1) ~/
        Duration.microsecondsPerSecond;
    final h = seconds ~/ Duration.secondsPerHour;
    final m = seconds ~/ Duration.secondsPerMinute % Duration.minutesPerHour;
    final s = seconds % Duration.secondsPerMinute;
    String two(int v) => v.toString().padLeft(2, "0");
    return "${isOverdue ? "-" : ""}${two(h)}:${two(m)}:${two(s)}";
  }
}

/// 新建 / 修改航班的表单。
@freezed
abstract class FlightDraft with _$FlightDraft {
  const factory FlightDraft({
    required String businessDate,
    required String baseId,
    required String aircraftId,
    required DateTime movementAt,
    required DateTime departureAt,
    required DateTime expectedReturnAt,
    required int flightHeight,
    required int maximumPeople,
    required double maximumLoadKg,
    required int requiredPilots,
    required bool includesPilotWeight,
    required bool includesEquipmentWeight,
    required double equipmentWeightKg,

    /// 新建为 0；修改时为航班当前版本（乐观锁）。
    required int revision,
  }) = _FlightDraft;
}

/// 航班表单的业务规则（与 BB `FlightManagementService.Form` 一致）。
abstract final class FlightRules {
  static const int maxPeople = 500;
  static const int maxPilots = 10;
  static const int maxHeight = 99999;
  static const int heightDigits = 5;

  /// 新建默认值（对齐 CC：19 人、1 名飞行员、FH 12500、移动后 15 / 45 分钟起飞 / 降落）。
  static const int defaultPeople = 19;
  static const int defaultPilots = 1;
  static const int defaultHeight = 12500;
  static const Duration defaultTakeoffAfterMovement = Duration(minutes: 15);
  static const Duration defaultReturnAfterMovement = Duration(minutes: 45);

  /// 新建时默认选中的地点 / 机型名称（服务端配置里存在时）。
  static const String defaultBaseName = "本场";
  static const String defaultAircraftName = "cessna208";
}
