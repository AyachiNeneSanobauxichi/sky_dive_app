import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/flights/data/dto/index.dart";
import "package:sky_dive/features/flights/data/flights_remote_data_source.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 航班仓库：DTO → 实体，异常 → [Failure]。
///
/// 所有写操作都带 `requestId`（幂等）与 `revision`（乐观锁）：
/// 名单是多人同时在改的东西，版本对不上时 BB 拒绝并返回冲突，界面重新拉取即可。
class FlightsRepository {
  const FlightsRepository(this._source);

  final FlightsRemoteDataSource _source;

  Future<List<Flight>> flights({required String from, required String to}) =>
      _guard(() async {
        final list = await _source.flights(from: from, to: to);
        return list
            .map(
              (e) => FlightDto.fromJson(e as Map<String, dynamic>).toEntity(),
            )
            .toList(growable: false);
      });

  Future<Flight> flight(String id) => _guard(
    () async => FlightDto.fromJson(await _source.flight(id)).toEntity(),
  );

  /// 新建（[flightId] 为 null）或修改航班。[requestId] 由调用方持有：
  /// 同一次编辑的重试要复用同一个号。
  Future<Flight> saveFlight({
    String? flightId,
    required FlightDraft draft,
    required String requestId,
  }) => _guard(() async {
    final body = FlightFormDto.fromDraft(draft, requestId);
    final json = flightId == null
        ? await _source.createFlight(body)
        : await _source.updateFlight(flightId, body);
    return FlightDto.fromJson(json).toEntity();
  });

  Future<void> deleteFlight(Flight flight, DeletionMode mode) => _guard(
    () =>
        _source.deleteFlight(flight.flightId, _mutation(flight.revision, mode)),
  );

  Future<List<OperationalOption>> options(String kind) => _guard(() async {
    final list = await _source.options(kind);
    return list
        .map(
          (e) => OperationalOptionDto.fromJson(
            e as Map<String, dynamic>,
          ).toEntity(),
        )
        .toList(growable: false);
  });

  Future<Roster> roster(String flightId) => _guard(
    () async => RosterDto.fromJson(await _source.roster(flightId)).toEntity(),
  );

  /// 整份覆盖写名单。[members] 是写入后的完整成员列表。
  Future<Roster> saveRoster({
    required Roster roster,
    required List<MemberInputDto> members,
    required String requestId,
  }) => _guard(() async {
    final json = await _source.saveRoster(
      roster.flightId,
      RosterFormDto(
        requestId: requestId,
        revision: roster.revision,
        members: members,
        tandemPairs: roster.tandemPairs
            .map(TandemPairDto.fromEntity)
            .toList(growable: false),
        cameraPairs: roster.cameraPairs
            .map(CameraPairDto.fromEntity)
            .toList(growable: false),
      ),
    );
    return RosterDto.fromJson(json).toEntity();
  });

  Future<Roster> formTeam({
    required Roster roster,
    required List<String> memberIds,
    required String requestId,
  }) => _guard(() async {
    final json = await _source.formTeam(
      roster.flightId,
      TeamFormDto(
        requestId: requestId,
        revision: roster.revision,
        memberIds: memberIds,
      ),
    );
    return RosterDto.fromJson(json).toEntity();
  });

  Future<Roster> dissolveTeam(Roster roster, RosterTeam team) =>
      _guard(() async {
        final json = await _source.dissolveTeam(
          roster.flightId,
          team.id,
          MutationDto(requestId: newRequestId(), revision: roster.revision),
        );
        return RosterDto.fromJson(json).toEntity();
      });

  Future<Roster> deleteMember(
    Roster roster,
    RosterMember member,
    DeletionMode mode,
  ) => _guard(() async {
    final json = await _source.deleteMember(
      roster.flightId,
      member.memberId,
      _mutation(roster.revision, mode),
    );
    return RosterDto.fromJson(json).toEntity();
  });

  Future<Roster> transition(Roster roster, FlightPhase phase) =>
      _guard(() async {
        final json = await _source.transition(
          roster.flightId,
          PhaseFormDto(
            requestId: newRequestId(),
            revision: roster.revision,
            phase: phase.code,
          ),
        );
        return RosterDto.fromJson(json).toEntity();
      });

  Future<Roster> reopen(Roster roster) => _guard(() async {
    final json = await _source.reopen(
      roster.flightId,
      MutationDto(requestId: newRequestId(), revision: roster.revision),
    );
    return RosterDto.fromJson(json).toEntity();
  });

  Future<List<FlightStaff>> flightStaff(String day) => _guard(() async {
    final list = await _source.flightStaff(day);
    return list
        .map(
          (e) => FlightStaffDto.fromJson(e as Map<String, dynamic>).toEntity(),
        )
        .toList(growable: false);
  });

  Future<List<MainParachute>> mainParachutes(String flightId) => _guard(
    () async {
      final list = await _source.mainParachutes(flightId);
      return list
          .map(
            (e) =>
                MainParachuteDto.fromJson(e as Map<String, dynamic>).toEntity(),
          )
          .toList(growable: false);
    },
  );

  /// 当天准备池里的顾客与会员（逐页读完）。顾客只收已付款、已签署、已放行、有体重的。
  Future<List<PoolGuest>> poolGuests(String day) => _guard(() async {
    final visitors = await _readAll(
      (page) => _source.visitorParticipations(
        day: day,
        page: page,
        size: PoolRules.pageSize,
      ),
      VisitorParticipationDto.fromJson,
    );
    final members = await _readAll(
      (page) => _source.memberParticipations(
        day: day,
        page: page,
        size: PoolRules.pageSize,
      ),
      MemberParticipationDto.fromJson,
    );
    return <PoolGuest>[
      ...visitors.where((v) => v.canEnterPool).map((v) => v.toEntity()),
      ...members.map((m) => m.toEntity()),
    ];
  });

  /// 逐页读到底。上限防止服务端分页异常时死循环。
  Future<List<T>> _readAll<T>(
    Future<Map<String, dynamic>> Function(int page) fetch,
    T Function(Map<String, dynamic>) item,
  ) async {
    final all = <T>[];
    for (var page = 0; page < _maxPages; page++) {
      final result = PageDto<T>.fromJson(await fetch(page), item);
      all.addAll(result.items);
      if (result.items.isEmpty || all.length >= result.total) break;
    }
    return all;
  }

  MutationDto _mutation(int revision, DeletionMode mode) => MutationDto(
    requestId: newRequestId(),
    revision: revision,
    physical: mode.isPhysical,
    deletionFlag: mode.flag,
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

const int _maxPages = 1000;
