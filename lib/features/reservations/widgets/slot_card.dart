import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/reservation_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 航线卡（对齐 CC `ReservationRouteCard`）：集合时间 · 航班代号 ·
/// 地点 / 机型 / 价格日类型，底部已约人数与摄像数，可编辑时带铅笔。
class SlotCard extends StatelessWidget {
  const SlotCard({
    super.key,
    required this.slot,
    required this.onTap,
    this.onEdit,
  });

  final Slot slot;
  final VoidCallback onTap;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    const tabular = <FontFeature>[FontFeature.tabularFigures()];

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SkySemanticSpacing.cardPadding,
            SkySpacing.s12,
            SkySpacing.s4,
            SkySpacing.s4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s4,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: SkySpacing.s12),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        BusinessTime.formatMonthDayTime(slot.startAt, locale),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontFeatures: tabular,
                        ),
                      ),
                    ),
                    Icon(
                      LucideIcons.chevronRight,
                      size: SkyIconSize.sm,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
              Text(
                slot.loadId.toString(),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              Text(
                "${slot.baseName ?? missing} · ${slot.aircraftName ?? missing}"
                " · ${pricingCodeLabel(slot.pricingDayType, l10n)}",
                style: muted,
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: muted?.copyWith(fontFeatures: tabular),
                      child: Wrap(
                        spacing: SkySpacing.s16,
                        children: <Widget>[
                          _Count(
                            icon: LucideIcons.users,
                            label: l10n.slotCapacity,
                            value: "${slot.bookedPeople}/${slot.capacity}",
                          ),
                          _Count(
                            icon: LucideIcons.camera,
                            label: l10n.slotCameraCapacity,
                            value:
                                "${slot.bookedCamera}/${slot.cameraCapacity}",
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (onEdit != null)
                    IconButton(
                      tooltip: l10n.slotEdit,
                      onPressed: onEdit,
                      icon: const Icon(
                        LucideIcons.pencil,
                        size: SkyIconSize.md,
                      ),
                    )
                  else
                    const SizedBox(height: SkyControlSize.minTapTarget),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      value: value,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: SkySpacing.s4,
        children: <Widget>[
          Icon(icon, size: SkyIconSize.xs),
          Text(value),
        ],
      ),
    );
  }
}
