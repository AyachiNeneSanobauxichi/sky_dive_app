import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/features/pending_items/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 未处理申请：伞具 / 跳伞员 / 学生；置顶在前，其余按更新时间倒序。
/// 点开进入会员详情或伞具详情审核。
class ApplicationsTab extends ConsumerStatefulWidget {
  const ApplicationsTab({super.key, required this.workspace});

  final Workspace workspace;

  @override
  ConsumerState<ApplicationsTab> createState() => _ApplicationsTabState();
}

class _ApplicationsTabState extends ConsumerState<ApplicationsTab> {
  String _scope = PendingRules.equipmentDomain;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final pins = widget.workspace.pins;
    final items =
        widget.workspace.applications.where((a) => a.scope == _scope).toList()
          ..sort((a, b) {
            final pa = pins.contains(a.id), pb = pins.contains(b.id);
            if (pa != pb) return pa ? -1 : 1;
            return (b.updatedAt ?? DateTime(0)).compareTo(
              a.updatedAt ?? DateTime(0),
            );
          });
    final pinned = items.where((a) => pins.contains(a.id)).toList();
    final rest = items.where((a) => !pins.contains(a.id)).toList();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: <ButtonSegment<String>>[
            ButtonSegment(
              value: PendingRules.equipmentDomain,
              label: Text(l10n.pendingScopeEquipment),
            ),
            ButtonSegment(
              value: PendingRules.funjump,
              label: Text(l10n.pendingScopeJumpers),
            ),
            ButtonSegment(
              value: PendingRules.school,
              label: Text(l10n.pendingScopeStudents),
            ),
          ],
          selected: <String>{_scope},
          onSelectionChanged: (s) => setState(() => _scope = s.first),
        ),
        Text(l10n.pendingApplicationsHint, style: muted),
        if (items.isEmpty)
          SkyEmptyState(
            icon: LucideIcons.fileSearch,
            title: l10n.pendingNoApplications,
            description: l10n.pendingApplicationsHint,
          )
        else ...<Widget>[
          if (pinned.isNotEmpty) ...<Widget>[
            _Heading(icon: LucideIcons.pin, text: l10n.pendingPinned),
            for (final a in pinned)
              _ApplicationCard(application: a, pinned: true),
          ],
          Text(l10n.pendingNewestFirst, style: muted),
          for (final a in rest) _ApplicationCard(application: a, pinned: false),
        ],
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    spacing: SkySpacing.s8,
    children: <Widget>[
      Icon(icon, size: SkyIconSize.sm),
      Text(text, style: Theme.of(context).textTheme.titleSmall),
    ],
  );
}

enum _AppAction { remove, pin, dependency }

class _ApplicationCard extends ConsumerWidget {
  const _ApplicationCard({required this.application, required this.pinned});

  final WorkspaceApplication application;
  final bool pinned;

  void _open(BuildContext context) {
    final a = application;
    final segments = a.isEquipment
        ? <String>[RoutePath.gearSegment, ?a.equipmentId]
        : <String>[RoutePath.memberSegment, ?a.memberId];
    if (segments.length < 2) return;
    context.push(context.childLocation(segments));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final a = application;
    final canAdd = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.allows(_module, "add") ?? false,
      ),
    );
    final ctrl = ref.read(workspaceControllerProvider.notifier);

    return Card(
      key: ValueKey(a.id),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _open(context),
        child: Padding(
          padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s4,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(a.name, style: theme.textTheme.titleSmall),
                        Text(
                          a.isEquipment
                              ? l10n.pendingEquipment
                              : l10n.pendingPeople,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<_AppAction>(
                    icon: Icon(pinned ? LucideIcons.pin : LucideIcons.ellipsis),
                    onSelected: (v) => switch (v) {
                      _AppAction.remove => runPendingAction(
                        context,
                        () => ctrl.dismiss(PendingRules.kindApplication, a.id),
                      ),
                      _AppAction.pin => runPendingAction(
                        context,
                        () => ctrl.togglePin(a.id),
                      ),
                      _AppAction.dependency => showPendingEditor(
                        context,
                        PendingDraft(
                          id: newRequestId(),
                          dependency: true,
                          title: a.name,
                        ),
                      ),
                    },
                    itemBuilder: (_) => <PopupMenuEntry<_AppAction>>[
                      PopupMenuItem(
                        value: _AppAction.remove,
                        child: Text(l10n.pendingRemove),
                      ),
                      PopupMenuItem(
                        value: _AppAction.pin,
                        child: Text(
                          pinned ? l10n.pendingUnpin : l10n.pendingPin,
                        ),
                      ),
                      if (canAdd)
                        PopupMenuItem(
                          value: _AppAction.dependency,
                          child: Text(l10n.pendingPublishDependency),
                        ),
                    ],
                  ),
                ],
              ),
              Text(
                l10n.pendingAwaitingReview,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: context.statusColors.warning,
                ),
              ),
              if (a.updatedAt != null)
                Text(
                  "${l10n.pendingUpdatedAt} "
                  "${BusinessTime.formatMonthDayTime(a.updatedAt!, locale)}",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

const String _module = "pendingItems";
