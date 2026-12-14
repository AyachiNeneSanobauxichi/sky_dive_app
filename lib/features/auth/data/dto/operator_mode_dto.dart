import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "operator_mode_dto.freezed.dart";
part "operator_mode_dto.g.dart";

/// `GET management/statistics/mode` 响应 `data`。
@freezed
abstract class OperatorModeDto with _$OperatorModeDto {
  const OperatorModeDto._();

  const factory OperatorModeDto({
    @Default(false) bool corrected,
    @Default(false) bool managementEnabled,
    @Default(false) bool managementAvailable,
  }) = _OperatorModeDto;

  factory OperatorModeDto.fromJson(Map<String, dynamic> json) =>
      _$OperatorModeDtoFromJson(json);

  OperatorMode toEntity() => OperatorMode(
    corrected: corrected,
    managementEnabled: managementEnabled,
    managementAvailable: managementAvailable,
  );
}
