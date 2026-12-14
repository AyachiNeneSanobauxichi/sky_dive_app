import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/pending_items/controllers/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/applications_tab.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/dependencies_tab.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/inbox_tab.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/notices_tab.dart";
import "package:sky_dive/features/pending_items/screens/pending_items/pending_actions.dart";
import "package:sky_dive/features/pending_items/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 待办（对齐 CC `ServicePendingContent`）：通知 / 未处理申请 / 依赖未处理 / 邮件未处理。
///
/// 右上角：通知页管理员可发布通知；依赖页可添加个人事项或发布依赖。
/// 第一次进入邮件页会向服务端申请收件同步，下拉刷新也会同步。
class PendingItemsScreen extends ConsumerStatefulWidget {
  const PendingItemsScreen({super.key});

  @override
  ConsumerState<PendingItemsScreen> createState() => _PendingItemsScreenState();
}

class _PendingItemsScreenState extends ConsumerState<PendingItemsScreen> {
  PendingCategory _category = PendingCategory.notices;
  bool _syncing = false;
  bool _synced = false;
  String _syncRequestId = newRequestId();

  Future<void> _sync() async {
    if (_syncing) return;
    setState(() => _syncing = true);
    final ok = await runPendingAction(
      context,
      () => ref
          .read(contactInboxControllerProvider.notifier)
          .synchronize(_syncRequestId),
    );
    if (ok) _syncRequestId = newRequestId();
    if (mounted) setState(() => _syncing = false);
  }

  void _select(PendingCategory c) {
    HapticFeedback.selectionClick();
    setState(() => _category = c);
    if (c == PendingCategory.inbox && !_synced) {
      _synced = true;
      _sync();
    }
  }

  Future<void> _refresh() async {
    if (_category == PendingCategory.inbox) return _sync();
    await ref.read(workspaceControllerProvider.notifier).refresh().catchError((
      Object _,
    ) {
      // 失败由错误态展示。
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final account = session?.account;
    final canBroadcast =
        (account?.isSuperAdministrator ?? false) ||
        (account?.identities.contains(StaffIdentity.administrator) ?? false);
    final canAdd = session?.allows(_module, "add") ?? false;

    final Widget body;
    if (_category == PendingCategory.inbox) {
      body = InboxTab(syncing: _syncing);
    } else {
      final state = ref.watch(workspaceControllerProvider);
      final ws = state.value;
      if (ws == null && state.hasError) {
        body = SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(workspaceControllerProvider),
        );
      } else if (ws == null) {
        body = Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(3)),
                  subtitle: Text(BoneMock.words(6)),
                ),
            ],
          ),
        );
      } else {
        body = switch (_category) {
          PendingCategory.notices => NoticesTab(workspace: ws),
          PendingCategory.applications => ApplicationsTab(workspace: ws),
          _ => DependenciesTab(workspace: ws),
        };
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.modulePendingItems),
        actions: <Widget>[
          if (_category == PendingCategory.notices && canBroadcast)
            IconButton(
              tooltip: l10n.pendingPublishNotice,
              icon: const Icon(LucideIcons.megaphone),
              onPressed: () => showNoticeEditor(context),
            ),
          if (_category == PendingCategory.dependencies && canAdd)
            PopupMenuButton<bool>(
              icon: const Icon(LucideIcons.plus),
              onSelected: (dependency) => showPendingEditor(
                context,
                PendingDraft(id: newRequestId(), dependency: dependency),
              ),
              itemBuilder: (_) => <PopupMenuEntry<bool>>[
                PopupMenuItem(
                  value: false,
                  child: Text(l10n.pendingAddPersonal),
                ),
                PopupMenuItem(
                  value: true,
                  child: Text(l10n.pendingPublishDependency),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: <Widget>[
          _CategoryDock(selected: _category, onSelect: _select),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  SkySemanticSpacing.screenPadding,
                  SkySpacing.s8,
                  SkySemanticSpacing.screenPadding,
                  SkySemanticSpacing.sectionGap +
                      MediaQuery.paddingOf(context).bottom,
                ),
                children: <Widget>[body],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 四类入口（等宽、可换行的大按钮，选中为主色）。
class _CategoryDock extends StatelessWidget {
  const _CategoryDock({required this.selected, required this.onSelect});

  final PendingCategory selected;
  final ValueChanged<PendingCategory> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SkySemanticSpacing.screenPadding,
        vertical: SkySpacing.s8,
      ),
      child: Row(
        spacing: SkySpacing.s8,
        children: <Widget>[
          for (final c in PendingCategory.values)
            Expanded(
              child: Semantics(
                selected: c == selected,
                button: true,
                child: Material(
                  color: c == selected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(SkyRadius.md),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(SkyRadius.md),
                    onTap: () => onSelect(c),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: SkyControlSize.buttonLarge,
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(SkySpacing.s4),
                          child: Text(
                            pendingCategoryLabel(c, l10n),
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: c == selected
                                  ? theme.colorScheme.onPrimary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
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

const String _module = "pendingItems";
const int _skeletonRows = 4;
