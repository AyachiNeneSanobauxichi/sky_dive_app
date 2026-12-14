import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/features/equipment/widgets/gear_photo.dart";
import "package:sky_dive/features/equipment/widgets/gear_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 伞包摘要：伞包照片 + 名称 · 状态 + 品牌 · 面积（对齐 CC `MainPoolSummary`）。
class MainPoolSummary extends StatelessWidget {
  const MainPoolSummary({super.key, required this.item});

  final MainPoolItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final status = MainParachuteStatus.fromCode(item.status);
    return Row(
      children: <Widget>[
        GearFilePreview(
          slot: GearDocumentSlot.containerPhoto,
          equipmentId: item.id,
          current: item.containerPhoto,
          dimension: GearFilePreview.compact,
        ),
        const SizedBox(width: SkySpacing.s16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s8,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(LucideIcons.backpack, size: SkyIconSize.md),
                  const SizedBox(width: SkySpacing.s4),
                  Expanded(
                    child: Text(
                      item.rigName ?? l10n.gearUnnamed,
                      style: theme.textTheme.titleSmall,
                      maxLines: 2,
                    ),
                  ),
                  if (status != null)
                    Text(
                      mainStatusLabel(status, l10n),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: mainStatusColor(context, status),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
              Text(
                "${item.brand} · ${formatArea(item.size)} ft²",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 伞具列表行（对齐 CC `ManagedGearSummary`）。
class GearSummaryTile extends StatelessWidget {
  const GearSummaryTile({super.key, required this.gear});

  final Gear gear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final s = gear.submitted;
    final category = gear.personal
        ? GearCategory.personal
        : GearCategory.fromCode(gear.category) ?? GearCategory.rental;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Row(
      children: <Widget>[
        GearFilePreview(
          slot: GearDocumentSlot.containerPhoto,
          equipmentId: gear.equipmentId,
          current: s.documents[GearDocumentSlot.containerPhoto],
          dimension: GearFilePreview.compact,
        ),
        const SizedBox(width: SkySpacing.s16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s4,
            children: <Widget>[
              Text(
                gear.displayName ?? l10n.gearUnnamed,
                style: theme.textTheme.titleSmall,
                maxLines: 2,
              ),
              Text(
                "${s.mainCanopyBrand} · ${formatArea(s.mainCanopySize)} ft²",
                style: muted,
              ),
              Text(
                gear.pendingReview
                    ? "${gearCategoryLabel(category, l10n)} · ${l10n.gearPendingReview}"
                    : gearCategoryLabel(category, l10n),
                style: muted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
