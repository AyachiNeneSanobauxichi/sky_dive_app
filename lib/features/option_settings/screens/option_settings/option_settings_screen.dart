import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 选项设置母页（对齐 CC `OptionsSettingsView`）：跳伞地点、飞机、商品、现场文书、
/// 身份与账号。全部共用 `optionSettings` 模块权限（账号管理挂在它下面）。
class OptionSettingsScreen extends StatelessWidget {
  const OptionSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open(String segment) =>
        context.push(context.childLocation(<String>[segment]));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moduleOptionSettings)),
      body: ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkySettingsSection(
            title: l10n.optionBusinessSection,
            children: <Widget>[
              SkyOptionTile(
                icon: LucideIcons.mapPinned,
                label: l10n.optionDropZones,
                onTap: () => open(RoutePath.dropZonesSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.plane,
                label: l10n.optionAircraft,
                onTap: () => open(RoutePath.aircraftSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.tag,
                label: l10n.optionProducts,
                onTap: () => open(RoutePath.productsSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.fileText,
                label: l10n.optionDocuments,
                onTap: () => open(RoutePath.documentsSegment),
              ),
            ],
          ),
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          SkySettingsSection(
            title: l10n.optionStaffSection,
            children: <Widget>[
              SkyOptionTile(
                icon: LucideIcons.idCard,
                label: l10n.optionIdentities,
                onTap: () => open(RoutePath.identitiesSegment),
              ),
              SkyOptionTile(
                icon: LucideIcons.userCog,
                label: l10n.moduleAccounts,
                onTap: () => open(RoutePath.accountsSegment),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
