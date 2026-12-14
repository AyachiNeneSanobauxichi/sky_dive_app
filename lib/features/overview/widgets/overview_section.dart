import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";

/// 概要页的一个分区：标题 + 一张卡片。
class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        Text(title, style: theme.textTheme.titleMedium),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
            child: AnimatedSize(
              duration: SkyMotion.normal,
              curve: SkyMotion.standard,
              alignment: Alignment.topCenter,
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

/// 一个带图标的指标：小字标签在上，数值在下。天气与预约两张卡共用。
class OverviewMetric extends StatelessWidget {
  const OverviewMetric({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.unit,
    this.emphasized = false,
    this.leading,
  });

  final IconData icon;
  final String label;
  final String value;

  /// 数值后的小号单位（"人次"）。
  final String? unit;

  /// 重点指标用主色大字（预约人数），次要指标用正文色（天气要素）。
  final bool emphasized;

  /// 替换默认图标的前缀（风向箭头需要旋转）。
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SkySpacing.s8,
      children: <Widget>[
        leading ?? Icon(icon, size: SkyIconSize.md, color: muted),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s2,
            children: <Widget>[
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(color: muted),
              ),
              Text.rich(
                TextSpan(
                  text: value,
                  style:
                      (emphasized
                              ? theme.textTheme.headlineSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                )
                              : theme.textTheme.titleMedium)
                          ?.copyWith(
                            fontFeatures: const <FontFeature>[
                              FontFeature.tabularFigures(),
                            ],
                          ),
                  children: <InlineSpan>[
                    if (unit != null)
                      TextSpan(
                        text: " $unit",
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: muted,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 两列指标网格；大字号（无障碍字号）下退成单列，避免数字被挤断行。
class OverviewMetricGrid extends StatelessWidget {
  const OverviewMetricGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final singleColumn =
        MediaQuery.textScalerOf(context).scale(1) > _singleColumnTextScale;
    if (singleColumn) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SkySemanticSpacing.itemGap,
        children: children,
      );
    }
    return Column(
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        for (var i = 0; i < children.length; i += 2)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySemanticSpacing.itemGap,
            children: <Widget>[
              Expanded(child: children[i]),
              Expanded(
                child: i + 1 < children.length
                    ? children[i + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
      ],
    );
  }
}

/// 超过这个字号缩放比就改单列（对齐 CC 的 `isAccessibilitySize`）。
const double _singleColumnTextScale = 1.35;
