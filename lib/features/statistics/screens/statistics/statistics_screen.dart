import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:share_plus/share_plus.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/statistics/controllers/index.dart";
import "package:sky_dive/features/statistics/data/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 统计（对齐 CC `RemoteStatisticsView`）。
///
/// - 管理模式下可切换真实 / 修正口径；不限期间的账号可改日期段（默认本周）。
/// - 汇总、按员工分组的各身份指标（修正口径 + `statistics.modify` + 管理模式可人工调整）。
/// - 收支矩阵：自定义收支项可录入金额与证据；支出单价；打印；下载 CSV 分享。
/// - 对比：真实 / 修正两份收支并排，差异高亮。超管在修正口径下可「统一」。
class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen> {
  bool _busy = false;

  /// 人工调整：同一行同一组数值重试复用请求号。
  String _displayRequestId = newRequestId();
  Object? _displayRequestFor;

  StatisticsController get _controller =>
      ref.read(statisticsControllerProvider.notifier);

  Future<void> _run(Future<void> Function() action, {String? success}) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await action();
      if (mounted && success != null) {
        HapticFeedback.lightImpact();
        SkyToast.success(context, success);
      }
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickRange(StatisticsRange range) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
      initialDateRange: DateTimeRange(
        start: BusinessTime.dateOf(range.from)!,
        end: BusinessTime.dateOf(range.to)!,
      ),
      helpText: l10n.statsDateRange,
      saveText: l10n.statsApply,
      fieldStartLabelText: l10n.statsStartDate,
      fieldEndLabelText: l10n.statsEndDate,
    );
    if (picked == null) return;
    ref
        .read(statisticsRangeControllerProvider.notifier)
        .set(
          StatisticsRange(
            from: BusinessTime.keyOf(picked.start),
            to: BusinessTime.keyOf(picked.end),
          ),
        );
  }

  Future<void> _download() => _run(() async {
    final file = await ref
        .read(statisticsRepositoryProvider)
        .export(ref.read(statisticsRangeControllerProvider));
    await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[
          XFile.fromData(
            Uint8List.fromList(utf8.encode(file.content)),
            mimeType: _csv,
            name: file.filename,
          ),
        ],
        fileNameOverrides: <String>[file.filename],
      ),
    );
  });

  Future<void> _editLine(StaffStatLine line, String title) {
    final l10n = AppLocalizations.of(context);
    return showStatValueEditor(
      context,
      line: line,
      title: title,
      save: (values) async {
        final key = (line, values.toString());
        if (_displayRequestFor != key) {
          _displayRequestFor = key;
          _displayRequestId = newRequestId();
        }
        await _controller.saveDisplayValues(
          line,
          requestId: _displayRequestId,
          values: values,
        );
        if (mounted) SkyToast.success(context, l10n.statsValueSaved);
      },
    );
  }

  Future<void> _editCell(FinanceMetric metric, FinanceCell cell) {
    final l10n = AppLocalizations.of(context);
    // 同一份证据重试复用上传 id（服务端幂等），换文件就换新。
    var uploadId = newRequestId();
    FinanceAttachment? uploadedFor;
    return showFinanceEntryEditor(
      context,
      metric: metric,
      cell: cell,
      save: (amount, file) async {
        if (file != null && !identical(file, uploadedFor)) {
          uploadedFor = file;
          uploadId = newRequestId();
        }
        await _controller.saveEntry(
          metric,
          cell,
          amount: amount,
          attachment: file,
          uploadId: uploadId,
        );
        if (mounted) SkyToast.success(context, l10n.financeSaved);
      },
    );
  }

  Future<void> _openFile(FinanceCell cell) => _run(() async {
    final bytes = await ref
        .read(statisticsRepositoryProvider)
        .file(cell.fileId!);
    if (!mounted) return;
    await showSkyDocumentViewer(
      context,
      title: cell.fileName ?? "",
      bytes: bytes,
      pdf: isPdfBytes(bytes),
    );
  });

  Future<void> _printFile(FinanceCell cell) => _run(() async {
    final bytes = await ref
        .read(statisticsRepositoryProvider)
        .file(cell.fileId!);
    final pdf = await composePdf(files: <Uint8List>[bytes]);
    if (!mounted) return;
    await showSkyDocumentViewer(
      context,
      title: cell.fileName ?? "",
      bytes: pdf,
      pdf: true,
    );
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final languageCode = Localizations.localeOf(context).languageCode;
    final state = ref.watch(statisticsControllerProvider);
    final range = ref.watch(statisticsRangeControllerProvider);
    final mode = ref.watch(operatorModeControllerProvider).value;
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final management = mode?.managementEnabled ?? false;
    final corrected = mode?.corrected ?? false;
    final canEditLines = corrected && management && allows("modify");
    final canEditFinance = management && allows("modify");
    final superAdmin = session?.account.isSuperAdministrator ?? false;
    final unlimited = allows("unlimited");
    final data = state.value;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    String identityLabel(String? code) => code == null
        ? l10n.statsAttendance
        : session?.identityLabel(code, languageCode) ?? code;
    String dateText(String key) =>
        BusinessTime.formatDate(BusinessTime.instantAt(key, 0, 0)!, locale);

    final children = <Widget>[
      if (management)
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.statisticsSwitch),
          value: corrected,
          onChanged: _busy || state.isLoading
              ? null
              : (v) => _run(() => _controller.setCorrected(corrected: v)),
        ),
      Text(
        corrected ? l10n.statisticsCorrectedData : l10n.statisticsOriginalData,
        style: muted,
      ),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(LucideIcons.calendar),
        title: Text("${dateText(range.from)} – ${dateText(range.to)}"),
        trailing: unlimited
            ? IconButton(
                tooltip: l10n.statsReset,
                icon: const Icon(LucideIcons.rotateCcw),
                onPressed: ref
                    .read(statisticsRangeControllerProvider.notifier)
                    .reset,
              )
            : null,
        onTap: unlimited ? () => _pickRange(range) : null,
      ),
      const SizedBox(height: SkySpacing.s8),
    ];

    if (data == null && state.hasError) {
      children.add(
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(statisticsControllerProvider),
        ),
      );
    } else if (data == null || (state.isLoading && !state.isRefreshing)) {
      children.add(
        Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(2)),
                  trailing: Text(BoneMock.words(1)),
                ),
            ],
          ),
        ),
      );
    } else {
      final byAccount = <String, List<StaffStatLine>>{};
      for (final line in data.report.staff) {
        byAccount
            .putIfAbsent(line.accountId, () => <StaffStatLine>[])
            .add(line);
      }
      final groups = byAccount.values.toList()
        ..sort((a, b) => a.first.name.compareTo(b.first.name));
      final finance = data.finance;
      children.addAll(<Widget>[
        StatisticsSummaryCard(summary: data.report.summary),
        for (final lines in groups)
          StaffStatCard(
            key: ValueKey(lines.first.accountId),
            lines: lines,
            identityLabel: identityLabel,
            onEdit: canEditLines && !_busy
                ? (line) => _editLine(
                    line,
                    "${line.name} · ${identityLabel(line.identity)}",
                  )
                : null,
          ),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(l10n.financeTable, style: theme.textTheme.titleSmall),
            ),
            if (canEditFinance)
              TextButton(
                onPressed: _busy
                    ? null
                    : () => showFinanceRateEditor(
                        context,
                        rates: finance.rates,
                        save: _controller.saveRates,
                      ),
                child: Text(l10n.financeRates),
              ),
          ],
        ),
        if (canEditFinance)
          Row(
            children: <Widget>[
              for (final direction in const <String>[
                FinanceCodes.income,
                FinanceCodes.expense,
              ])
                TextButton.icon(
                  onPressed: _busy
                      ? null
                      : () {
                          final id = newRequestId();
                          showFinanceItemEditor(
                            context,
                            direction: direction,
                            save: (name) => _controller.addItem(
                              id,
                              name: name,
                              direction: direction,
                            ),
                          );
                        },
                  icon: const Icon(LucideIcons.plus, size: SkyIconSize.md),
                  label: Text(
                    direction == FinanceCodes.income
                        ? l10n.financeAddIncome
                        : l10n.financeAddExpense,
                  ),
                ),
            ],
          ),
        const SizedBox(height: SkySpacing.s8),
        FinanceTable(
          report: finance,
          onEditCell: canEditFinance && !_busy ? _editCell : null,
          onOpenFile: _busy ? null : _openFile,
          onPrintFile: _busy ? null : _printFile,
        ),
        if (finance.missingPriceSnapshots > 0)
          Padding(
            padding: const EdgeInsets.only(top: SkySpacing.s8),
            child: Text(l10n.financeLegacyPrices, style: muted),
          ),
        const SizedBox(height: SkySpacing.s8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _busy
                ? null
                : () => showFinancePrintOptions(
                    context,
                    report: finance,
                    loadFile: ref.read(statisticsRepositoryProvider).file,
                  ),
            icon: const Icon(LucideIcons.printer, size: SkyIconSize.md),
            label: Text(l10n.financePrint),
          ),
        ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        SkyButton(
          label: l10n.statsDownload,
          isLoading: _busy,
          onPressed: _busy ? null : _download,
        ),
      ]);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleStatistics),
        actions: <Widget>[
          if (management)
            TextButton(
              onPressed: _busy
                  ? null
                  : () => context.push(
                      context.childLocation(<String>[
                        RoutePath.statsComparisonSegment,
                      ]),
                    ),
              child: Text(l10n.statsCompare),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _controller.refresh().catchError((Object _) {
          // 失败由错误态展示。
        }),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s8,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap,
          ),
          children: children,
        ),
      ),
      // 统一会永久删除数据：只给超管、且只在修正口径下出现。
      bottomNavigationBar: corrected && management && superAdmin
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  SkySemanticSpacing.screenPadding,
                  SkySpacing.s8,
                  SkySemanticSpacing.screenPadding,
                  SkySpacing.s8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: SkySpacing.s4,
                  children: <Widget>[
                    SkyButton(
                      label: l10n.statsUnify,
                      onPressed: _busy
                          ? null
                          : () => context.push(
                              context.childLocation(<String>[
                                RoutePath.statsUnifySegment,
                              ]),
                            ),
                    ),
                    Text(l10n.statsUnifyHint, style: muted),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}

const String _module = "statistics";
const String _csv = "text/csv";
const int _skeletonRows = 8;
const int _firstYear = 2020;
const int _lastYear = 2100;
