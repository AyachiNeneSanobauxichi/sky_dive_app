import "package:flutter/widgets.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/members/widgets/document_viewer.dart";
import "package:sky_dive/features/registration/data/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 学习评价打印（对齐 CC `SchoolEvaluationPrinter`）：排成 PDF 后打开打印预览。
Future<void> printEvaluations(
  BuildContext context,
  List<SchoolEvaluation> items,
) async {
  final first = items.firstOrNull;
  if (first == null) return;
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).toLanguageTag();
  final body = StringBuffer()
    ..writeln(l10n.schoolEvaluations)
    ..writeln("${first.studentName} · ${first.loginNo}")
    ..writeln();
  for (final e in items) {
    body
      ..writeln(
        "${e.businessDate} · ${l10n.schoolFlightNumber(e.flightNumber)} · ${e.subject}",
      )
      ..writeln("${l10n.schoolEvaluationInstructor}: ${e.instructorName}")
      ..writeln("${l10n.schoolEvaluationResult}: ${e.result}")
      ..writeln("${l10n.schoolEvaluationMinutes}: ${e.lessonMinutes}");
    if (e.comments.isNotEmpty) body.writeln(e.comments);
    body
      ..writeln(
        "${BusinessTime.formatDate(e.createdAt, locale)} "
        "${BusinessTime.formatTime(e.createdAt, locale)}",
      )
      ..writeln();
  }
  final bytes = await ConsentPdfBuilder.text(body.toString());
  if (!context.mounted) return;
  await showDocumentViewer(
    context,
    title: l10n.schoolEvaluations,
    bytes: bytes,
    pdf: true,
  );
}
