import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/auth/domain/staff_identity.dart";
import "package:sky_dive/features/auth/domain/staff_session.dart";

part "operator_mode.freezed.dart";

/// 本人的统计口径与管理模式（BB `management/statistics/mode`）。
///
/// 它决定两件事（对齐 CC `OperationalSession`）：
/// - 列表的统计口径（[corrected]）：切换后各业务页要重新拉数；
/// - 删除动作的种类（见 [DeletionPolicy]）：管理模式下是"删除 flag5"，否则是"取消 flag4"。
@freezed
abstract class OperatorMode with _$OperatorMode {
  const factory OperatorMode({
    required bool corrected,
    required bool managementEnabled,
    required bool managementAvailable,
  }) = _OperatorMode;
}

/// 删除方式。`flag` 是提交给 BB 的 `deletionFlag`，物理删除不带 flag。
enum DeletionMode {
  /// 取消（flag 4）：普通员工的撤销，记录保留。
  cancel(4),

  /// 删除（flag 5）：管理模式下的删除，记录保留但不再计入业务。
  delete(5),

  /// 物理删除：仅超级管理员、管理模式 + 修正口径下可用。
  physical(null);

  const DeletionMode(this.flag);

  final int? flag;

  bool get isPhysical => this == physical;
}

/// 删除动作所在的业务范围，不同范围的可用方式不同（对齐 CC `AppDeletionScope`）。
enum DeletionScope { standard, cancellation, flight, location }

/// 某条记录上可用的删除方式：左滑的普通方式 + 右滑的物理删除。
class DeletionOptions {
  const DeletionOptions({this.ordinary, this.physical = false});

  static const DeletionOptions none = DeletionOptions();

  final DeletionMode? ordinary;
  final bool physical;

  bool get isEmpty => ordinary == null && !physical;
}

/// 删除方式的判定（逐条对齐 CC `ServiceDeleteSwipeModifier`）。
///
/// 删除种类由**身份 + 本人管理模式**决定，不由模块权限决定——模块权限（`delete`）
/// 只决定"能不能删"（[enabled]）。模式没加载出来之前一律不给删除，
/// 免得在错误的口径下提交一个错误种类的删除。
abstract final class DeletionPolicy {
  static DeletionOptions resolve({
    required StaffSession session,
    required OperatorMode? mode,
    required DeletionScope scope,
    required bool enabled,
  }) {
    if (!enabled || mode == null) return DeletionOptions.none;
    final account = session.account;
    final superAdmin = account.isSuperAdministrator;
    final administrator =
        superAdmin || account.identities.contains(StaffIdentity.administrator);
    final operatorAllowed =
        administrator || account.identities.contains(StaffIdentity.employee);
    final managed = mode.managementEnabled
        ? DeletionMode.delete
        : DeletionMode.cancel;

    final DeletionMode? ordinary = switch (scope) {
      DeletionScope.standard =>
        mode.managementEnabled
            ? DeletionMode.delete
            : account.identities.isNotEmpty
            ? DeletionMode.cancel
            : null,
      DeletionScope.location =>
        superAdmin && mode.managementEnabled ? DeletionMode.physical : null,
      DeletionScope.flight ||
      DeletionScope.cancellation => operatorAllowed ? managed : null,
    };
    final physical =
        scope == DeletionScope.flight &&
        mode.corrected &&
        mode.managementEnabled &&
        superAdmin;
    return DeletionOptions(ordinary: ordinary, physical: physical);
  }
}
