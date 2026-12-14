import "package:flutter/material.dart";
import "app_colors.dart";

/// 业务状态色的主题扩展。
///
/// [ColorScheme] 只有 error 一个语义状态色，而运营业务里"成功 / 警示"和名单编组底色
/// 都是有实义的（航班进行中 = success、客人 = success、学员 = warning…）。
/// 业务层禁止直接引 [SkyColors]，所以经由本扩展按明暗模式取色：
/// `Theme.of(context).extension<SkyStatusColors>()!` 或 `context.statusColors`。
@immutable
class SkyStatusColors extends ThemeExtension<SkyStatusColors> {
  const SkyStatusColors({
    required this.success,
    required this.warning,
    required this.teamSurfaces,
  });

  static const SkyStatusColors light = SkyStatusColors(
    success: SkyColors.success,
    warning: SkyColors.warning,
    teamSurfaces: SkyColors.teamSurfaces,
  );

  static const SkyStatusColors dark = SkyStatusColors(
    success: SkyColors.darkSuccess,
    warning: SkyColors.darkWarning,
    teamSurfaces: SkyColors.darkTeamSurfaces,
  );

  final Color success;
  final Color warning;

  /// 名单组队底色，按组序号循环取用，见 [teamSurface]。
  final List<Color> teamSurfaces;

  /// 第 [index] 个组队的底色（从 0 开始，超出后循环）。
  Color teamSurface(int index) => teamSurfaces[index % teamSurfaces.length];

  @override
  SkyStatusColors copyWith({
    Color? success,
    Color? warning,
    List<Color>? teamSurfaces,
  }) {
    return SkyStatusColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      teamSurfaces: teamSurfaces ?? this.teamSurfaces,
    );
  }

  @override
  SkyStatusColors lerp(SkyStatusColors? other, double t) {
    if (other == null) return this;
    return SkyStatusColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      teamSurfaces: [
        for (var i = 0; i < teamSurfaces.length; i++)
          Color.lerp(teamSurfaces[i], other.teamSurface(i), t)!,
      ],
    );
  }
}

/// 取当前主题状态色的便捷入口。
extension SkyStatusColorsContext on BuildContext {
  SkyStatusColors get statusColors =>
      Theme.of(this).extension<SkyStatusColors>() ?? SkyStatusColors.light;
}
