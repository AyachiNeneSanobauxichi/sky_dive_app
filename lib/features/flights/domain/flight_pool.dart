import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/flights/domain/roster.dart";

part "flight_pool.freezed.dart";

/// 当天可上航班的员工（BB `management/flight-staff`）。
@freezed
abstract class FlightStaff with _$FlightStaff {
  const FlightStaff._();

  const factory FlightStaff({
    required String accountId,
    required String displayName,
    required List<String> identities,

    /// 当天是否已打卡。未打卡的员工不能上航班（超级管理员身份除外）。
    required bool checkedIn,
    double? height,
    double? weight,
    int? gender,
    String? nickname,
    String? avatarUrl,
  }) = _FlightStaff;

  String get preferredName {
    final nick = nickname?.trim() ?? "";
    return nick.isEmpty ? displayName : nick;
  }
}

/// 准备池里的一位顾客（游客预约）或会员（独立跳伞员 / 学生）。
@freezed
abstract class PoolGuest with _$PoolGuest {
  const PoolGuest._();

  const factory PoolGuest({
    /// 游客为参与记录 id，会员为逐轮参与 id。
    required String id,
    required RosterMemberKind kind,
    String? bookingId,

    /// 会员 id（独立跳伞员 / 学生）。
    String? fsId,
    required String name,
    double? weightKg,
    required int cameraRequired,
    bool? paid,
  }) = _PoolGuest;

  /// 没有有效体重不能登机：载重是服务端的硬条件。
  bool get hasWeight => (weightKg ?? 0) > 0;
}

/// 准备池：员工 + 顾客 / 会员。
@freezed
abstract class FlightPool with _$FlightPool {
  const factory FlightPool({
    required List<PoolGuest> guests,
    required List<FlightStaff> staff,
  }) = _FlightPool;
}

/// 往名单里加人的一次选择。
///
/// 新成员的名单 id 由选择方生成并在重试间保持不变：提交用同一个请求号重试时，
/// 内容必须逐字相同，服务端才会按幂等处理而不是判为冲突。
@freezed
abstract class PoolSelection with _$PoolSelection {
  const factory PoolSelection({
    required List<PoolGuest> guests,
    required List<StaffAssignment> staff,

    /// 顾客 id / 员工账号 id → 新成员的名单 id。
    required Map<String, String> memberIds,

    /// 每张占位卡的名单 id。
    required List<String> placeholderIds,
  }) = _PoolSelection;
}

/// 一位员工的登机安排：身份、登机 / 地勤、本班体重。
@freezed
abstract class StaffAssignment with _$StaffAssignment {
  const factory StaffAssignment({
    required FlightStaff staff,
    required String identity,
    required bool boarding,
    required double weightKg,
  }) = _StaffAssignment;
}

/// 员工体重的有效范围（与 BB 一致）。
abstract final class PoolRules {
  static const double maxWeightKg = 500;
  static const int pageSize = 100;
}
