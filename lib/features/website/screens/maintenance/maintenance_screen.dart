import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 页面维护（对齐 CC `WebsiteMaintenanceView`）：时段（日本时间）、启用状态；
/// 启用中的可「撤销维护」（`modify`），可滑动删除（`delete`），右上角新增（`add`）。
class MaintenanceScreen extends ConsumerWidget {
  const MaintenanceScreen({super.key});

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
    String done,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await action();
      if (context.mounted) SkyToast.success(context, done);
    } on Object catch (error) {
      if (context.mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(pageMaintenancesProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final ctrl = ref.read(pageMaintenancesProvider.notifier);
    String time(DateTime t) =>
        "${BusinessTime.formatDate(t, locale)} ${BusinessTime.formatTime(t, locale)}";

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.websiteMaintenance),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.commonAdd,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => context.push(
                context.childLocation(<String>[
                  RoutePath.maintenanceNewSegment,
                ]),
              ),
            ),
        ],
      ),
      body: WebsiteAsyncList<List<PageMaintenance>>(
        state: state,
        hint: l10n.websiteMaintenanceHint,
        onRefresh: ctrl.refresh,
        onRetry: () => ref.invalidate(pageMaintenancesProvider),
        builder: (items) => <Widget>[
          if (items.isEmpty)
            SkyEmptyState(
              icon: LucideIcons.wrench,
              title: l10n.websiteMaintenanceEmpty,
              description: l10n.websiteMaintenanceHint,
            ),
          for (final m in items)
            DeletionSwipe(
              key: ValueKey(m.id),
              scope: DeletionScope.standard,
              enabled: allows("delete") && !state.isLoading,
              onDelete: (mode) => _run(
                context,
                () => ctrl.remove(m, mode),
                l10n.websiteDeleted,
              ),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () =>
                      context.push(context.childLocation(<String>[m.id])),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SkySpacing.s8,
                      children: <Widget>[
                        Text(m.pageUrl, style: theme.textTheme.titleSmall),
                        Text(
                          "${time(m.startsAt)} ～ ${time(m.endsAt)}",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            Icon(
                              m.enabled
                                  ? LucideIcons.circleCheck
                                  : LucideIcons.circle,
                              size: SkyIconSize.sm,
                              color: m.enabled
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: SkySpacing.s4),
                            Expanded(
                              child: Text(
                                l10n.websiteMaintenanceEnabled,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            if (m.enabled && allows("modify"))
                              TextButton(
                                onPressed: state.isLoading
                                    ? null
                                    : () => _run(
                                        context,
                                        () => ctrl.save(
                                          m.copyWith(enabled: false),
                                        ),
                                        l10n.websiteMaintenanceCancelled,
                                      ),
                                child: Text(l10n.websiteMaintenanceCancel),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

const String _module = "notifications";
