import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/statistics_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 收支矩阵（对齐 CC `StatisticsFinancialTable`）：行 = 日期，列 = 各收支项 + 总金额。
///
/// 自定义收支项额外有一列证据（文件名可点开、提交人、打印）。
/// 传入 [comparison] 时与对方逐格比较，不同的格子用 [highlight] 标出（对比页用）。
class FinanceTable extends StatelessWidget {
  const FinanceTable({
    super.key,
    required this.report,
    this.comparison,
    this.highlight,
    this.onEditCell,
    this.onOpenFile,
    this.onPrintFile,
  });

  final FinanceReport report;
  final FinanceReport? comparison;
  final Color? highlight;

  /// 非 null = 可编辑：点自定义项金额或「拍照或提交证据」录入。
  final void Function(FinanceMetric metric, FinanceCell cell)? onEditCell;
  final ValueChanged<FinanceCell>? onOpenFile;
  final ValueChanged<FinanceCell>? onPrintFile;

  bool _differs(String key, int index) {
    final other = comparison;
    if (other == null) return false;
    final day = report.days[index];
    final mine = report.metrics.firstWhere((m) => m.key == key).cells[index];
    final theirs = other.metrics
        .where((m) => m.key == key)
        .firstOrNull
        ?.cells
        .where((c) => c.day == day)
        .firstOrNull;
    return theirs?.amount != mine.amount;
  }

  bool _totalDiffers(int index) {
    final other = comparison;
    if (other == null) return false;
    final day = report.days[index];
    return other.total.where((c) => c.day == day).firstOrNull?.amount !=
        report.total[index].amount;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final mark = highlight ?? theme.colorScheme.primary;
    final header = theme.textTheme.labelLarge;
    final body = theme.textTheme.bodyMedium?.copyWith(
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );

    Widget cell(
      Widget child, {
      double width = _amountWidth,
      bool marked = false,
    }) => Container(
      width: width,
      constraints: const BoxConstraints(minHeight: SkyControlSize.minTapTarget),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: SkySpacing.s8),
      color: marked ? mark.withValues(alpha: _markAlpha) : null,
      child: child,
    );

    final columns = <TableColumnWidth>[
      const FixedColumnWidth(_dateWidth),
      for (final m in report.metrics) ...<TableColumnWidth>[
        const FixedColumnWidth(_amountWidth),
        if (m.custom) const FixedColumnWidth(_evidenceWidth),
      ],
      const FixedColumnWidth(_amountWidth),
    ];

    final rows = <TableRow>[
      TableRow(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        children: <Widget>[
          cell(Text(l10n.statsDate, style: header), width: _dateWidth),
          for (final m in report.metrics) ...<Widget>[
            cell(Text(financeTitle(m, l10n), style: header)),
            if (m.custom)
              cell(
                Text(
                  l10n.financeEvidenceOf(financeTitle(m, l10n)),
                  style: header,
                ),
                width: _evidenceWidth,
              ),
          ],
          cell(Text(l10n.financeNet, style: header)),
        ],
      ),
      for (var i = 0; i < report.days.length; i++)
        TableRow(
          children: <Widget>[
            cell(Text(report.days[i], style: body), width: _dateWidth),
            for (final m in report.metrics) ...<Widget>[
              _amountCell(
                cell,
                m,
                m.cells[i],
                body,
                locale,
                marked: _differs(m.key, i),
                markColor: mark,
              ),
              if (m.custom) _evidenceCell(context, cell, m, m.cells[i]),
            ],
            cell(
              Text(
                formatAmount(report.total[i].amount, locale),
                style: body?.copyWith(color: _totalDiffers(i) ? mark : null),
              ),
              marked: _totalDiffers(i),
            ),
          ],
        ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(SkySpacing.s8),
          child: Table(
            columnWidths: columns.asMap(),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: rows,
          ),
        ),
      ),
    );
  }

  Widget _amountCell(
    Widget Function(Widget, {double width, bool marked}) cell,
    FinanceMetric metric,
    FinanceCell value,
    TextStyle? style,
    String locale, {
    required bool marked,
    required Color markColor,
  }) {
    final text = Text(
      formatAmount(value.amount, locale),
      style: style?.copyWith(color: marked ? markColor : null),
    );
    final onEdit = onEditCell;
    if (onEdit == null || !metric.custom) return cell(text, marked: marked);
    return InkWell(
      onTap: () => onEdit(metric, value),
      child: cell(text, marked: marked),
    );
  }

  Widget _evidenceCell(
    BuildContext context,
    Widget Function(Widget, {double width, bool marked}) cell,
    FinanceMetric metric,
    FinanceCell value,
  ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final open = onOpenFile;
    final print = onPrintFile;
    final edit = onEditCell;
    return cell(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (value.fileId != null) ...<Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                    onPressed: open == null ? null : () => open(value),
                    child: Text(
                      value.fileName ?? l10n.financeEvidenceOf(""),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (print != null)
                  IconButton(
                    tooltip: l10n.financePrint,
                    icon: const Icon(LucideIcons.printer, size: SkyIconSize.sm),
                    onPressed: () => print(value),
                  ),
              ],
            ),
            if (value.submittedBy case final by?)
              Text(
                by,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
          if (edit != null)
            TextButton(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () => edit(metric, value),
              child: Text(l10n.financeSubmitEvidence),
            ),
        ],
      ),
      width: _evidenceWidth,
    );
  }
}

// 列宽（逻辑像素）：与 CC 一致，宽表横向滚动。
const double _dateWidth = 100;
const double _amountWidth = 130;
const double _evidenceWidth = 180;
const double _markAlpha = 0.12;
