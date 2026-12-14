import "package:flutter/material.dart";
import "package:flutter_animate/flutter_animate.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";

/// 登录 / 改密页的就地提示条。
///
/// 用钉在表单里的提示而不是 toast：登录失败的原因（密码错、门禁过期、账号停用）
/// 是用户**改输入时**要对照着看的，toast 三秒就没了。
class AuthNotice extends StatelessWidget {
  const AuthNotice({
    super.key,
    required this.message,
    this.tone = AuthNoticeTone.error,
  });

  final String message;
  final AuthNoticeTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final (background, foreground, icon) = switch (tone) {
      AuthNoticeTone.error => (
        scheme.errorContainer,
        scheme.onErrorContainer,
        LucideIcons.circleAlert,
      ),
      AuthNoticeTone.info => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
        LucideIcons.info,
      ),
    };

    return Semantics(
          liveRegion: true,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(SkySpacing.s12),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(SkyRadius.md),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(icon, size: SkyIconSize.md, color: foreground),
                const SizedBox(width: SkySpacing.s8),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(duration: SkyMotion.fast)
        .slideY(
          begin: -SkyMotion.slideOffset,
          duration: SkyMotion.normal,
          curve: SkyMotion.standard,
        );
  }
}

enum AuthNoticeTone { error, info }
