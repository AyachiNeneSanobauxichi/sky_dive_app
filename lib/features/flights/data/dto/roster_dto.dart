import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/flights/domain/index.dart";

part "roster_dto.freezed.dart";
part "roster_dto.g.dart";

/// 名单成员（BB `FlightRosterService.Member`）。
@freezed
abstract class RosterMemberDto with _$RosterMemberDto {
  const RosterMemberDto._();

  const factory RosterMemberDto({
    required String memberId,
    required String kind,
    String? bookingId,
    String? participationId,
    String? accountId,
    String? placeholderId,
    @Default("") String displayName,
    String? identity,
    @Default(true) bool boarding,
    @Default(0) double weightKg,
    @Default(0) int cameraRequired,
    String? equipmentId,
    double? height,
    int? gender,
    String? groupName,
    bool? paid,
    String? fsId,
    String? fsParticipationId,
    String? nickname,
    @JsonKey(name: "avatarURL") String? avatarUrl,
  }) = _RosterMemberDto;

  factory RosterMemberDto.fromJson(Map<String, dynamic> json) =>
      _$RosterMemberDtoFromJson(json);

  RosterMember toEntity() => RosterMember(
    memberId: memberId,
    kind: RosterMemberKind.fromCode(kind),
    bookingId: bookingId,
    participationId: participationId,
    accountId: accountId,
    placeholderId: placeholderId,
    displayName: displayName,
    identity: identity,
    boarding: boarding,
    weightKg: weightKg,
    cameraRequired: cameraRequired,
    equipmentId: equipmentId,
    height: height,
    gender: gender,
    groupName: groupName,
    paid: paid,
    fsId: fsId,
    fsParticipationId: fsParticipationId,
    nickname: nickname,
    avatarUrl: avatarUrl,
  );
}

@freezed
abstract class TandemPairDto with _$TandemPairDto {
  const TandemPairDto._();

  const factory TandemPairDto({
    required String visitorMemberId,
    required String instructorMemberId,
  }) = _TandemPairDto;

  factory TandemPairDto.fromJson(Map<String, dynamic> json) =>
      _$TandemPairDtoFromJson(json);

  factory TandemPairDto.fromEntity(TandemPair p) => TandemPairDto(
    visitorMemberId: p.visitorMemberId,
    instructorMemberId: p.instructorMemberId,
  );

  TandemPair toEntity() => TandemPair(
    visitorMemberId: visitorMemberId,
    instructorMemberId: instructorMemberId,
  );
}

@freezed
abstract class CameraPairDto with _$CameraPairDto {
  const CameraPairDto._();

  const factory CameraPairDto({
    required String visitorMemberId,
    required String cameraMemberId,
  }) = _CameraPairDto;

  factory CameraPairDto.fromJson(Map<String, dynamic> json) =>
      _$CameraPairDtoFromJson(json);

  factory CameraPairDto.fromEntity(CameraPair p) => CameraPairDto(
    visitorMemberId: p.visitorMemberId,
    cameraMemberId: p.cameraMemberId,
  );

  CameraPair toEntity() => CameraPair(
    visitorMemberId: visitorMemberId,
    cameraMemberId: cameraMemberId,
  );
}

@freezed
abstract class RosterValidationDto with _$RosterValidationDto {
  const factory RosterValidationDto({
    @Default(0) int boardingCount,
    @Default(0) double loadKg,
    @Default(0) int pilotCount,
    @Default(<String>[]) List<String> issues,
  }) = _RosterValidationDto;

  factory RosterValidationDto.fromJson(Map<String, dynamic> json) =>
      _$RosterValidationDtoFromJson(json);
}

@freezed
abstract class RosterTeamDto with _$RosterTeamDto {
  const factory RosterTeamDto({
    required String id,
    required int number,
    @Default(<String>[]) List<String> memberIds,
  }) = _RosterTeamDto;

  factory RosterTeamDto.fromJson(Map<String, dynamic> json) =>
      _$RosterTeamDtoFromJson(json);
}

/// 名单（BB `FlightRosterService.Roster`）。
@freezed
abstract class RosterDto with _$RosterDto {
  const RosterDto._();

  const factory RosterDto({
    required String flightId,
    required int revision,
    required String phase,
    @Default(<RosterMemberDto>[]) List<RosterMemberDto> members,
    @Default(<TandemPairDto>[]) List<TandemPairDto> tandemPairs,
    @Default(<CameraPairDto>[]) List<CameraPairDto> cameraPairs,
    required RosterValidationDto validation,
    @Default(false) bool refundReviewRequired,
    List<RosterTeamDto>? teams,
  }) = _RosterDto;

  factory RosterDto.fromJson(Map<String, dynamic> json) =>
      _$RosterDtoFromJson(json);

  Roster toEntity() => Roster(
    flightId: flightId,
    revision: revision,
    phase: FlightPhase.fromCode(phase),
    members: members.map((m) => m.toEntity()).toList(growable: false),
    tandemPairs: tandemPairs.map((p) => p.toEntity()).toList(growable: false),
    cameraPairs: cameraPairs.map((p) => p.toEntity()).toList(growable: false),
    validation: RosterValidation(
      boardingCount: validation.boardingCount,
      loadKg: validation.loadKg,
      pilotCount: validation.pilotCount,
      issues: validation.issues,
    ),
    refundReviewRequired: refundReviewRequired,
    teams: (teams ?? const <RosterTeamDto>[])
        .map(
          (t) => RosterTeam(id: t.id, number: t.number, memberIds: t.memberIds),
        )
        .toList(growable: false),
  );
}

/// 名单写入时的成员（BB `MemberForm`）。
@freezed
abstract class MemberInputDto with _$MemberInputDto {
  const MemberInputDto._();

  const factory MemberInputDto({
    required String memberId,
    required String kind,
    String? bookingId,
    String? accountId,
    String? placeholderId,
    String? identity,
    required bool boarding,
    required double weightKg,
    String? equipmentId,
    String? fsId,
    String? fsParticipationId,
  }) = _MemberInputDto;

  factory MemberInputDto.fromJson(Map<String, dynamic> json) =>
      _$MemberInputDtoFromJson(json);

  /// 已在名单上的成员原样回写（只改身份 / 伞包时用 [identity] / [equipmentId] 覆盖）。
  factory MemberInputDto.fromMember(RosterMember m) => MemberInputDto(
    memberId: m.memberId,
    kind: m.kind.code,
    bookingId: m.bookingId,
    accountId: m.accountId,
    placeholderId: m.placeholderId,
    identity: m.identity,
    boarding: m.boarding,
    weightKg: m.weightKg,
    equipmentId: m.equipmentId,
    fsId: m.fsId,
    fsParticipationId: m.fsParticipationId,
  );
}

/// 整份名单写入（BB `RosterForm`）。名单是整体覆盖写，配对原样带回。
@freezed
abstract class RosterFormDto with _$RosterFormDto {
  const factory RosterFormDto({
    required String requestId,
    required int revision,
    required List<MemberInputDto> members,
    required List<TandemPairDto> tandemPairs,
    required List<CameraPairDto> cameraPairs,
  }) = _RosterFormDto;

  factory RosterFormDto.fromJson(Map<String, dynamic> json) =>
      _$RosterFormDtoFromJson(json);
}

@freezed
abstract class TeamFormDto with _$TeamFormDto {
  const factory TeamFormDto({
    required String requestId,
    required int revision,
    required List<String> memberIds,
  }) = _TeamFormDto;

  factory TeamFormDto.fromJson(Map<String, dynamic> json) =>
      _$TeamFormDtoFromJson(json);
}

@freezed
abstract class PhaseFormDto with _$PhaseFormDto {
  const factory PhaseFormDto({
    required String requestId,
    required int revision,
    required String phase,
    String? reason,
  }) = _PhaseFormDto;

  factory PhaseFormDto.fromJson(Map<String, dynamic> json) =>
      _$PhaseFormDtoFromJson(json);
}
