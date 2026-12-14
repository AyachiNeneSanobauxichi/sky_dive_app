import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/widgets/reservation_visuals.dart";

/// 只读的"标签：值"一行。值为空显示"—"。
class InfoRow extends StatelessWidget {
  const InfoRow(this.label, this.value, {super.key});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = this.value;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SkySpacing.s16,
        children: <Widget>[
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: SelectableText(
              (value == null || value.isEmpty) ? missing : value,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

/// 一组信息：小标题 + 卡片。
class InfoSection extends StatelessWidget {
  const InfoSection({super.key, required this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: SkySpacing.s8),
              child: Text(title, style: Theme.of(context).textTheme.titleSmall),
            ),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SkySemanticSpacing.cardPadding,
                vertical: SkySpacing.s8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
