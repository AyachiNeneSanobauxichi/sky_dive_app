import "package:flutter/material.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// "放弃未保存的修改？"确认框。返回 true 表示用户选择放弃。
///
/// 表单页离开前统一用它：一次误触返回就把输入全丢了，是表单最伤人的体验。
Future<bool> showSkyDiscardDialog(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final discard = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.commonDiscardTitle),
      content: Text(l10n.commonDiscardBody),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.commonKeepEditing),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          child: Text(l10n.commonDiscard),
        ),
      ],
    ),
  );
  return discard ?? false;
}
