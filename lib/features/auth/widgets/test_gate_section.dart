import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/widgets/password_field.dart";
import "package:sky_dive/features/auth/widgets/username_field.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 测试站门禁的折叠区。只在当前服务地址需要门禁时出现。
///
/// 默认折叠：门禁 Cookie 有效期内根本不用填，展开着只会让人以为每次都要输两套账号。
/// 门禁失败时由父级把 [initiallyExpanded] 置真并换 key 重建，直接展开给人看。
class TestGateSection extends StatelessWidget {
  const TestGateSection({
    super.key,
    required this.usernameController,
    required this.passwordController,
    required this.enabled,
    this.initiallyExpanded = false,
  });

  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final bool enabled;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Theme(
      // ExpansionTile 默认展开时上下各画一条分割线，在表单里像是把页面切断了。
      data: theme.copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        enabled: enabled,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: SkySpacing.s8),
        leading: const Icon(LucideIcons.shieldCheck, size: SkyIconSize.md),
        title: Text(l10n.authGateTitle, style: theme.textTheme.titleSmall),
        children: <Widget>[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              l10n.authGateHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: SkySpacing.s12),
          UsernameField(
            controller: usernameController,
            hintText: l10n.authGateUsername,
            icon: LucideIcons.keyRound,
            enabled: enabled,
            autofillHints: const <String>[],
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          PasswordField(
            controller: passwordController,
            hintText: l10n.authGatePassword,
            icon: LucideIcons.shieldEllipsis,
            enabled: enabled,
            autofillHints: const <String>[],
          ),
        ],
      ),
    );
  }
}
