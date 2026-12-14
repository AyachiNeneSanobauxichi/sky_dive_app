import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/flights/domain/flight.dart";

part "roster.freezed.dart";

/// 名单成员类型（BB `kind`）。
enum RosterMemberKind {
  visitor("VISITOR"),
  staff("STAFF"),
  placeholder("PLACEHOLDER"),
  funJump("FUNJUMP"),
  school("SCHOOL");

  const RosterMemberKind(this.code);

  final String code;

  static RosterMemberKind fromCode(String code) => values.firstWhere(
    (k) => k.code == code.toUpperCase(),
    orElse: () => staff,
  );
}

/// 名单上的一个人（或一张占位卡）。
@freezed
abstract class RosterMember with _$RosterMember {
  const RosterMember._();

  const factory RosterMember({
    required String memberId,
    required RosterMemberKind kind,
    String? bookingId,
    String? participationId,
    String? accountId,
    String? placeholderId,
    required String displayName,

    /// 本航班身份（员工）。
    String? identity,

    /// 登机 / 地勤。
    required bool boarding,
    required double weightKg,
    required int cameraRequired,
    String? equipmentId,
    double? height,

    /// 1 男 / 2 女 / 3 其他。
    int? gender,
    String? groupName,
    bool? paid,
    String? fsId,
    String? fsParticipationId,
    String? nickname,
    String? avatarUrl,
  }) = _RosterMember;

  String get preferredName {
    final nick = nickname?.trim() ?? "";
    return nick.isEmpty ? displayName : nick;
  }

  bool get isPlaceholder => kind == RosterMemberKind.placeholder;
}

@freezed
abstract class TandemPair with _$TandemPair {
  const factory TandemPair({
    required String visitorMemberId,
    required String instructorMemberId,
  }) = _TandemPair;
}

@freezed
abstract class CameraPair with _$CameraPair {
  const factory CameraPair({
    required String visitorMemberId,
    required String cameraMemberId,
  }) = _CameraPair;
}

/// 服务端对名单的裁决：登机人数、载重、飞行员数与未满足的起飞条件。
@freezed
abstract class RosterValidation with _$RosterValidation {
  const factory RosterValidation({
    required int boardingCount,
    required double loadKg,
    required int pilotCount,
    required List<String> issues,
  }) = _RosterValidation;
}

/// 普通小组（编号用于固定颜色与字母名 A / B / …）。
@freezed
abstract class RosterTeam with _$RosterTeam {
  const factory RosterTeam({
    required String id,
    required int number,
    required List<String> memberIds,
  }) = _RosterTeam;
}

/// 航班名单（BB `management/flights/{id}/roster`）。
@freezed
abstract class Roster with _$Roster {
  const Roster._();

  const factory Roster({
    required String flightId,
    required int revision,
    required FlightPhase phase,
    required List<RosterMember> members,
    required List<TandemPair> tandemPairs,
    required List<CameraPair> cameraPairs,
    required RosterValidation validation,

    /// 未执飞后顾客退回准备池，已缴费用需前台人工确认退还。
    required bool refundReviewRequired,
    required List<RosterTeam> teams,
  }) = _Roster;

  List<RosterMember> get boardingMembers =>
      members.where((m) => m.boarding).toList(growable: false);

  List<RosterMember> get groundMembers =>
      members.where((m) => !m.boarding).toList(growable: false);

  /// 成员所在的小组编号：先看普通小组，再看双人伞配对（含配对的摄像）。
  /// 两者都没有返回 null（对齐 CC `teamIndex`）。
  int? teamNumberOf(RosterMember member) {
    for (final team in teams) {
      if (team.memberIds.contains(member.memberId)) return team.number;
    }
    for (var i = 0; i < tandemPairs.length; i++) {
      final pair = tandemPairs[i];
      final isCamera = cameraPairs.any(
        (c) =>
            c.visitorMemberId == pair.visitorMemberId &&
            c.cameraMemberId == member.memberId,
      );
      if (member.memberId == pair.visitorMemberId ||
          member.memberId == pair.instructorMemberId ||
          isCamera) {
        return i + 1;
      }
    }
    return null;
  }

  RosterTeam? teamOf(RosterMember member) {
    for (final team in teams) {
      if (team.memberIds.contains(member.memberId)) return team;
    }
    return null;
  }

  /// 展示顺序：按小组聚在一起（无组的在后），组内顾客在前，再按名字。
  List<RosterMember> ordered(Iterable<RosterMember> source) {
    final list = source.toList();
    int team(RosterMember m) => teamNumberOf(m) ?? _noTeam;
    list.sort((a, b) {
      final byTeam = team(a).compareTo(team(b));
      if (byTeam != 0) return byTeam;
      if (a.kind != b.kind) {
        if (a.kind == RosterMemberKind.visitor) return -1;
        if (b.kind == RosterMemberKind.visitor) return 1;
      }
      return a.preferredName.compareTo(b.preferredName);
    });
    return list;
  }

  /// 航班卡上的人数分布。
  int countKind(RosterMemberKind kind) =>
      members.where((m) => m.kind == kind).length;

  int countIdentity(Set<String> identities) => members
      .where((m) => m.identity != null && identities.contains(m.identity))
      .length;
}

const int _noTeam = 1 << 30;

/// 小组编号 → 字母名（1 → A、26 → Z、27 → AA）。
String teamName(int number) {
  var value = number;
  final buffer = StringBuffer();
  while (value > 0) {
    value -= 1;
    buffer.write(String.fromCharCode(_letterA + value % _alphabet));
    value ~/= _alphabet;
  }
  return buffer.toString().split("").reversed.join();
}

const int _letterA = 65;
const int _alphabet = 26;

/// 起飞条件问题码 → 含义（对齐 CC `issueTitle`）。认不出的码统一归"服务器复核"。
enum RosterIssue {
  load,
  pilot,
  tandem,
  camera,
  mainParachute,
  other;

  static RosterIssue fromCode(String code) => switch (code) {
    "FL002" => load,
    "FL004" => pilot,
    "FL005" => tandem,
    "FL006" => camera,
    "FL012" => mainParachute,
    _ => other,
  };
}
