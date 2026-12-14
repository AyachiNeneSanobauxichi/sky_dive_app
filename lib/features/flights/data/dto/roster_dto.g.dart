// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RosterMemberDto _$RosterMemberDtoFromJson(Map<String, dynamic> json) =>
    _RosterMemberDto(
      memberId: json['memberId'] as String,
      kind: json['kind'] as String,
      bookingId: json['bookingId'] as String?,
      participationId: json['participationId'] as String?,
      accountId: json['accountId'] as String?,
      placeholderId: json['placeholderId'] as String?,
      displayName: json['displayName'] as String? ?? "",
      identity: json['identity'] as String?,
      boarding: json['boarding'] as bool? ?? true,
      weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0,
      cameraRequired: (json['cameraRequired'] as num?)?.toInt() ?? 0,
      equipmentId: json['equipmentId'] as String?,
      height: (json['height'] as num?)?.toDouble(),
      gender: (json['gender'] as num?)?.toInt(),
      groupName: json['groupName'] as String?,
      paid: json['paid'] as bool?,
      fsId: json['fsId'] as String?,
      fsParticipationId: json['fsParticipationId'] as String?,
      nickname: json['nickname'] as String?,
      avatarUrl: json['avatarURL'] as String?,
    );

Map<String, dynamic> _$RosterMemberDtoToJson(_RosterMemberDto instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'kind': instance.kind,
      'bookingId': instance.bookingId,
      'participationId': instance.participationId,
      'accountId': instance.accountId,
      'placeholderId': instance.placeholderId,
      'displayName': instance.displayName,
      'identity': instance.identity,
      'boarding': instance.boarding,
      'weightKg': instance.weightKg,
      'cameraRequired': instance.cameraRequired,
      'equipmentId': instance.equipmentId,
      'height': instance.height,
      'gender': instance.gender,
      'groupName': instance.groupName,
      'paid': instance.paid,
      'fsId': instance.fsId,
      'fsParticipationId': instance.fsParticipationId,
      'nickname': instance.nickname,
      'avatarURL': instance.avatarUrl,
    };

_TandemPairDto _$TandemPairDtoFromJson(Map<String, dynamic> json) =>
    _TandemPairDto(
      visitorMemberId: json['visitorMemberId'] as String,
      instructorMemberId: json['instructorMemberId'] as String,
    );

Map<String, dynamic> _$TandemPairDtoToJson(_TandemPairDto instance) =>
    <String, dynamic>{
      'visitorMemberId': instance.visitorMemberId,
      'instructorMemberId': instance.instructorMemberId,
    };

_CameraPairDto _$CameraPairDtoFromJson(Map<String, dynamic> json) =>
    _CameraPairDto(
      visitorMemberId: json['visitorMemberId'] as String,
      cameraMemberId: json['cameraMemberId'] as String,
    );

Map<String, dynamic> _$CameraPairDtoToJson(_CameraPairDto instance) =>
    <String, dynamic>{
      'visitorMemberId': instance.visitorMemberId,
      'cameraMemberId': instance.cameraMemberId,
    };

_RosterValidationDto _$RosterValidationDtoFromJson(Map<String, dynamic> json) =>
    _RosterValidationDto(
      boardingCount: (json['boardingCount'] as num?)?.toInt() ?? 0,
      loadKg: (json['loadKg'] as num?)?.toDouble() ?? 0,
      pilotCount: (json['pilotCount'] as num?)?.toInt() ?? 0,
      issues:
          (json['issues'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$RosterValidationDtoToJson(
  _RosterValidationDto instance,
) => <String, dynamic>{
  'boardingCount': instance.boardingCount,
  'loadKg': instance.loadKg,
  'pilotCount': instance.pilotCount,
  'issues': instance.issues,
};

_RosterTeamDto _$RosterTeamDtoFromJson(Map<String, dynamic> json) =>
    _RosterTeamDto(
      id: json['id'] as String,
      number: (json['number'] as num).toInt(),
      memberIds:
          (json['memberIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$RosterTeamDtoToJson(_RosterTeamDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'memberIds': instance.memberIds,
    };

_RosterDto _$RosterDtoFromJson(Map<String, dynamic> json) => _RosterDto(
  flightId: json['flightId'] as String,
  revision: (json['revision'] as num).toInt(),
  phase: json['phase'] as String,
  members:
      (json['members'] as List<dynamic>?)
          ?.map((e) => RosterMemberDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RosterMemberDto>[],
  tandemPairs:
      (json['tandemPairs'] as List<dynamic>?)
          ?.map((e) => TandemPairDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TandemPairDto>[],
  cameraPairs:
      (json['cameraPairs'] as List<dynamic>?)
          ?.map((e) => CameraPairDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CameraPairDto>[],
  validation: RosterValidationDto.fromJson(
    json['validation'] as Map<String, dynamic>,
  ),
  refundReviewRequired: json['refundReviewRequired'] as bool? ?? false,
  teams: (json['teams'] as List<dynamic>?)
      ?.map((e) => RosterTeamDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RosterDtoToJson(_RosterDto instance) =>
    <String, dynamic>{
      'flightId': instance.flightId,
      'revision': instance.revision,
      'phase': instance.phase,
      'members': instance.members,
      'tandemPairs': instance.tandemPairs,
      'cameraPairs': instance.cameraPairs,
      'validation': instance.validation,
      'refundReviewRequired': instance.refundReviewRequired,
      'teams': instance.teams,
    };

_MemberInputDto _$MemberInputDtoFromJson(Map<String, dynamic> json) =>
    _MemberInputDto(
      memberId: json['memberId'] as String,
      kind: json['kind'] as String,
      bookingId: json['bookingId'] as String?,
      accountId: json['accountId'] as String?,
      placeholderId: json['placeholderId'] as String?,
      identity: json['identity'] as String?,
      boarding: json['boarding'] as bool,
      weightKg: (json['weightKg'] as num).toDouble(),
      equipmentId: json['equipmentId'] as String?,
      fsId: json['fsId'] as String?,
      fsParticipationId: json['fsParticipationId'] as String?,
    );

Map<String, dynamic> _$MemberInputDtoToJson(_MemberInputDto instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'kind': instance.kind,
      'bookingId': instance.bookingId,
      'accountId': instance.accountId,
      'placeholderId': instance.placeholderId,
      'identity': instance.identity,
      'boarding': instance.boarding,
      'weightKg': instance.weightKg,
      'equipmentId': instance.equipmentId,
      'fsId': instance.fsId,
      'fsParticipationId': instance.fsParticipationId,
    };

_RosterFormDto _$RosterFormDtoFromJson(Map<String, dynamic> json) =>
    _RosterFormDto(
      requestId: json['requestId'] as String,
      revision: (json['revision'] as num).toInt(),
      members: (json['members'] as List<dynamic>)
          .map((e) => MemberInputDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      tandemPairs: (json['tandemPairs'] as List<dynamic>)
          .map((e) => TandemPairDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      cameraPairs: (json['cameraPairs'] as List<dynamic>)
          .map((e) => CameraPairDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RosterFormDtoToJson(_RosterFormDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'members': instance.members,
      'tandemPairs': instance.tandemPairs,
      'cameraPairs': instance.cameraPairs,
    };

_TeamFormDto _$TeamFormDtoFromJson(Map<String, dynamic> json) => _TeamFormDto(
  requestId: json['requestId'] as String,
  revision: (json['revision'] as num).toInt(),
  memberIds: (json['memberIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$TeamFormDtoToJson(_TeamFormDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'memberIds': instance.memberIds,
    };

_PhaseFormDto _$PhaseFormDtoFromJson(Map<String, dynamic> json) =>
    _PhaseFormDto(
      requestId: json['requestId'] as String,
      revision: (json['revision'] as num).toInt(),
      phase: json['phase'] as String,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$PhaseFormDtoToJson(_PhaseFormDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'phase': instance.phase,
      'reason': instance.reason,
    };
