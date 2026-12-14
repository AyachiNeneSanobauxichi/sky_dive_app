// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SlotDto _$SlotDtoFromJson(Map<String, dynamic> json) => _SlotDto(
  loadId: (json['loadId'] as num).toInt(),
  planeNo: json['planeNo'] as String? ?? "",
  startAt: json['startAt'] as String,
  endAt: json['endAt'] as String,
  capacity: (json['capacity'] as num?)?.toInt() ?? 0,
  cameraCapacity: (json['cameraCapacity'] as num?)?.toInt() ?? 0,
  status: (json['status'] as num?)?.toInt() ?? 1,
  pricingDayType: (json['pricingDayType'] as num?)?.toInt() ?? 1,
  revision: (json['revision'] as num).toInt(),
  bookedPeople: (json['bookedPeople'] as num?)?.toInt() ?? 0,
  bookedCamera: (json['bookedCamera'] as num?)?.toInt() ?? 0,
  baseId: json['baseId'] as String?,
  aircraftId: json['aircraftId'] as String?,
  baseName: json['baseName'] as String?,
  aircraftName: json['aircraftName'] as String?,
);

Map<String, dynamic> _$SlotDtoToJson(_SlotDto instance) => <String, dynamic>{
  'loadId': instance.loadId,
  'planeNo': instance.planeNo,
  'startAt': instance.startAt,
  'endAt': instance.endAt,
  'capacity': instance.capacity,
  'cameraCapacity': instance.cameraCapacity,
  'status': instance.status,
  'pricingDayType': instance.pricingDayType,
  'revision': instance.revision,
  'bookedPeople': instance.bookedPeople,
  'bookedCamera': instance.bookedCamera,
  'baseId': instance.baseId,
  'aircraftId': instance.aircraftId,
  'baseName': instance.baseName,
  'aircraftName': instance.aircraftName,
};

_SlotFormDto _$SlotFormDtoFromJson(Map<String, dynamic> json) => _SlotFormDto(
  requestId: json['requestId'] as String,
  planeNo: json['planeNo'] as String,
  startAt: json['startAt'] as String,
  endAt: json['endAt'] as String,
  capacity: (json['capacity'] as num).toInt(),
  cameraCapacity: (json['cameraCapacity'] as num).toInt(),
  status: (json['status'] as num).toInt(),
  pricingDayType: (json['pricingDayType'] as num).toInt(),
  revision: (json['revision'] as num).toInt(),
  baseId: json['baseId'] as String?,
  aircraftId: json['aircraftId'] as String?,
);

Map<String, dynamic> _$SlotFormDtoToJson(_SlotFormDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'planeNo': instance.planeNo,
      'startAt': instance.startAt,
      'endAt': instance.endAt,
      'capacity': instance.capacity,
      'cameraCapacity': instance.cameraCapacity,
      'status': instance.status,
      'pricingDayType': instance.pricingDayType,
      'revision': instance.revision,
      'baseId': instance.baseId,
      'aircraftId': instance.aircraftId,
    };

_SlotDeleteDto _$SlotDeleteDtoFromJson(Map<String, dynamic> json) =>
    _SlotDeleteDto(
      requestId: json['requestId'] as String,
      revision: (json['revision'] as num).toInt(),
      previewToken: json['previewToken'] as String,
      physical: json['physical'] as bool,
      deletionFlag: (json['deletionFlag'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SlotDeleteDtoToJson(_SlotDeleteDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'previewToken': instance.previewToken,
      'physical': instance.physical,
      'deletionFlag': instance.deletionFlag,
    };

_BookingSummaryDto _$BookingSummaryDtoFromJson(Map<String, dynamic> json) =>
    _BookingSummaryDto(
      bookingId: json['bookingId'] as String,
      loadId: (json['loadId'] as num?)?.toInt() ?? 0,
      planeNo: json['planeNo'] as String? ?? "",
      customerName: json['customerName'] as String? ?? "",
      birthday: json['birthday'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      weight: (json['weight'] as num?)?.toDouble(),
      bookingStatus: (json['bookingStatus'] as num?)?.toInt() ?? 0,
      changeCount: (json['changeCount'] as num?)?.toInt() ?? 0,
      cameraCount: (json['cameraCount'] as num?)?.toInt() ?? 0,
      groupId: json['groupId'] as String? ?? "",
      groupName: json['groupName'] as String?,
      section: json['section'] as String? ?? "CUSTOMERS",
      revision: (json['revision'] as num).toInt(),
      startAt: json['startAt'] as String,
      endAt: json['endAt'] as String,
    );

Map<String, dynamic> _$BookingSummaryDtoToJson(_BookingSummaryDto instance) =>
    <String, dynamic>{
      'bookingId': instance.bookingId,
      'loadId': instance.loadId,
      'planeNo': instance.planeNo,
      'customerName': instance.customerName,
      'birthday': instance.birthday,
      'email': instance.email,
      'phone': instance.phone,
      'weight': instance.weight,
      'bookingStatus': instance.bookingStatus,
      'changeCount': instance.changeCount,
      'cameraCount': instance.cameraCount,
      'groupId': instance.groupId,
      'groupName': instance.groupName,
      'section': instance.section,
      'revision': instance.revision,
      'startAt': instance.startAt,
      'endAt': instance.endAt,
    };

_ReserverInfoDto _$ReserverInfoDtoFromJson(Map<String, dynamic> json) =>
    _ReserverInfoDto(
      course: (json['course'] as num?)?.toInt() ?? 1,
      cameraNumber: (json['cameraNumber'] as num?)?.toInt() ?? 0,
      userName: json['userName'] as String? ?? "",
      userNameKana: json['userNameKana'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      gender: (json['gender'] as num?)?.toInt(),
      birthDate: json['birthDate'] as String?,
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      bloodType: json['bloodType'] as String?,
      postalCode: json['postalCode'] as String?,
      address: json['address'] as String?,
      emergencyContactName: json['emergencyContactName'] as String?,
      emergencyContactPhone: json['emergencyContactPhone'] as String?,
      emergencyContactRelationship:
          (json['emergencyContactRelationship'] as num?)?.toInt(),
      emergencyContactAddress: json['emergencyContactAddress'] as String?,
      transport: (json['transport'] as num?)?.toInt(),
      otherDisease: json['otherDisease'] as String?,
    );

Map<String, dynamic> _$ReserverInfoDtoToJson(_ReserverInfoDto instance) =>
    <String, dynamic>{
      'course': instance.course,
      'cameraNumber': instance.cameraNumber,
      'userName': instance.userName,
      'userNameKana': instance.userNameKana,
      'phone': instance.phone,
      'email': instance.email,
      'gender': instance.gender,
      'birthDate': instance.birthDate,
      'height': instance.height,
      'weight': instance.weight,
      'bloodType': instance.bloodType,
      'postalCode': instance.postalCode,
      'address': instance.address,
      'emergencyContactName': instance.emergencyContactName,
      'emergencyContactPhone': instance.emergencyContactPhone,
      'emergencyContactRelationship': instance.emergencyContactRelationship,
      'emergencyContactAddress': instance.emergencyContactAddress,
      'transport': instance.transport,
      'otherDisease': instance.otherDisease,
    };

_BookingDetailsDto _$BookingDetailsDtoFromJson(Map<String, dynamic> json) =>
    _BookingDetailsDto(
      booking: BookingSummaryDto.fromJson(
        json['booking'] as Map<String, dynamic>,
      ),
      info: ReserverInfoDto.fromJson(json['info'] as Map<String, dynamic>),
      billingAmount: (json['billingAmount'] as num?)?.toInt(),
      depositAmount: (json['depositAmount'] as num?)?.toInt(),
      depositStatus: (json['depositStatus'] as num?)?.toInt(),
      cancelDisabled: json['cancelDisabled'] as bool? ?? false,
    );

Map<String, dynamic> _$BookingDetailsDtoToJson(_BookingDetailsDto instance) =>
    <String, dynamic>{
      'booking': instance.booking,
      'info': instance.info,
      'billingAmount': instance.billingAmount,
      'depositAmount': instance.depositAmount,
      'depositStatus': instance.depositStatus,
      'cancelDisabled': instance.cancelDisabled,
    };

_BookingEditDto _$BookingEditDtoFromJson(Map<String, dynamic> json) =>
    _BookingEditDto(
      requestId: json['requestId'] as String,
      revision: (json['revision'] as num).toInt(),
      loadId: (json['loadId'] as num).toInt(),
      info: ReserverInfoDto.fromJson(json['info'] as Map<String, dynamic>),
      changeCount: (json['changeCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BookingEditDtoToJson(_BookingEditDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'loadId': instance.loadId,
      'info': instance.info,
      'changeCount': ?instance.changeCount,
    };

_OverdueBookingDto _$OverdueBookingDtoFromJson(Map<String, dynamic> json) =>
    _OverdueBookingDto(
      bookingId: json['bookingId'] as String,
      customerName: json['customerName'] as String? ?? "",
      phone: json['phone'] as String?,
      planeNo: json['planeNo'] as String? ?? "",
      revision: (json['revision'] as num).toInt(),
      startAt: json['startAt'] as String,
    );

Map<String, dynamic> _$OverdueBookingDtoToJson(_OverdueBookingDto instance) =>
    <String, dynamic>{
      'bookingId': instance.bookingId,
      'customerName': instance.customerName,
      'phone': instance.phone,
      'planeNo': instance.planeNo,
      'revision': instance.revision,
      'startAt': instance.startAt,
    };

_SlotDeletionPreviewDto _$SlotDeletionPreviewDtoFromJson(
  Map<String, dynamic> json,
) => _SlotDeletionPreviewDto(
  slot: SlotDto.fromJson(json['slot'] as Map<String, dynamic>),
  members:
      (json['members'] as List<dynamic>?)
          ?.map(
            (e) => SlotDeletionMemberDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SlotDeletionMemberDto>[],
  token: json['token'] as String,
  mode: json['mode'] as String? ?? "",
  status: (json['status'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$SlotDeletionPreviewDtoToJson(
  _SlotDeletionPreviewDto instance,
) => <String, dynamic>{
  'slot': instance.slot,
  'members': instance.members,
  'token': instance.token,
  'mode': instance.mode,
  'status': instance.status,
};

_SlotDeletionMemberDto _$SlotDeletionMemberDtoFromJson(
  Map<String, dynamic> json,
) => _SlotDeletionMemberDto(
  bookingId: json['bookingId'] as String,
  customerName: json['customerName'] as String? ?? "",
);

Map<String, dynamic> _$SlotDeletionMemberDtoToJson(
  _SlotDeletionMemberDto instance,
) => <String, dynamic>{
  'bookingId': instance.bookingId,
  'customerName': instance.customerName,
};
