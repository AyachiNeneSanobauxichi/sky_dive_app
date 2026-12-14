import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "flight_dto.freezed.dart";
part "flight_dto.g.dart";

/// `management/flights` 的航班（BB `FlightManagementService.Flight`）。
@freezed
abstract class FlightDto with _$FlightDto {
  const FlightDto._();

  const factory FlightDto({
    required String flightId,
    required int flightNumber,
    required String businessDate,
    @Default("") String baseName,
    @Default("") String aircraftName,
    required String baseId,
    required String aircraftId,
    String? movementAt,
    String? departureAt,
    String? expectedReturnAt,
    @Default(0) int flightHeight,
    @Default(0) int maximumPeople,
    @Default(0) double maximumLoadKg,
    @Default(1) int requiredPilots,
    @Default(true) bool includesPilotWeight,
    @Default(true) bool includesEquipmentWeight,
    @Default(0) double equipmentWeightKg,
    required String phase,
    @Default(0) int cancellationStatus,
    required int revision,
  }) = _FlightDto;

  factory FlightDto.fromJson(Map<String, dynamic> json) =>
      _$FlightDtoFromJson(json);

  Flight toEntity() => Flight(
    flightId: flightId,
    flightNumber: flightNumber,
    businessDate: businessDate,
    baseId: baseId,
    baseName: baseName,
    aircraftId: aircraftId,
    aircraftName: aircraftName,
    movementAt: BusinessTime.parse(movementAt),
    departureAt: BusinessTime.parse(departureAt),
    expectedReturnAt: BusinessTime.parse(expectedReturnAt),
    flightHeight: flightHeight,
    maximumPeople: maximumPeople,
    maximumLoadKg: maximumLoadKg,
    requiredPilots: requiredPilots,
    includesPilotWeight: includesPilotWeight,
    includesEquipmentWeight: includesEquipmentWeight,
    equipmentWeightKg: equipmentWeightKg,
    phase: FlightPhase.fromCode(phase),
    cancellationStatus: cancellationStatus,
    revision: revision,
  );
}

/// 新建 / 修改航班请求体（BB `FlightManagementService.Form`）。
@freezed
abstract class FlightFormDto with _$FlightFormDto {
  const FlightFormDto._();

  const factory FlightFormDto({
    required String requestId,
    required String businessDate,
    required String baseId,
    required String aircraftId,
    required String movementAt,
    required String departureAt,
    required String expectedReturnAt,
    required int flightHeight,
    required int maximumPeople,
    required double maximumLoadKg,
    required int requiredPilots,
    required bool includesPilotWeight,
    required bool includesEquipmentWeight,
    required double equipmentWeightKg,
    required int revision,
  }) = _FlightFormDto;

  factory FlightFormDto.fromJson(Map<String, dynamic> json) =>
      _$FlightFormDtoFromJson(json);

  factory FlightFormDto.fromDraft(FlightDraft d, String requestId) =>
      FlightFormDto(
        requestId: requestId,
        businessDate: d.businessDate,
        baseId: d.baseId,
        aircraftId: d.aircraftId,
        movementAt: BusinessTime.toIso(d.movementAt),
        departureAt: BusinessTime.toIso(d.departureAt),
        expectedReturnAt: BusinessTime.toIso(d.expectedReturnAt),
        flightHeight: d.flightHeight,
        maximumPeople: d.maximumPeople,
        maximumLoadKg: d.maximumLoadKg,
        requiredPilots: d.requiredPilots,
        includesPilotWeight: d.includesPilotWeight,
        includesEquipmentWeight: d.includesEquipmentWeight,
        equipmentWeightKg: d.equipmentWeightKg,
        revision: d.revision,
      );
}

/// 删除 / 解散 / 重开等带版本的变更请求（BB `Mutation`）。
@freezed
abstract class MutationDto with _$MutationDto {
  const factory MutationDto({
    required String requestId,
    required int revision,
    @Default(false) bool physical,
    int? deletionFlag,
  }) = _MutationDto;

  factory MutationDto.fromJson(Map<String, dynamic> json) =>
      _$MutationDtoFromJson(json);
}

/// 运营选项（地点 / 机型）。
@freezed
abstract class OperationalOptionDto with _$OperationalOptionDto {
  const OperationalOptionDto._();

  const factory OperationalOptionDto({
    required String optionId,
    required String name,
    String? shortCode,
    @Default(true) bool enabled,
    @Default(0) int revision,
  }) = _OperationalOptionDto;

  factory OperationalOptionDto.fromJson(Map<String, dynamic> json) =>
      _$OperationalOptionDtoFromJson(json);

  OperationalOption toEntity() => OperationalOption(
    id: optionId,
    name: name,
    shortCode: shortCode,
    enabled: enabled,
    revision: revision,
  );
}

/// 航班可用主伞（BB `MainParachuteService.Item`，只取选择需要的字段）。
@freezed
abstract class MainParachuteDto with _$MainParachuteDto {
  const MainParachuteDto._();

  const factory MainParachuteDto({
    required String id,
    @Default("") String brand,
    @Default(false) bool available,
    @Default(false) bool included,
    @Default("") String status,
  }) = _MainParachuteDto;

  factory MainParachuteDto.fromJson(Map<String, dynamic> json) =>
      _$MainParachuteDtoFromJson(json);

  MainParachute toEntity() => MainParachute(
    id: id,
    brand: brand,
    available: available,
    included: included,
    status: status,
  );
}
