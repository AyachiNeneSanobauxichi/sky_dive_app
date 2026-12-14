import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/settings/index.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/features/profile/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 我的（对齐 CC `ProfileView`）：资料卡 · 其他业务（不在底栏上的模块）+ 底栏定制 ·
/// 偏好（外观 / 语言 / 修改密码）· 退出登录。下拉刷新会话（权限、资料）。
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  /// 登出请求在途。成功后的跳转由路由守卫依据全局登录态完成。
  bool _isLoggingOut = false;

  Future<void> _onRefresh() async {
    try {
      await ref.read(authControllerProvider.notifier).refreshSession();
    } on Object catch (error) {
      if (!mounted) return;
      SkyToast.error(
        context,
        localizedFailureMessage(error, AppLocalizations.of(context)),
      );
    }
  }

  Future<void> _onLogout() async {
    final l10n = AppLocalizations.of(context);
    // 退出登录要重新输入账号密码才能回来，必须二次确认。
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.profileLogoutConfirmTitle),
        content: Text(l10n.profileLogoutConfirmBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.profileLogout),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    HapticFeedback.mediumImpact();
    setState(() => _isLoggingOut = true);
    // 登出永远"成功"（服务端失败也照清本地），马上就要换页，不必解锁。
    await ref.read(authControllerProvider.notifier).logout();
  }

  Future<void> _onPickAppearance() async {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(appSettingsControllerProvider.notifier);
    final current = ref.read(appSettingsControllerProvider).themeMode;
    await showSkyChoiceSheet(
      context,
      title: l10n.settingsAppearance,
      optionsBuilder: (sheetContext) => <Widget>[
        for (final mode in _appearanceModes)
          SkyOptionTile(
            icon: _appearanceIcon(mode),
            label: _appearanceLabel(mode, l10n),
            description: mode == ThemeMode.system
                ? l10n.settingsAppearanceSystemHint
                : null,
            isSelected: current == mode,
            onTap: () {
              notifier.setThemeMode(mode);
              Navigator.of(sheetContext).pop();
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsControllerProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final others = ref.watch(
      dockControllerProvider.select(
        (s) => s.value?.others ?? const <AppModule>[],
      ),
    );

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s24,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            // 会话为 null 只出现在"守卫还没把人送走"的一两帧，不值得画任何东西。
            if (session != null)
              ProfileCard(
                session: session,
                onTap: () => context.pushNamed(RouteName.profileEdit),
              ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkySettingsSection(
              title: l10n.profileOtherBusiness,
              children: <Widget>[
                for (final module in others)
                  SkyOptionTile(
                    icon: module.icon,
                    label: module.label(l10n),
                    onTap: () => context.pushNamed(
                      RouteName.profileModule,
                      pathParameters: <String, String>{
                        RouteParam.module: module.pathSegment,
                      },
                    ),
                  ),
                SkyOptionTile(
                  icon: LucideIcons.layoutGrid,
                  label: l10n.dockSettingsTitle,
                  description: l10n.profileDockHint,
                  onTap: () => context.pushNamed(RouteName.dockSettings),
                ),
              ],
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkySettingsSection(
              title: l10n.settingsPreferences,
              children: <Widget>[
                SkyOptionTile(
                  icon: _appearanceIcon(settings.themeMode),
                  label: l10n.settingsAppearance,
                  value: _appearanceLabel(settings.themeMode, l10n),
                  onTap: _onPickAppearance,
                ),
                SkyOptionTile(
                  icon: LucideIcons.languages,
                  label: l10n.settingsLanguage,
                  value: skyLanguageOptionOf(settings.locale).label(l10n),
                  onTap: () => showSkyLanguageSheet(context, ref),
                ),
                SkyOptionTile(
                  icon: LucideIcons.keyRound,
                  label: l10n.profileChangePassword,
                  onTap: () => context.pushNamed(RouteName.profilePassword),
                ),
              ],
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkyButton(
              label: l10n.profileLogout,
              icon: LucideIcons.logOut,
              variant: SkyButtonVariant.secondary,
              isLoading: _isLoggingOut,
              onPressed: _isLoggingOut ? null : _onLogout,
            ),
          ],
        ),
      ),
    );
  }
}

const List<ThemeMode> _appearanceModes = <ThemeMode>[
  ThemeMode.system,
  ThemeMode.light,
  ThemeMode.dark,
];

IconData _appearanceIcon(ThemeMode mode) => switch (mode) {
  ThemeMode.system => LucideIcons.smartphone,
  ThemeMode.light => LucideIcons.sun,
  ThemeMode.dark => LucideIcons.moon,
};

String _appearanceLabel(ThemeMode mode, AppLocalizations l10n) =>
    switch (mode) {
      ThemeMode.system => l10n.settingsAppearanceSystem,
      ThemeMode.light => l10n.settingsAppearanceLight,
      ThemeMode.dark => l10n.settingsAppearanceDark,
    };
