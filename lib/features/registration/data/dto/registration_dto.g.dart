// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParticipationDto _$ParticipationDtoFromJson(Map<String, dynamic> json) =>
    _ParticipationDto(
      participationId: json['participationId'] as String,
      bookingId: json['bookingId'] as String,
      businessDate: json['businessDate'] as String,
      customerName: json['customerName'] as String,
      weight: json['weight'] as num?,
      arrivedAt: json['arrivedAt'] as String,
      paid: json['paid'] as bool,
      paymentConfirmedAt: json['paymentConfirmedAt'] as String?,
      state: json['state'] as String,
      revision: (json['revision'] as num).toInt(),
      admittedAt: json['admittedAt'] as String?,
      documentsConfirmed: json['documentsConfirmed'] as bool,
      cameraRequired: (json['cameraRequired'] as num?)?.toInt() ?? 0,
      confirmedWeightKg: json['confirmedWeightKg'] as num?,
      weightConfirmedAt: json['weightConfirmedAt'] as String?,
    );

Map<String, dynamic> _$ParticipationDtoToJson(_ParticipationDto instance) =>
    <String, dynamic>{
      'participationId': instance.participationId,
      'bookingId': instance.bookingId,
      'businessDate': instance.businessDate,
      'customerName': instance.customerName,
      'weight': instance.weight,
      'arrivedAt': instance.arrivedAt,
      'paid': instance.paid,
      'paymentConfirmedAt': instance.paymentConfirmedAt,
      'state': instance.state,
      'revision': instance.revision,
      'admittedAt': instance.admittedAt,
      'documentsConfirmed': instance.documentsConfirmed,
      'cameraRequired': instance.cameraRequired,
      'confirmedWeightKg': instance.confirmedWeightKg,
      'weightConfirmedAt': instance.weightConfirmedAt,
    };

_CheckinTermsDto _$CheckinTermsDtoFromJson(Map<String, dynamic> json) =>
    _CheckinTermsDto(
      locale: json['locale'] as String,
      version: json['version'] as String,
      documents:
          (json['documents'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      revision: (json['revision'] as num).toInt(),
    );

Map<String, dynamic> _$CheckinTermsDtoToJson(_CheckinTermsDto instance) =>
    <String, dynamic>{
      'locale': instance.locale,
      'version': instance.version,
      'documents': instance.documents,
      'revision': instance.revision,
    };

_GiftSettlementDto _$GiftSettlementDtoFromJson(Map<String, dynamic> json) =>
    _GiftSettlementDto(
      valid: json['valid'] as bool,
      reason: json['reason'] as String?,
      orderAt: json['orderAt'] as String,
      faceAmount: json['faceAmount'] as num,
      deductedAmount: json['deductedAmount'] as num,
      grossAmount: json['grossAmount'] as num,
      payableAmount: json['payableAmount'] as num,
    );

Map<String, dynamic> _$GiftSettlementDtoToJson(_GiftSettlementDto instance) =>
    <String, dynamic>{
      'valid': instance.valid,
      'reason': instance.reason,
      'orderAt': instance.orderAt,
      'faceAmount': instance.faceAmount,
      'deductedAmount': instance.deductedAmount,
      'grossAmount': instance.grossAmount,
      'payableAmount': instance.payableAmount,
    };
