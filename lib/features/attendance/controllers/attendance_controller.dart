import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/attendance/data/index.dart";
import "package:sky_dive/features/attendance/domain/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "attendance_controller.g.dart";

@riverpod
AttendanceRepository attendanceRepository(Ref ref) =>
    AttendanceRepository(ref.watch(dioClientProvider));

/// 当前查看的月份（默认东京营业日的本月）。
@riverpod
class AttendanceMonthController extends _$AttendanceMonthController {
  @override
  AttendanceMonth build() =>
      AttendanceMonth.of(BusinessTime.dateOf(BusinessTime.todayKey())!);

  void set(AttendanceMonth month) => state = month;
}

/// 当前选中的营业日（日历点选；用于当日人员与工作记录）。
@riverpod
class AttendanceDay extends _$AttendanceDay {
  @override
  String build() => BusinessTime.todayKey();

  void set(String day) => state = day;
}

/// 月内出勤。口径切换时重读（与 CC 一致：工作记录受口径影响）。
@riverpod
class AttendanceEntries extends _$AttendanceEntries {
  @override
  Future<List<StaffAttendance>> build() {
    final month = ref.watch(attendanceMonthControllerProvider);
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    return ref.read(attendanceRepositoryProvider).month(month);
  }

  Future<void> refresh() async {
    await ref.read(operatorModeControllerProvider.notifier).refresh();
    ref.invalidateSelf();
    await future;
  }

  /// 提交预计出勤：只提交今天及以后、未实际打卡、与原计划不同的日子，逐日带版本。
  /// 中途失败也重读，界面以服务端为准。
  Future<void> submit(String accountId, Set<String> selected) async {
    final mine = (state.value ?? const <StaffAttendance>[])
        .where((a) => a.accountId == accountId)
        .toList();
    final today = BusinessTime.todayKey();
    final original = mine.where((a) => a.planned).map((a) => a.businessDate);
    final actual = mine.where((a) => a.checkedIn).map((a) => a.businessDate);
    final changes =
        original
            .toSet()
            .difference(selected)
            .union(selected.difference(original.toSet()))
          ..removeWhere((d) => d.compareTo(today) < 0 || actual.contains(d));
    final repo = ref.read(attendanceRepositoryProvider);
    try {
      for (final day in changes.toList()..sort()) {
        await repo.setPlan(
          accountId: accountId,
          day: day,
          planned: selected.contains(day),
          revision:
              mine.where((a) => a.businessDate == day).firstOrNull?.revision ??
              0,
        );
      }
    } finally {
      ref.invalidateSelf();
      await future.catchError((Object _) => const <StaffAttendance>[]);
    }
  }

  /// 今日打卡。失败重试复用 [requestId]。
  Future<void> checkIn(String requestId) async {
    await ref.read(attendanceRepositoryProvider).checkIn(requestId);
    ref.invalidateSelf();
    await future;
  }
}

/// 全员查阅时当日可选的人员。
@riverpod
Future<List<AttendancePerson>> attendanceRecordPeople(Ref ref, String day) {
  ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
  return ref.watch(attendanceRepositoryProvider).people(day);
}

/// 全员查阅时选中的人；null = 默认（本人在列表中则本人，否则第一位）。
@riverpod
class AttendanceRecordAccount extends _$AttendanceRecordAccount {
  @override
  String? build() => null;

  void set(String accountId) => state = accountId;
}

@riverpod
Future<AttendanceDailyRecords> attendanceDailyRecords(
  Ref ref,
  String accountId,
  String day,
) {
  ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
  return ref.watch(attendanceRepositoryProvider).records(accountId, day);
}
