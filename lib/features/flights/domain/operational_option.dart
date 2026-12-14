import "package:freezed_annotation/freezed_annotation.dart";

part "operational_option.freezed.dart";

/// 运营选项（跳伞地点 / 机型），BB `management/options/{kind}`。
@freezed
abstract class OperationalOption with _$OperationalOption {
  const factory OperationalOption({
    required String id,
    required String name,
    String? shortCode,
    required bool enabled,
    required int revision,
  }) = _OperationalOption;
}

/// 主伞（航班可分配的伞包），BB `management/flights/{id}/main-parachutes`。
@freezed
abstract class MainParachute with _$MainParachute {
  const MainParachute._();

  const factory MainParachute({
    required String id,
    required String brand,
    required bool available,
    required bool included,
    required String status,
  }) = _MainParachute;

  /// 能被选给新成员：在池中、可用、已叠好。
  bool get selectable => included && available && status == "ready";
}
