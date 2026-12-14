import "package:flutter/widgets.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 模块的图标与名称。
///
/// 放在 home 的 widgets 层而不是 [AppModule] 本身：domain 不该依赖 Flutter 与 l10n。
/// 用穷尽 `switch`：以后新增模块，漏配图标或文案会直接编译报错。
extension AppModuleVisual on AppModule {
  IconData get icon => switch (this) {
    AppModule.overview => LucideIcons.layoutDashboard,
    AppModule.reservations => LucideIcons.calendarCheck,
    AppModule.flights => LucideIcons.planeTakeoff,
    AppModule.registration => LucideIcons.clipboardList,
    AppModule.pendingItems => LucideIcons.listTodo,
    AppModule.attendance => LucideIcons.clock,
    AppModule.mainParachutes => LucideIcons.umbrella,
    AppModule.parachutePacks => LucideIcons.backpack,
    AppModule.communication => LucideIcons.messagesSquare,
    AppModule.statistics => LucideIcons.chartColumn,
    AppModule.noFly => LucideIcons.ban,
    AppModule.notifications => LucideIcons.globe,
    AppModule.optionSettings => LucideIcons.slidersHorizontal,
    AppModule.accounts => LucideIcons.userCog,
    AppModule.profile => LucideIcons.circleUser,
    AppModule.giftCards => LucideIcons.gift,
  };

  String label(AppLocalizations l10n) => switch (this) {
    AppModule.overview => l10n.moduleOverview,
    AppModule.reservations => l10n.moduleReservations,
    AppModule.flights => l10n.moduleFlights,
    AppModule.registration => l10n.moduleRegistration,
    AppModule.pendingItems => l10n.modulePendingItems,
    AppModule.attendance => l10n.moduleAttendance,
    AppModule.mainParachutes => l10n.moduleMainParachutes,
    AppModule.parachutePacks => l10n.moduleParachutePacks,
    AppModule.communication => l10n.moduleCommunication,
    AppModule.statistics => l10n.moduleStatistics,
    AppModule.noFly => l10n.moduleNoFly,
    AppModule.notifications => l10n.moduleNotifications,
    AppModule.optionSettings => l10n.moduleOptionSettings,
    AppModule.accounts => l10n.moduleAccounts,
    AppModule.profile => l10n.moduleProfile,
    AppModule.giftCards => l10n.moduleGiftCards,
  };
}
