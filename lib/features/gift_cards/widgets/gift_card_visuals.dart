import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/gift_cards/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

String giftCategoryLabel(GiftCategory c, AppLocalizations l10n) => switch (c) {
  GiftCategory.unsold => l10n.giftUnsold,
  GiftCategory.sold => l10n.giftSold,
  GiftCategory.used => l10n.giftUsed,
  GiftCategory.invalid => l10n.giftInvalid,
};

String giftPlatformLabel(String platform, AppLocalizations l10n) =>
    switch (platform) {
      GiftCardRules.online => l10n.giftOnline,
      GiftCardRules.offline => l10n.giftOffline,
      _ => platform,
    };

/// 东京时间「日期 时刻 JST」，与现场 24 小时制一致。
String giftTime(DateTime? instant, String locale) => instant == null
    ? "-"
    : "${BusinessTime.formatDate(instant, locale)} "
          "${BusinessTime.formatTime(instant, locale)} JST";

/// 兑换卷 ID / CDK 一行：标签在上、等宽代码在下，右侧固定复制按钮。
class GiftCodeRow extends StatelessWidget {
  const GiftCodeRow({
    super.key,
    required this.title,
    required this.value,
    required this.copyValue,
  });

  final String title;
  final String value;

  /// 为空时禁止复制（旧服务未返回 CDK）。
  final String? copyValue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final copy = copyValue;
    return Row(
      spacing: SkySpacing.s12,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s4,
            children: <Widget>[
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: SelectableText(
                  value,
                  maxLines: 1,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontFamily: _monospace,
                  ),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: "$title · ${l10n.giftCopy}",
          icon: const Icon(LucideIcons.copy),
          onPressed: copy == null || copy.isEmpty
              ? null
              : () async {
                  await Clipboard.setData(ClipboardData(text: copy));
                  if (context.mounted) {
                    HapticFeedback.selectionClick();
                    SkyToast.success(context, l10n.giftCopied);
                  }
                },
        ),
      ],
    );
  }
}

const String _monospace = "monospace";
