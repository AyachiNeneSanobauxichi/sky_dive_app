import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/attendance/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 出勤接口（BB `management/attendance*`）。
class AttendanceRepository {
  const AttendanceRepository(this._client);

  final DioClient _client;

  static const String _base = "management/attendance";

  /// 一个月内的出勤（全员查阅时含他人，否则服务端只返回本人）。
  Future<List<StaffAttendance>> month(AttendanceMonth m) => _guard(
    () => readAllPages<StaffAttendance>(
      (page) => _client.get<Map<String, dynamic>>(
        _base,
        query: <String, dynamic>{
          "from": BusinessTime.keyOf(m.first),
          "to": BusinessTime.keyOf(m.last),
          "page": page,
          "size": defaultPageSize,
        },
      ),
      _attendance,
    ),
  );

  Future<void> setPlan({
    required String accountId,
    required String day,
    required bool planned,
    required int revision,
  }) => _guard(() async {
    await _client.put<dynamic>(
      "$_base/$accountId/$day",
      data: <String, dynamic>{
        "requestId": newRequestId(),
        "planned": planned,
        "revision": revision,
      },
    );
  });

  Future<void> checkIn(String requestId) => _guard(() async {
    await _client.post<dynamic>(
      "$_base/check-in",
      data: <String, dynamic>{"requestId": requestId},
    );
  });

  Future<List<AttendancePerson>> people(String day) => _guard(() async {
    final rows = await _client.get<List<dynamic>>(
      "$_base/daily-records/people",
      query: <String, dynamic>{"day": day},
    );
    return rows
        .cast<Map<String, dynamic>>()
        .map(
          (j) => AttendancePerson(
            accountId: j["accountId"] as String,
            displayName: j["displayName"] as String? ?? "",
          ),
        )
        .toList();
  });

  /// 某人某日的工作数量，按身份合并（保持服务端顺序）。
  /// 响应的人、日期或单位不符时按异常处理，避免把别人的数据显示出来。
  Future<AttendanceDailyRecords> records(
    String accountId,
    String day,
  ) => _guard(() async {
    final j = await _client.get<Map<String, dynamic>>(
      "$_base/daily-records",
      query: <String, dynamic>{"accountId": accountId, "day": day},
    );
    final counts = (j["counts"] as List<dynamic>).cast<Map<String, dynamic>>();
    if (j["accountId"] != accountId ||
        j["businessDate"] != day ||
        counts.any(
          (c) =>
              (c["count"] as num) < 0 ||
              !AttendanceRules.units.contains(c["unit"]),
        )) {
      throw const Failure.unknown();
    }
    final merged = <String, int>{};
    for (final c in counts) {
      final identity = c["identity"] as String;
      merged[identity] = (merged[identity] ?? 0) + (c["count"] as num).toInt();
    }
    return AttendanceDailyRecords(
      accountId: accountId,
      businessDate: day,
      quantities: <AttendanceQuantity>[
        for (final e in merged.entries)
          AttendanceQuantity(identity: e.key, count: e.value),
      ],
    );
  });

  StaffAttendance _attendance(Map<String, dynamic> j) => StaffAttendance(
    id: j["attendanceId"] as String,
    accountId: j["accountId"] as String,
    displayName: j["displayName"] as String? ?? "",
    businessDate: j["businessDate"] as String,
    planned: j["planned"] as bool? ?? false,
    checkedInAt: BusinessTime.parse(j["checkedInAt"] as String?),
    revision: (j["revision"] as num?)?.toInt() ?? 0,
  );

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AppException catch (e) {
      throw e.toFailure();
    } on Failure {
      rethrow;
    } on TypeError {
      throw const Failure.unknown();
    }
  }
}
