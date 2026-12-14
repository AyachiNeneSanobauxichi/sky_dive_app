import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 现场文书管理（对齐 CC `RemoteDocumentPublicationsView`）：按语言分别发布。
class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.optionDocuments)),
      body: ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          Text(
            l10n.documentHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          SkySettingsSection(
            title: l10n.optionDocuments,
            children: <Widget>[
              for (final locale in DocumentLocale.values)
                SkyOptionTile(
                  icon: LucideIcons.languages,
                  label: documentLocaleLabel(l10n, locale),
                  onTap: () => context.push(
                    context.childLocation(<String>[locale.code]),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

String documentLocaleLabel(AppLocalizations l10n, DocumentLocale locale) =>
    switch (locale) {
      DocumentLocale.chinese => l10n.documentChinese,
      DocumentLocale.english => l10n.documentEnglish,
      DocumentLocale.japanese => l10n.documentJapanese,
    };
