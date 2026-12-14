import "package:sky_dive/l10n/app_localizations.dart";

/// 模块授权项 → 显示名（对齐 CC `ModulePermission.titleKey(for:)`）。
///
/// 同一个授权码在个别模块里叫法不同（如预约的 `use` 是「查询」）。
/// 不认识的码返回 null，赋权表里不显示（与 CC 一致：只显示客户端认识的授权项）。
String? permissionLabel(AppLocalizations l10n, String module, String code) {
  switch ((module, code)) {
    case ("reservations", "use"):
    case ("giftCards", "use"):
      return l10n.permQuery;
    case ("reservations", "delete"):
      return l10n.permDeleteCustomerInfo;
    case ("mainParachutes", "delete"):
      return l10n.permRemove;
    case ("communication", "use"):
      return l10n.permView;
    case ("statistics", "unlimited"):
      return l10n.permPeriodUnlimited;
  }
  return switch (code) {
    "use" => l10n.permUse,
    "review" => l10n.permReview,
    "add" => l10n.permAdd,
    "modify" => l10n.permModify,
    "cancel" => l10n.permCancel,
    "delete" => l10n.permDelete,
    "routeDelete" => l10n.permRouteDelete,
    "mail" => l10n.permMail,
    "speak" => l10n.permSpeak,
    "mention" => l10n.permMention,
    "capture" => l10n.permCapture,
    "files" => l10n.permFiles,
    "publish" => l10n.permPublish,
    "recall" => l10n.permRecall,
    "oneDay" => l10n.permOneDay,
    "sevenDays" => l10n.permSevenDays,
    "limited14Days" => l10n.perm14Days,
    "unlimited" => l10n.permUnlimited,
    "personal" => l10n.permPersonal,
    "all" => l10n.permAll,
    "equipment" => l10n.permEquipment,
    "people" => l10n.permPeople,
    "executedUse" => l10n.permExecutedUse,
    "unfinishedUse" => l10n.permUnfinishedUse,
    "futureSevenDays" => l10n.permFutureSevenDays,
    _ => null,
  };
}

/// 个别模块在赋权表下方的补充说明。
String? permissionHint(AppLocalizations l10n, String module) =>
    switch (module) {
      "statistics" => l10n.accountStatisticsHint,
      "pendingItems" => l10n.accountPendingHint,
      "flights" => l10n.accountFlightHint,
      _ => null,
    };
