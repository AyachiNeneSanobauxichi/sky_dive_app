import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 活动页面管理（对齐 CC `WebsiteEventsView`）：固定 3 个号位，读取成功后才可进入编辑。
class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = WebsiteLanguage.of(
      Localizations.localeOf(context).languageCode,
    );
    final state = ref.watch(websiteEventsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.websiteEvents)),
      body: WebsiteAsyncList<List<WebsiteEvent>>(
        state: state,
        hint: l10n.websiteEventsHint,
        onRefresh: ref.read(websiteEventsProvider.notifier).refresh,
        onRetry: () => ref.invalidate(websiteEventsProvider),
        builder: (events) => <Widget>[
          for (final e in events)
            Card(
              key: ValueKey(e.id),
              margin: EdgeInsets.zero,
              child: ListTile(
                title: Text("${l10n.websiteEventSlot} ${e.id}"),
                subtitle: Text(
                  e.text(language).title.trim().isEmpty
                      ? l10n.websiteEventEmpty
                      : e.text(language).title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: SkySpacing.s8,
                  children: <Widget>[
                    Icon(
                      e.visible ? LucideIcons.eye : LucideIcons.eyeOff,
                      size: SkyIconSize.sm,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const Icon(LucideIcons.chevronRight),
                  ],
                ),
                onTap: () =>
                    context.push(context.childLocation(<String>["${e.id}"])),
              ),
            ),
        ],
      ),
    );
  }
}
