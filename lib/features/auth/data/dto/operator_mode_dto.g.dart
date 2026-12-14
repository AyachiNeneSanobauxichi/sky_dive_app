// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operator_mode_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OperatorModeDto _$OperatorModeDtoFromJson(Map<String, dynamic> json) =>
    _OperatorModeDto(
      corrected: json['corrected'] as bool? ?? false,
      managementEnabled: json['managementEnabled'] as bool? ?? false,
      managementAvailable: json['managementAvailable'] as bool? ?? false,
    );

Map<String, dynamic> _$OperatorModeDtoToJson(_OperatorModeDto instance) =>
    <String, dynamic>{
      'corrected': instance.corrected,
      'managementEnabled': instance.managementEnabled,
      'managementAvailable': instance.managementAvailable,
    };
