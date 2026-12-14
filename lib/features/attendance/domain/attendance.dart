import "package:freezed_annotation/freezed_annotation.dart";

part "attendance.freezed.dart";

/// 某人某营业日的出勤（预计 + 实际打卡）。
@freezed
abstract class StaffAttendance with _$StaffAttendance {
  const StaffAttendance._();

  const factory StaffAttendance({
    required String id,
    required String accountId,
    required String displayName,
    required String businessDate,
    required bool planned,
    DateTime? checkedInAt,
    required int revision,
  }) = _StaffAttendance;

  bool get checkedIn => checkedInAt != null;
}

/// 全员查阅时可选的人员。
@freezed
abstract class AttendancePerson with _$AttendancePerson {
  const factory AttendancePerson({
    required String accountId,
    required String displayName,
  }) = _AttendancePerson;
}

/// 某人某日按身份合并后的工作数量（不分单位、不列逐班明细）。
@freezed
abstract class AttendanceQuantity with _$AttendanceQuantity {
  const factory AttendanceQuantity({
    required String identity,
    required int count,
  }) = _AttendanceQuantity;
}

@freezed
abstract class AttendanceDailyRecords with _$AttendanceDailyRecords {
  const factory AttendanceDailyRecords({
    required String accountId,
    required String businessDate,
    required List<AttendanceQuantity> quantities,
  }) = _AttendanceDailyRecords;
}

/// 一个营业月的范围（`yyyy-MM-01` 起）。
@freezed
abstract class AttendanceMonth with _$AttendanceMonth {
  const AttendanceMonth._();

  const factory AttendanceMonth({required int year, required int month}) =
      _AttendanceMonth;

  factory AttendanceMonth.of(DateTime date) =>
      AttendanceMonth(year: date.year, month: date.month);

  DateTime get first => DateTime(year, month);
  DateTime get last => DateTime(year, month + 1, 0);

  AttendanceMonth shift(int offset) =>
      AttendanceMonth.of(DateTime(year, month + offset));

  /// 月份差（本月 - other）。
  int distanceFrom(AttendanceMonth other) =>
      (year - other.year) * _monthsPerYear + (month - other.month);
}

/// 出勤规则（与 CC / BB 一致）。
abstract final class AttendanceRules {
  /// 个人只能看上月、本月、下月；全员查阅不限。
  static const int personalMonthRange = 1;

  /// 允许的记录单位，其余视为异常响应。
  static const Set<String> units = <String>{"JUMP", "GROUND", "FLIGHT", "PACK"};
}

const int _monthsPerYear = 12;
