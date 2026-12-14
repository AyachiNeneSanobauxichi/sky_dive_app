import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）：按航班列出科目、结果、教练；
/// 全部打印；AFF 教练 / 教练且有 `registration.modify` 可添加。
class SchoolEvaluationsScreen extends ConsumerStatefulWidget {
  const SchoolEvaluationsScreen({super.key, required this.memberId});

  final String memberId;

  @override
  ConsumerState<SchoolEvaluationsScreen> createState() =>
      _SchoolEvaluationsScreenState();
}

class _SchoolEvaluationsScreenState
    extends ConsumerState<SchoolEvaluationsScreen> {
  bool _printing = false;

  /// 打印前重新读全量，避免打印到列表加载后又变化的旧数据。
  Future<void> _printAll() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _printing = true);
    try {
      final items = await ref
          .read(membersRepositoryProvider)
          .evaluations(widget.memberId);
      if (mounted) await printEvaluations(context, items);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final provider = schoolEvaluationsControllerProvider(widget.memberId);
    final state = ref.watch(provider);
    final canWrite = ref.watch(
      authControllerProvider.select((s) {
        final session = s.value?.sessionOrNull;
        if (session == null || !session.allows("registration", "modify")) {
          return false;
        }
        final ids = session.account.identities;
        return ids.contains(StaffIdentity.affInstructor) ||
            ids.contains(StaffIdentity.coach);
      }),
    );
    final items = state.value;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final List<Widget> rows;
    if (items == null && state.hasError) {
      rows = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(provider),
        ),
      ];
    } else if (items == null) {
      rows = <Widget>[
        Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(2)),
                  subtitle: Text(BoneMock.words(4)),
                ),
            ],
          ),
        ),
      ];
    } else if (items.isEmpty) {
      rows = <Widget>[
        SkyEmptyState(
          icon: LucideIcons.notebookPen,
          title: l10n.schoolEvaluationEmpty,
          description: l10n.schoolEvaluationFlightHint,
        ),
      ];
    } else {
      rows = <Widget>[
        for (final e in items)
          Card(
            key: ValueKey(e.id),
            margin: const EdgeInsets.only(bottom: SkySpacing.s8),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              title: Text(e.subject),
              subtitle: Text(
                "${e.businessDate} · ${l10n.schoolFlightNumber(e.flightNumber)}\n"
                "${e.result}\n${e.instructorName}",
                style: muted,
              ),
              isThreeLine: true,
              trailing: const Icon(LucideIcons.chevronRight),
              onTap: () => context.push(context.childLocation(<String>[e.id])),
            ),
          ),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.schoolEvaluations),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.schoolPrintAll,
            icon: const Icon(LucideIcons.printer),
            onPressed: (items?.isEmpty ?? true) || _printing ? null : _printAll,
          ),
          if (canWrite)
            IconButton(
              tooltip: l10n.schoolEvaluationAdd,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => context.push(
                context.childLocation(<String>[RoutePath.evaluationNewSegment]),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(provider.notifier).refresh().catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: rows,
        ),
      ),
    );
  }
}

const int _skeletonRows = 5;
