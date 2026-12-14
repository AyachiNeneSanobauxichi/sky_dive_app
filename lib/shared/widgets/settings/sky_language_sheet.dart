import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/settings/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/settings/sky_choice_sheet.dart";
import "package:sky_dive/shared/widgets/settings/sky_option_tile.dart";

/// 界面语言选择弹层。登录页右上角与「我的 · 偏好」共用同一个，
/// 两处长得一样、选完行为一样（选完即关，界面当场换语言）。
Future<void> showSkyLanguageSheet(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context);
  final notifier = ref.read(appSettingsControllerProvider.notifier);
  final current = ref.read(appSettingsControllerProvider).locale;

  return showSkyChoiceSheet(
    context,
    title: l10n.settingsLanguage,
    optionsBuilder: (sheetContext) => <Widget>[
      for (final option in AppLanguageOption.values)
        SkyOptionTile(
          icon: option.locale == null
              ? LucideIcons.smartphone
              : LucideIcons.languages,
          label: option.label(l10n),
          isSelected: current?.languageCode == option.locale?.languageCode,
          onTap: () {
            notifier.setLocale(option.locale);
            Navigator.of(sheetContext).pop();
          },
        ),
    ],
  );
}

/// 当前 locale 对应的语言选项。`null`（跟随系统）以及认不出的 locale 都归到
/// [AppLanguageOption.system]——设置里显示的必须是"实际生效的那一项"。
AppLanguageOption skyLanguageOptionOf(Locale? locale) {
  for (final option in AppLanguageOption.values) {
    if (option.locale?.languageCode == locale?.languageCode) return option;
  }
  return AppLanguageOption.system;
}
