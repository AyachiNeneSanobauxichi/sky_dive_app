// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FlightStaffDto _$FlightStaffDtoFromJson(Map<String, dynamic> json) =>
    _FlightStaffDto(
      accountId: json['accountId'] as String,
      displayName: json['displayName'] as String? ?? "",
      identities:
          (json['identities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      checkedIn: json['checkedIn'] as bool? ?? false,
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      gender: (json['gender'] as num?)?.toInt(),
      nickname: json['nickname'] as String?,
      avatarUrl: json['avatarURL'] as String?,
    );

Map<String, dynamic> _$FlightStaffDtoToJson(_FlightStaffDto instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'displayName': instance.displayName,
      'identities': instance.identities,
      'checkedIn': instance.checkedIn,
      'height': instance.height,
      'weight': instance.weight,
      'gender': instance.gender,
      'nickname': instance.nickname,
      'avatarURL': instance.avatarUrl,
    };

_VisitorParticipationDto _$VisitorParticipationDtoFromJson(
  Map<String, dynamic> json,
) => _VisitorParticipationDto(
  participationId: json['participationId'] as String,
  bookingId: json['bookingId'] as String,
  customerName: json['customerName'] as String? ?? "",
  weight: (json['weight'] as num?)?.toDouble(),
  paid: json['paid'] as bool? ?? false,
  paymentConfirmedAt: json['paymentConfirmedAt'] as String?,
  state: json['state'] as String? ?? "",
  admittedAt: json['admittedAt'] as String?,
  documentsConfirmed: json['documentsConfirmed'] as bool? ?? false,
  cameraRequired: (json['cameraRequired'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$VisitorParticipationDtoToJson(
  _VisitorParticipationDto instance,
) => <String, dynamic>{
  'participationId': instance.participationId,
  'bookingId': instance.bookingId,
  'customerName': instance.customerName,
  'weight': instance.weight,
  'paid': instance.paid,
  'paymentConfirmedAt': instance.paymentConfirmedAt,
  'state': instance.state,
  'admittedAt': instance.admittedAt,
  'documentsConfirmed': instance.documentsConfirmed,
  'cameraRequired': instance.cameraRequired,
};

_MemberParticipationDto _$MemberParticipationDtoFromJson(
  Map<String, dynamic> json,
) => _MemberParticipationDto(
  id: json['id'] as String,
  memberId: json['memberId'] as String,
  registrationType: json['registrationType'] as String? ?? "",
  name: json['name'] as String? ?? "",
  weightKg: (json['weightKg'] as num?)?.toDouble(),
  nickname: json['nickname'] as String?,
);

Map<String, dynamic> _$MemberParticipationDtoToJson(
  _MemberParticipationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'memberId': instance.memberId,
  'registrationType': instance.registrationType,
  'name': instance.name,
  'weightKg': instance.weightKg,
  'nickname': instance.nickname,
};
