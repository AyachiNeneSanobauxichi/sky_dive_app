import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/flights/domain/index.dart";

part "pool_dto.freezed.dart";
part "pool_dto.g.dart";

/// 当天可上航班的员工（BB `FlightRosterService.Employee`）。
@freezed
abstract class FlightStaffDto with _$FlightStaffDto {
  const FlightStaffDto._();

  const factory FlightStaffDto({
    required String accountId,
    @Default("") String displayName,
    @Default(<String>[]) List<String> identities,
    @Default(false) bool checkedIn,
    double? height,
    double? weight,
    int? gender,
    String? nickname,
    @JsonKey(name: "avatarURL") String? avatarUrl,
  }) = _FlightStaffDto;

  factory FlightStaffDto.fromJson(Map<String, dynamic> json) =>
      _$FlightStaffDtoFromJson(json);

  FlightStaff toEntity() => FlightStaff(
    accountId: accountId,
    displayName: displayName,
    identities: identities,
    checkedIn: checkedIn,
    height: height,
    weight: weight,
    gender: gender,
    nickname: nickname,
    avatarUrl: avatarUrl,
  );
}

/// 游客的当天参与记录（BB `VisitorParticipationService.Participation`）。
@freezed
abstract class VisitorParticipationDto with _$VisitorParticipationDto {
  const VisitorParticipationDto._();

  const factory VisitorParticipationDto({
    required String participationId,
    required String bookingId,
    @Default("") String customerName,
    double? weight,
    @Default(false) bool paid,
    String? paymentConfirmedAt,
    @Default("") String state,
    String? admittedAt,
    @Default(false) bool documentsConfirmed,
    @Default(0) int cameraRequired,
  }) = _VisitorParticipationDto;

  factory VisitorParticipationDto.fromJson(Map<String, dynamic> json) =>
      _$VisitorParticipationDtoFromJson(json);

  /// 到场不等于可排航班：须付款确认、签署完成、已放行（对齐 CC `canEnterFlightPool`）。
  bool get canEnterPool =>
      state == "READY" &&
      paid &&
      paymentConfirmedAt != null &&
      documentsConfirmed &&
      admittedAt != null;

  PoolGuest toEntity() => PoolGuest(
    id: participationId,
    kind: RosterMemberKind.visitor,
    bookingId: bookingId,
    name: customerName,
    weightKg: weight,
    cameraRequired: cameraRequired,
    paid: paid,
  );
}

/// 会员当天参与（BB `FsParticipationService.Participation`）。
@freezed
abstract class MemberParticipationDto with _$MemberParticipationDto {
  const MemberParticipationDto._();

  const factory MemberParticipationDto({
    required String id,
    required String memberId,
    @Default("") String registrationType,
    @Default("") String name,
    double? weightKg,
    String? nickname,
  }) = _MemberParticipationDto;

  factory MemberParticipationDto.fromJson(Map<String, dynamic> json) =>
      _$MemberParticipationDtoFromJson(json);

  PoolGuest toEntity() {
    final nick = nickname?.trim() ?? "";
    return PoolGuest(
      id: id,
      kind: RosterMemberKind.fromCode(registrationType),
      fsId: memberId,
      name: nick.isEmpty ? name : nick,
      weightKg: weightKg,
      cameraRequired: 0,
    );
  }
}

/// BB 的分页包装 `{items, page, size, total}`。
class PageDto<T> {
  const PageDto({
    required this.items,
    required this.page,
    required this.size,
    required this.total,
  });

  factory PageDto.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) item,
  ) => PageDto<T>(
    items: (json["items"] as List<dynamic>? ?? const <dynamic>[])
        .map((e) => item(e as Map<String, dynamic>))
        .toList(growable: false),
    page: (json["page"] as num?)?.toInt() ?? 0,
    size: (json["size"] as num?)?.toInt() ?? 0,
    total: (json["total"] as num?)?.toInt() ?? 0,
  );

  final List<T> items;
  final int page;
  final int size;
  final int total;
}
