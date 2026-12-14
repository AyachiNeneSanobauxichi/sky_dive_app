import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/statistics_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 汇总：航班数、预计 / 执行顾客、执行率、福利跳、工作跳。
class StatisticsSummaryCard extends StatelessWidget {
  const StatisticsSummaryCard({super.key, required this.summary});

  final StatisticsSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InfoSection(
      title: null,
      children: <Widget>[
        InfoRow(l10n.statsTotalFlights, summary.totalFlights.toString()),
        InfoRow(
          l10n.statsPlannedCustomers,
          summary.plannedCustomers.toString(),
        ),
        InfoRow(
          l10n.statsCompletedCustomers,
          summary.completedCustomers.toString(),
        ),
        InfoRow(
          l10n.statsCompletionPercent,
          "${summary.completionPercent.toStringAsFixed(1)}%",
        ),
        InfoRow(l10n.statsBenefitJumps, summary.benefitJumps.toString()),
        InfoRow(l10n.statsTotalWorkJumps, summary.workJumps.toString()),
      ],
    );
  }
}

/// 一位员工的各身份统计。可编辑时每行右侧有调整按钮。
class StaffStatCard extends StatelessWidget {
  const StaffStatCard({
    super.key,
    required this.lines,
    required this.identityLabel,
    this.onEdit,
  });

  final List<StaffStatLine> lines;
  final String Function(String? identity) identityLabel;
  final ValueChanged<StaffStatLine>? onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final onEdit = this.onEdit;
    return InfoSection(
      title: lines.first.name,
      children: <Widget>[
        for (final line in lines) ...<Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  identityLabel(line.identity),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              if (line.overridden)
                Text(
                  l10n.statsOverridden,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: context.statusColors.warning,
                  ),
                ),
              if (onEdit != null)
                IconButton(
                  tooltip: l10n.commonEdit,
                  icon: const Icon(LucideIcons.pencil, size: SkyIconSize.md),
                  onPressed: () => onEdit(line),
                ),
            ],
          ),
          for (final m in line.metrics)
            InfoRow(metricLabel(m, l10n), line.value(m).toString()),
        ],
      ],
    );
  }
}
