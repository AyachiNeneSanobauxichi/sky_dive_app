import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/features/statistics/controllers/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 统一预览（对齐 CC `RemoteStatisticsSyncPreview(allDates: true)`）。
///
/// 永久清理全部日期的 flag5 业务数据 + 所选日期内的管理员操作记录。
/// 先看差异记录与清理范围，再二次确认；提交带预览令牌，过期预览会被服务端拒绝。
class SyncPreviewScreen extends ConsumerStatefulWidget {
  const SyncPreviewScreen({super.key});

  @override
  ConsumerState<SyncPreviewScreen> createState() => _SyncPreviewScreenState();
}

class _SyncPreviewScreenState extends ConsumerState<SyncPreviewScreen> {
  late Future<StatsSyncPreview> _future = _load();
  final String _requestId = newRequestId();
  bool _saving = false;

  Future<StatsSyncPreview> _load() => ref
      .read(statisticsRepositoryProvider)
      .unifyPreview(ref.read(statisticsRangeControllerProvider));

  String? _auditSummary(StatsSyncPreview p, AppLocalizations l10n) {
    final from = p.auditFrom;
    final to = p.auditTo;
    final count = p.administratorRecordCount;
    if (from == null || to == null || count == null) return null;
    return l10n.statsAuditCleanup(from, to, count);
  }

  Future<void> _unify(StatsSyncPreview preview) async {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.statsUnify),
        content: Text(
          <String?>[
            l10n.statsUnifyHint,
            _auditSummary(preview, l10n),
          ].nonNulls.join("\n\n"),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.statsUnify),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(statisticsControllerProvider.notifier)
          .unify(preview, _requestId);
      if (!mounted) return;
      HapticFeedback.heavyImpact();
      SkyToast.success(context, l10n.statsSyncCompleted);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return PopScope(
      canPop: !_saving,
      child: FutureBuilder<StatsSyncPreview>(
        future: _future,
        builder: (context, snapshot) {
          final p = snapshot.data;
          final loading = snapshot.connectionState != ConnectionState.done;
          final Widget body;
          if (snapshot.hasError && !loading) {
            body = ListView(
              padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
              children: <Widget>[
                SkyRetryCard(
                  message: localizedFailureMessage(snapshot.error!, l10n),
                  retryLabel: l10n.commonRetry,
                  isRetrying: loading,
                  onRetry: () => setState(() => _future = _load()),
                ),
              ],
            );
          } else if (p == null || loading) {
            body = Skeletonizer(
              child: ListView(
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                children: <Widget>[
                  for (var i = 0; i < _skeletonRows; i++)
                    ListTile(
                      title: Text(BoneMock.words(3)),
                      subtitle: Text(BoneMock.words(2)),
                    ),
                ],
              ),
            );
          } else {
            final audit = _auditSummary(p, l10n);
            final canUnify =
                p.records.isNotEmpty || (p.administratorRecordCount ?? 0) > 0;
            body = ListView(
              padding: EdgeInsets.fromLTRB(
                SkySemanticSpacing.screenPadding,
                SkySpacing.s16,
                SkySemanticSpacing.screenPadding,
                SkySemanticSpacing.sectionGap +
                    MediaQuery.paddingOf(context).bottom,
              ),
              children: <Widget>[
                Text(l10n.statsUnifyHint, style: theme.textTheme.bodyMedium),
                const SizedBox(height: SkySpacing.s8),
                Text(
                  l10n.statsDifferenceCount(p.records.length),
                  style: theme.textTheme.titleSmall,
                ),
                if (p.retainedCancelledSlots > 0)
                  Text(
                    l10n.statsRetainedParents(p.retainedCancelledSlots),
                    style: muted,
                  ),
                const SizedBox(height: SkySemanticSpacing.itemGap),
                InfoSection(
                  title: l10n.statsRecords,
                  children: <Widget>[
                    if (p.records.isEmpty)
                      Text(l10n.memberNoRecords, style: muted),
                    for (final r in p.records)
                      ListTile(
                        key: ValueKey("${r.kind}|${r.id}"),
                        contentPadding: EdgeInsets.zero,
                        title: Text(r.label),
                        subtitle: Text(
                          "${r.day} · ${recordKindLabel(r.kind, l10n)}",
                          style: muted,
                        ),
                      ),
                  ],
                ),
                if (audit != null)
                  InfoSection(
                    title: l10n.statsAuditTitle,
                    children: <Widget>[Text(audit)],
                  ),
                InfoSection(
                  title: null,
                  children: <Widget>[
                    InfoRow(
                      l10n.statsPlannedCustomers,
                      "${p.ordinary.plannedCustomers} / ${p.original.plannedCustomers}",
                    ),
                    InfoRow(
                      l10n.statsCompletedCustomers,
                      "${p.ordinary.completedCustomers} / ${p.original.completedCustomers}",
                    ),
                    Text(l10n.statsOrdinaryTrueOrder, style: muted),
                  ],
                ),
                SkyButton(
                  label: l10n.statsUnify,
                  isLoading: _saving,
                  onPressed: canUnify && !_saving ? () => _unify(p) : null,
                ),
              ],
            );
          }
          return Scaffold(
            appBar: AppBar(title: Text(l10n.statsUnify)),
            body: body,
          );
        },
      ),
    );
  }
}

const int _skeletonRows = 6;
