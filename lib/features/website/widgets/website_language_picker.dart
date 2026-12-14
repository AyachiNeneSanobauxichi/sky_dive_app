import "package:flutter/material.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 内容语言切换（切换不丢失其他语言的修改）。
class WebsiteLanguagePicker extends StatelessWidget {
  const WebsiteLanguagePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final WebsiteLanguage value;
  final ValueChanged<WebsiteLanguage>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SegmentedButton<WebsiteLanguage>(
      showSelectedIcon: false,
      segments: <ButtonSegment<WebsiteLanguage>>[
        ButtonSegment(
          value: WebsiteLanguage.zh,
          label: Text(l10n.languageNameZh),
        ),
        ButtonSegment(
          value: WebsiteLanguage.en,
          label: Text(l10n.languageNameEn),
        ),
        ButtonSegment(
          value: WebsiteLanguage.ja,
          label: Text(l10n.languageNameJa),
        ),
      ],
      selected: <WebsiteLanguage>{value},
      onSelectionChanged: onChanged == null ? null : (s) => onChanged!(s.first),
    );
  }
}
