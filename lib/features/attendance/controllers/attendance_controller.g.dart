// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(attendanceRepository)
final attendanceRepositoryProvider = AttendanceRepositoryProvider._();

final class AttendanceRepositoryProvider
    extends
        $FunctionalProvider<
          AttendanceRepository,
          AttendanceRepository,
          AttendanceRepository
        >
    with $Provider<AttendanceRepository> {
  AttendanceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceRepositoryHash();

  @$internal
  @override
  $ProviderElement<AttendanceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AttendanceRepository create(Ref ref) {
    return attendanceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AttendanceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AttendanceRepository>(value),
    );
  }
}

String _$attendanceRepositoryHash() =>
    r'b7d02486b6f1113ed06735816029f226b755e8d5';

/// 当前查看的月份（默认东京营业日的本月）。

@ProviderFor(AttendanceMonthController)
final attendanceMonthControllerProvider = AttendanceMonthControllerProvider._();

/// 当前查看的月份（默认东京营业日的本月）。
final class AttendanceMonthControllerProvider
    extends $NotifierProvider<AttendanceMonthController, AttendanceMonth> {
  /// 当前查看的月份（默认东京营业日的本月）。
  AttendanceMonthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceMonthControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceMonthControllerHash();

  @$internal
  @override
  AttendanceMonthController create() => AttendanceMonthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AttendanceMonth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AttendanceMonth>(value),
    );
  }
}

String _$attendanceMonthControllerHash() =>
    r'72b5e468daed197ed20be53d69ab78fe4a23f584';

/// 当前查看的月份（默认东京营业日的本月）。

abstract class _$AttendanceMonthController extends $Notifier<AttendanceMonth> {
  AttendanceMonth build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AttendanceMonth, AttendanceMonth>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AttendanceMonth, AttendanceMonth>,
              AttendanceMonth,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 当前选中的营业日（日历点选；用于当日人员与工作记录）。

@ProviderFor(AttendanceDay)
final attendanceDayProvider = AttendanceDayProvider._();

/// 当前选中的营业日（日历点选；用于当日人员与工作记录）。
final class AttendanceDayProvider
    extends $NotifierProvider<AttendanceDay, String> {
  /// 当前选中的营业日（日历点选；用于当日人员与工作记录）。
  AttendanceDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceDayHash();

  @$internal
  @override
  AttendanceDay create() => AttendanceDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$attendanceDayHash() => r'cd3870efc9a7af899b32f524a90ec2985a26af70';

/// 当前选中的营业日（日历点选；用于当日人员与工作记录）。

abstract class _$AttendanceDay extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 月内出勤。口径切换时重读（与 CC 一致：工作记录受口径影响）。

@ProviderFor(AttendanceEntries)
final attendanceEntriesProvider = AttendanceEntriesProvider._();

/// 月内出勤。口径切换时重读（与 CC 一致：工作记录受口径影响）。
final class AttendanceEntriesProvider
    extends $AsyncNotifierProvider<AttendanceEntries, List<StaffAttendance>> {
  /// 月内出勤。口径切换时重读（与 CC 一致：工作记录受口径影响）。
  AttendanceEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceEntriesHash();

  @$internal
  @override
  AttendanceEntries create() => AttendanceEntries();
}

String _$attendanceEntriesHash() => r'eed921680a26f47ea706926a48f844a6539b152d';

/// 月内出勤。口径切换时重读（与 CC 一致：工作记录受口径影响）。

abstract class _$AttendanceEntries
    extends $AsyncNotifier<List<StaffAttendance>> {
  FutureOr<List<StaffAttendance>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<StaffAttendance>>, List<StaffAttendance>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<StaffAttendance>>,
                List<StaffAttendance>
              >,
              AsyncValue<List<StaffAttendance>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 全员查阅时当日可选的人员。

@ProviderFor(attendanceRecordPeople)
final attendanceRecordPeopleProvider = AttendanceRecordPeopleFamily._();

/// 全员查阅时当日可选的人员。

final class AttendanceRecordPeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AttendancePerson>>,
          List<AttendancePerson>,
          FutureOr<List<AttendancePerson>>
        >
    with
        $FutureModifier<List<AttendancePerson>>,
        $FutureProvider<List<AttendancePerson>> {
  /// 全员查阅时当日可选的人员。
  AttendanceRecordPeopleProvider._({
    required AttendanceRecordPeopleFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'attendanceRecordPeopleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceRecordPeopleHash();

  @override
  String toString() {
    return r'attendanceRecordPeopleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<AttendancePerson>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AttendancePerson>> create(Ref ref) {
    final argument = this.argument as String;
    return attendanceRecordPeople(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AttendanceRecordPeopleProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceRecordPeopleHash() =>
    r'6e88012b585e12326b544b19081280db7358f16b';

/// 全员查阅时当日可选的人员。

final class AttendanceRecordPeopleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<AttendancePerson>>, String> {
  AttendanceRecordPeopleFamily._()
    : super(
        retry: null,
        name: r'attendanceRecordPeopleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 全员查阅时当日可选的人员。

  AttendanceRecordPeopleProvider call(String day) =>
      AttendanceRecordPeopleProvider._(argument: day, from: this);

  @override
  String toString() => r'attendanceRecordPeopleProvider';
}

/// 全员查阅时选中的人；null = 默认（本人在列表中则本人，否则第一位）。

@ProviderFor(AttendanceRecordAccount)
final attendanceRecordAccountProvider = AttendanceRecordAccountProvider._();

/// 全员查阅时选中的人；null = 默认（本人在列表中则本人，否则第一位）。
final class AttendanceRecordAccountProvider
    extends $NotifierProvider<AttendanceRecordAccount, String?> {
  /// 全员查阅时选中的人；null = 默认（本人在列表中则本人，否则第一位）。
  AttendanceRecordAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceRecordAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceRecordAccountHash();

  @$internal
  @override
  AttendanceRecordAccount create() => AttendanceRecordAccount();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$attendanceRecordAccountHash() =>
    r'9d8c1c111dec1f01d5a898b6ce6ab5196a95f098';

/// 全员查阅时选中的人；null = 默认（本人在列表中则本人，否则第一位）。

abstract class _$AttendanceRecordAccount extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(attendanceDailyRecords)
final attendanceDailyRecordsProvider = AttendanceDailyRecordsFamily._();

final class AttendanceDailyRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AttendanceDailyRecords>,
          AttendanceDailyRecords,
          FutureOr<AttendanceDailyRecords>
        >
    with
        $FutureModifier<AttendanceDailyRecords>,
        $FutureProvider<AttendanceDailyRecords> {
  AttendanceDailyRecordsProvider._({
    required AttendanceDailyRecordsFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'attendanceDailyRecordsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceDailyRecordsHash();

  @override
  String toString() {
    return r'attendanceDailyRecordsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<AttendanceDailyRecords> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AttendanceDailyRecords> create(Ref ref) {
    final argument = this.argument as (String, String);
    return attendanceDailyRecords(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is AttendanceDailyRecordsProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceDailyRecordsHash() =>
    r'8bce48e64472fbdcb79c801583d0661b56fa9596';

final class AttendanceDailyRecordsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<AttendanceDailyRecords>,
          (String, String)
        > {
  AttendanceDailyRecordsFamily._()
    : super(
        retry: null,
        name: r'attendanceDailyRecordsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AttendanceDailyRecordsProvider call(String accountId, String day) =>
      AttendanceDailyRecordsProvider._(argument: (accountId, day), from: this);

  @override
  String toString() => r'attendanceDailyRecordsProvider';
}
