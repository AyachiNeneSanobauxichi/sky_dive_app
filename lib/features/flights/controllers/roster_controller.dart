import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/flights_controller.dart";
import "package:sky_dive/features/flights/data/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "roster_controller.freezed.dart";
part "roster_controller.g.dart";

/// 名单页的数据：航班 + 名单 + （可编辑时）当天员工与可用主伞。
@freezed
abstract class RosterView with _$RosterView {
  const factory RosterView({
    required Flight flight,
    required Roster roster,

    /// 员工的可选身份来自这里（名单成员只带了当前身份）。
    required List<FlightStaff> staff,
    required List<MainParachute> parachutes,
  }) = _RosterView;
}

/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
/// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
/// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。
@riverpod
class RosterController extends _$RosterController {
  /// 组队的请求号与它对应的选择指纹：同一批人重试复用同一个号。
  String? _teamRequestId;
  String? _teamFingerprint;

  @override
  Future<RosterView> build(String flightId) async {
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    final repo = ref.read(flightsRepositoryProvider);
    final results = await Future.wait<Object>(<Future<Object>>[
      repo.flight(flightId),
      repo.roster(flightId),
    ]);
    final flight = results[0] as Flight;
    final roster = results[1] as Roster;
    final session = ref.read(authControllerProvider).value?.sessionOrNull;
    final canModify = session?.allows("flights", "modify") ?? false;

    var staff = const <FlightStaff>[];
    var parachutes = const <MainParachute>[];
    if (roster.phase != FlightPhase.completed && canModify) {
      final extra = await Future.wait<Object>(<Future<Object>>[
        repo.flightStaff(flight.businessDate),
        repo.mainParachutes(flightId),
      ]);
      staff = extra[0] as List<FlightStaff>;
      parachutes = extra[1] as List<MainParachute>;
    }
    return RosterView(
      flight: flight,
      roster: roster,
      staff: staff,
      parachutes: parachutes,
    );
  }

  FlightsRepository get _repo => ref.read(flightsRepositoryProvider);

  RosterView get _view => state.requireValue;

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// 执行一个写操作：成功用返回的名单替换；失败重新拉取后把错误抛给页面。
  Future<void> _mutate(Future<Roster> Function(Roster roster) run) async {
    final view = _view;
    try {
      final next = await run(view.roster);
      state = AsyncData(view.copyWith(roster: next));
      // 航班卡上的人数 / 载重也要跟着变。
      ref.invalidate(flightBoardControllerProvider);
    } on Object {
      ref.invalidateSelf();
      rethrow;
    }
  }

  /// 改员工的本航班身份或伞包。名单是整体写，其他成员原样带回。
  Future<void> updateMember(
    RosterMember member, {
    String? identity,
    String? equipmentId,
    bool clearEquipment = false,
  }) => _mutate((roster) {
    final members = <MemberInputDto>[
      for (final m in roster.members)
        m.memberId == member.memberId
            ? MemberInputDto.fromMember(m).copyWith(
                identity: identity ?? m.identity,
                equipmentId: clearEquipment
                    ? null
                    : (equipmentId ?? m.equipmentId),
              )
            : MemberInputDto.fromMember(m),
    ];
    return _repo.saveRoster(
      roster: roster,
      members: members,
      requestId: newRequestId(),
    );
  });

  /// 把选中的登机人员组成一个小组。
  Future<void> formTeam(Set<String> memberIds) => _mutate((roster) {
    final ids = memberIds.toList()..sort();
    final fingerprint = "${roster.revision}|${ids.join("|")}";
    if (fingerprint != _teamFingerprint) {
      _teamFingerprint = fingerprint;
      _teamRequestId = newRequestId();
    }
    return _repo.formTeam(
      roster: roster,
      memberIds: ids,
      requestId: _teamRequestId!,
    );
  });

  Future<void> dissolveTeam(RosterTeam team) =>
      _mutate((roster) => _repo.dissolveTeam(roster, team));

  Future<void> removeMember(RosterMember member, DeletionMode mode) =>
      _mutate((roster) => _repo.deleteMember(roster, member, mode));

  /// 已执行 ↔ 未执行（对齐 CC `markExecution`）：
  /// 已完成的重开；否则按 计划 → 登机 → 空中 → 完成 逐步推进到完成。
  Future<void> toggleExecution() => _mutate((roster) async {
    if (roster.phase == FlightPhase.completed) return _repo.reopen(roster);
    var current = roster;
    for (final phase in _executionSteps) {
      if (phase.index <= current.phase.index) continue;
      current = await _repo.transition(current, phase);
    }
    return current;
  });

  /// 往名单里加人（准备池选择的结果）。新成员的 id 来自 [PoolSelection]，重试不变。
  Future<void> addMembers(PoolSelection selection, String requestId) =>
      _mutate((roster) {
        final members = <MemberInputDto>[
          ...roster.members.map(MemberInputDto.fromMember),
          for (final guest in selection.guests)
            MemberInputDto(
              memberId: selection.memberIds[guest.id]!,
              kind: guest.kind.code,
              bookingId: guest.bookingId,
              boarding: true,
              weightKg: guest.weightKg ?? 0,
              fsId: guest.fsId,
              fsParticipationId: guest.fsId == null ? null : guest.id,
            ),
          for (final a in selection.staff)
            MemberInputDto(
              memberId: selection.memberIds[a.staff.accountId]!,
              kind: RosterMemberKind.staff.code,
              accountId: a.staff.accountId,
              identity: a.identity,
              boarding: a.boarding,
              weightKg: a.weightKg,
            ),
          for (final id in selection.placeholderIds)
            MemberInputDto(
              memberId: id,
              kind: RosterMemberKind.placeholder.code,
              boarding: true,
              weightKg: 0,
            ),
        ];
        return _repo.saveRoster(
          roster: roster,
          members: members,
          requestId: requestId,
        );
      });
}

const List<FlightPhase> _executionSteps = <FlightPhase>[
  FlightPhase.boarding,
  FlightPhase.airborne,
  FlightPhase.completed,
];

/// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。
@riverpod
Future<FlightPool> flightPool(Ref ref, String flightId) async {
  final view = await ref.watch(rosterControllerProvider(flightId).future);
  final repo = ref.read(flightsRepositoryProvider);
  final day = view.flight.businessDate;
  final results = await Future.wait<Object>(<Future<Object>>[
    repo.poolGuests(day),
    repo.flightStaff(day),
  ]);
  return FlightPool(
    guests: results[0] as List<PoolGuest>,
    staff: results[1] as List<FlightStaff>,
  );
}
