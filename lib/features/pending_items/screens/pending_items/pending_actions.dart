import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 待办页里一次改动的统一反馈：成功轻触感（可选提示），失败给出原因。
Future<bool> runPendingAction(
  BuildContext context,
  Future<void> Function() action, {
  String? done,
}) async {
  final l10n = AppLocalizations.of(context);
  try {
    await action();
    if (!context.mounted) return true;
    HapticFeedback.lightImpact();
    if (done != null) SkyToast.success(context, done);
    return true;
  } on Object catch (error) {
    if (context.mounted) {
      HapticFeedback.mediumImpact();
      SkyToast.error(
        context,
        error is SyncFailure
            ? (error.message ?? l10n.pendingSyncFailed)
            : localizedFailureMessage(error, l10n),
      );
    }
    return false;
  }
}
