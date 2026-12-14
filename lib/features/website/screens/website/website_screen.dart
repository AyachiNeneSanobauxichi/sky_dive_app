import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 网页管理母页（对齐 CC `WebsiteNotificationsView`）：主页通知、活动页面、页面维护。
/// 三者共用 `notifications` 模块权限。
class WebsiteScreen extends StatelessWidget {
  const WebsiteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open(String segment) =>
        context.push(context.childLocation(<String>[segment]));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moduleNotifications)),
      body: ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkySettingsSection(
            title: l10n.websiteSection,
            children: <Widget>[
              SkyOptionTile(
                icon: LucideIcons.megaphone,
                label: l10n.websiteHomeNotices,
                onTap: () => open(RoutePath.homeNoticesSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.calendarPlus,
                label: l10n.websiteEvents,
                onTap: () => open(RoutePath.websiteEventsSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.wrench,
                label: l10n.websiteMaintenance,
                onTap: () => open(RoutePath.maintenanceSegment),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
