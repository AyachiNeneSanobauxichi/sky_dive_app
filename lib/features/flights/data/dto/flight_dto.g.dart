// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FlightDto _$FlightDtoFromJson(Map<String, dynamic> json) => _FlightDto(
  flightId: json['flightId'] as String,
  flightNumber: (json['flightNumber'] as num).toInt(),
  businessDate: json['businessDate'] as String,
  baseName: json['baseName'] as String? ?? "",
  aircraftName: json['aircraftName'] as String? ?? "",
  baseId: json['baseId'] as String,
  aircraftId: json['aircraftId'] as String,
  movementAt: json['movementAt'] as String?,
  departureAt: json['departureAt'] as String?,
  expectedReturnAt: json['expectedReturnAt'] as String?,
  flightHeight: (json['flightHeight'] as num?)?.toInt() ?? 0,
  maximumPeople: (json['maximumPeople'] as num?)?.toInt() ?? 0,
  maximumLoadKg: (json['maximumLoadKg'] as num?)?.toDouble() ?? 0,
  requiredPilots: (json['requiredPilots'] as num?)?.toInt() ?? 1,
  includesPilotWeight: json['includesPilotWeight'] as bool? ?? true,
  includesEquipmentWeight: json['includesEquipmentWeight'] as bool? ?? true,
  equipmentWeightKg: (json['equipmentWeightKg'] as num?)?.toDouble() ?? 0,
  phase: json['phase'] as String,
  cancellationStatus: (json['cancellationStatus'] as num?)?.toInt() ?? 0,
  revision: (json['revision'] as num).toInt(),
);

Map<String, dynamic> _$FlightDtoToJson(_FlightDto instance) =>
    <String, dynamic>{
      'flightId': instance.flightId,
      'flightNumber': instance.flightNumber,
      'businessDate': instance.businessDate,
      'baseName': instance.baseName,
      'aircraftName': instance.aircraftName,
      'baseId': instance.baseId,
      'aircraftId': instance.aircraftId,
      'movementAt': instance.movementAt,
      'departureAt': instance.departureAt,
      'expectedReturnAt': instance.expectedReturnAt,
      'flightHeight': instance.flightHeight,
      'maximumPeople': instance.maximumPeople,
      'maximumLoadKg': instance.maximumLoadKg,
      'requiredPilots': instance.requiredPilots,
      'includesPilotWeight': instance.includesPilotWeight,
      'includesEquipmentWeight': instance.includesEquipmentWeight,
      'equipmentWeightKg': instance.equipmentWeightKg,
      'phase': instance.phase,
      'cancellationStatus': instance.cancellationStatus,
      'revision': instance.revision,
    };

_FlightFormDto _$FlightFormDtoFromJson(Map<String, dynamic> json) =>
    _FlightFormDto(
      requestId: json['requestId'] as String,
      businessDate: json['businessDate'] as String,
      baseId: json['baseId'] as String,
      aircraftId: json['aircraftId'] as String,
      movementAt: json['movementAt'] as String,
      departureAt: json['departureAt'] as String,
      expectedReturnAt: json['expectedReturnAt'] as String,
      flightHeight: (json['flightHeight'] as num).toInt(),
      maximumPeople: (json['maximumPeople'] as num).toInt(),
      maximumLoadKg: (json['maximumLoadKg'] as num).toDouble(),
      requiredPilots: (json['requiredPilots'] as num).toInt(),
      includesPilotWeight: json['includesPilotWeight'] as bool,
      includesEquipmentWeight: json['includesEquipmentWeight'] as bool,
      equipmentWeightKg: (json['equipmentWeightKg'] as num).toDouble(),
      revision: (json['revision'] as num).toInt(),
    );

Map<String, dynamic> _$FlightFormDtoToJson(_FlightFormDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'businessDate': instance.businessDate,
      'baseId': instance.baseId,
      'aircraftId': instance.aircraftId,
      'movementAt': instance.movementAt,
      'departureAt': instance.departureAt,
      'expectedReturnAt': instance.expectedReturnAt,
      'flightHeight': instance.flightHeight,
      'maximumPeople': instance.maximumPeople,
      'maximumLoadKg': instance.maximumLoadKg,
      'requiredPilots': instance.requiredPilots,
      'includesPilotWeight': instance.includesPilotWeight,
      'includesEquipmentWeight': instance.includesEquipmentWeight,
      'equipmentWeightKg': instance.equipmentWeightKg,
      'revision': instance.revision,
    };

_MutationDto _$MutationDtoFromJson(Map<String, dynamic> json) => _MutationDto(
  requestId: json['requestId'] as String,
  revision: (json['revision'] as num).toInt(),
  physical: json['physical'] as bool? ?? false,
  deletionFlag: (json['deletionFlag'] as num?)?.toInt(),
);

Map<String, dynamic> _$MutationDtoToJson(_MutationDto instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'revision': instance.revision,
      'physical': instance.physical,
      'deletionFlag': instance.deletionFlag,
    };

_OperationalOptionDto _$OperationalOptionDtoFromJson(
  Map<String, dynamic> json,
) => _OperationalOptionDto(
  optionId: json['optionId'] as String,
  name: json['name'] as String,
  shortCode: json['shortCode'] as String?,
  enabled: json['enabled'] as bool? ?? true,
  revision: (json['revision'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$OperationalOptionDtoToJson(
  _OperationalOptionDto instance,
) => <String, dynamic>{
  'optionId': instance.optionId,
  'name': instance.name,
  'shortCode': instance.shortCode,
  'enabled': instance.enabled,
  'revision': instance.revision,
};

_MainParachuteDto _$MainParachuteDtoFromJson(Map<String, dynamic> json) =>
    _MainParachuteDto(
      id: json['id'] as String,
      brand: json['brand'] as String? ?? "",
      available: json['available'] as bool? ?? false,
      included: json['included'] as bool? ?? false,
      status: json['status'] as String? ?? "",
    );

Map<String, dynamic> _$MainParachuteDtoToJson(_MainParachuteDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'available': instance.available,
      'included': instance.included,
      'status': instance.status,
    };
