import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/statistics/controllers/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 收支对比（对齐 CC `StatisticsFinancialDiff`）：真实 / 修正两份收支矩阵上下排列，
/// 与对方不同的格子高亮；标题显示总金额差额绝对值。
class FinanceComparisonScreen extends ConsumerStatefulWidget {
  const FinanceComparisonScreen({super.key});

  @override
  ConsumerState<FinanceComparisonScreen> createState() =>
      _FinanceComparisonScreenState();
}

class _FinanceComparisonScreenState
    extends ConsumerState<FinanceComparisonScreen> {
  late Future<FinanceComparison> _future = _load();

  Future<FinanceComparison> _load() => ref
      .read(statisticsRepositoryProvider)
      .comparison(ref.read(statisticsRangeControllerProvider));

  void _reload() => setState(() => _future = _load());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return FutureBuilder<FinanceComparison>(
      future: _future,
      builder: (context, snapshot) {
        final value = snapshot.data;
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
                onRetry: _reload,
              ),
            ],
          );
        } else if (value == null || loading) {
          body = Skeletonizer(
            child: ListView(
              padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
              children: <Widget>[
                for (var i = 0; i < _skeletonRows; i++)
                  ListTile(title: Text(BoneMock.words(4))),
              ],
            ),
          );
        } else {
          Widget block(
            String title,
            Color color,
            FinanceReport report,
            FinanceReport other,
          ) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s8,
            children: <Widget>[
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(color: color),
              ),
              FinanceTable(report: report, comparison: other, highlight: color),
            ],
          );
          body = ListView(
            padding: EdgeInsets.fromLTRB(
              SkySemanticSpacing.screenPadding,
              SkySpacing.s16,
              SkySemanticSpacing.screenPadding,
              SkySemanticSpacing.sectionGap +
                  MediaQuery.paddingOf(context).bottom,
            ),
            children: <Widget>[
              block(
                l10n.statisticsOriginalData,
                theme.colorScheme.error,
                value.original,
                value.corrected,
              ),
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              block(
                l10n.statisticsCorrectedData,
                context.statusColors.success,
                value.corrected,
                value.original,
              ),
            ],
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Semantics(
              label: l10n.financeAbsoluteDifference,
              child: Text(
                value == null
                    ? l10n.statsCompare
                    : "¥${formatAmount(value.absoluteDifference, locale)}",
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: loading ? null : _reload,
                child: Text(l10n.statsCompare),
              ),
            ],
          ),
          body: body,
        );
      },
    );
  }
}

const int _skeletonRows = 8;
