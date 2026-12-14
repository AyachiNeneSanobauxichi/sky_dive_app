import "dart:typed_data";

import "package:flutter/material.dart";
import "package:pdf/pdf.dart";
import "package:pdf/widgets.dart" as pw;
import "package:printing/printing.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/registration/data/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/statistics_sheets.dart";
import "package:sky_dive/features/statistics/widgets/statistics_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 收支打印（对齐 CC `StatisticsPrintOptions`）：可选表格 + 勾选的证据文件，
/// 合成一份 PDF 后打开打印预览。证据按原图 / 原 PDF 页追加，不用缩略图代替。
Future<void> showFinancePrintOptions(
  BuildContext context, {
  required FinanceReport report,
  required Future<Uint8List> Function(String fileId) loadFile,
}) {
  final files = <FinanceCell>[];
  final seen = <String>{};
  for (final m in report.metrics) {
    for (final c in m.cells) {
      final id = c.fileId;
      if (id != null && seen.add(id)) files.add(c);
    }
  }
  var includeTable = true;
  final selected = <String>{};
  var busy = false;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, setState) {
        final l10n = AppLocalizations.of(context);
        Future<void> print() async {
          final locale = Localizations.localeOf(context).toLanguageTag();
          setState(() => busy = true);
          try {
            final sources = <Uint8List>[
              for (final c in files)
                if (selected.contains(c.fileId)) await loadFile(c.fileId!),
            ];
            final table = includeTable
                ? await ConsentPdfBuilder.text(
                    financeTableText(report, l10n, locale),
                  )
                : null;
            final bytes = await composePdf(table: table, files: sources);
            if (!context.mounted) return;
            await showSkyDocumentViewer(
              context,
              title: l10n.financePrint,
              bytes: bytes,
              pdf: true,
            );
          } on Object catch (error) {
            if (context.mounted) {
              SkyToast.error(context, localizedFailureMessage(error, l10n));
            }
          } finally {
            if (context.mounted) setState(() => busy = false);
          }
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            MediaQuery.paddingOf(context).bottom + SkySpacing.s16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                l10n.financePrint,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.financePrintTable),
                value: includeTable,
                onChanged: busy
                    ? null
                    : (v) => setState(() => includeTable = v),
              ),
              if (files.isNotEmpty)
                Text(
                  l10n.financePrintFiles,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: <Widget>[
                    for (final c in files)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text("${c.fileName ?? ""} · ${c.day}"),
                        value: selected.contains(c.fileId),
                        onChanged: busy
                            ? null
                            : (v) => setState(
                                () => v == true
                                    ? selected.add(c.fileId!)
                                    : selected.remove(c.fileId),
                              ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: SkySpacing.s8),
              SkyButton(
                label: l10n.financePrint,
                isLoading: busy,
                onPressed: !includeTable && selected.isEmpty ? null : print,
              ),
            ],
          ),
        );
      },
    ),
  );
}

/// 收支表转文字（逐日列出各项金额与证据），供打印。
String financeTableText(
  FinanceReport report,
  AppLocalizations l10n,
  String locale,
) {
  final out = StringBuffer();
  for (var i = 0; i < report.days.length; i++) {
    out.writeln(report.days[i]);
    for (final m in report.metrics) {
      final c = m.cells[i];
      final evidence = <String?>[
        c.fileName,
        c.submittedBy,
      ].nonNulls.join(" / ");
      out.writeln(
        "  ${financeTitle(m, l10n)}: ${formatAmount(c.amount, locale)}"
        "${evidence.isEmpty ? "" : "（$evidence）"}",
      );
    }
    out
      ..writeln(
        "  ${l10n.financeNet}: ${formatAmount(report.total[i].amount, locale)}",
      )
      ..writeln();
  }
  return out.toString();
}

/// 把表格 PDF 与证据（PDF / 图片）合成一份：PDF 逐页栅格化后按页追加。
Future<Uint8List> composePdf({
  Uint8List? table,
  required List<Uint8List> files,
}) async {
  final document = pw.Document();
  Future<void> addPdf(Uint8List bytes) async {
    await for (final page in Printing.raster(bytes, dpi: _dpi)) {
      final png = await page.toPng();
      document.addPage(_imagePage(png));
    }
  }

  if (table != null) await addPdf(table);
  for (final f in files) {
    if (isPdfBytes(f)) {
      await addPdf(f);
    } else {
      document.addPage(_imagePage(f));
    }
  }
  return document.save();
}

pw.Page _imagePage(Uint8List image) => pw.Page(
  pageFormat: PdfPageFormat.a4,
  build: (_) =>
      pw.Center(child: pw.Image(pw.MemoryImage(image), fit: pw.BoxFit.contain)),
);

const double _dpi = 150;
