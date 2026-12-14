import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

String mainStatusLabel(MainParachuteStatus status, AppLocalizations l10n) =>
    switch (status) {
      MainParachuteStatus.inUse => l10n.rigInUse,
      MainParachuteStatus.needsPacking => l10n.rigNeedsPacking,
      MainParachuteStatus.ready => l10n.rigReady,
    };

/// 状态色：整备完毕绿、需要叠伞橙、使用中主色（对齐 CC）。
Color mainStatusColor(BuildContext context, MainParachuteStatus status) =>
    switch (status) {
      MainParachuteStatus.ready => context.statusColors.success,
      MainParachuteStatus.needsPacking => context.statusColors.warning,
      MainParachuteStatus.inUse => Theme.of(context).colorScheme.primary,
    };

String gearCategoryLabel(GearCategory category, AppLocalizations l10n) =>
    switch (category) {
      GearCategory.tandem => l10n.gearTandem,
      GearCategory.student => l10n.gearStudent,
      GearCategory.rental => l10n.gearRental,
      GearCategory.personal => l10n.gearPersonal,
    };

String gearSlotLabel(GearDocumentSlot slot, AppLocalizations l10n) =>
    switch (slot) {
      GearDocumentSlot.containerPhoto => l10n.gearContainerPhoto,
      GearDocumentSlot.mainCanopyDocument => l10n.gearMainDocument,
      GearDocumentSlot.reserveParachuteDocument => l10n.gearReserveDocument,
      GearDocumentSlot.aadDocument => l10n.gearAadDocument,
      GearDocumentSlot.repackDocument => l10n.gearRepackDocument,
    };

/// 面积：最多一位小数。
String formatArea(double size) =>
    size == size.roundToDouble() ? size.toInt().toString() : size.toString();
