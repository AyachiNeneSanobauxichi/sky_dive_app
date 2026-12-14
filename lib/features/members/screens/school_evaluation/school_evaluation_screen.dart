import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 学习评价详情（对齐 CC `SchoolEvaluationDetail`），可单条打印。
class SchoolEvaluationScreen extends ConsumerWidget {
  const SchoolEvaluationScreen({
    super.key,
    required this.memberId,
    required this.evaluationId,
  });

  final String memberId;
  final String evaluationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final provider = schoolEvaluationProvider(memberId, evaluationId);
    final state = ref.watch(provider);
    final e = state.value;

    final Widget body;
    if (e == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(provider),
          ),
        ],
      );
    } else if (e == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(title: Text(BoneMock.words(3))),
          ],
        ),
      );
    } else {
      body = ListView(
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          InfoSection(
            title: null,
            children: <Widget>[
              InfoRow(l10n.memberName, e.studentName),
              InfoRow(l10n.memberFacilityNumber, e.loginNo),
              InfoRow(l10n.memberBusinessDate, e.businessDate),
              InfoRow(
                l10n.schoolEvaluationFlight,
                l10n.schoolFlightNumber(e.flightNumber),
              ),
              InfoRow(l10n.schoolEvaluationInstructor, e.instructorName),
            ],
          ),
          InfoSection(
            title: l10n.schoolEvaluationSubject,
            children: <Widget>[SelectableText(e.subject)],
          ),
          InfoSection(
            title: l10n.schoolEvaluationResult,
            children: <Widget>[
              SelectableText(e.result),
              InfoRow(l10n.schoolEvaluationMinutes, e.lessonMinutes.toString()),
            ],
          ),
          if (e.comments.isNotEmpty)
            InfoSection(
              title: l10n.schoolEvaluationComments,
              children: <Widget>[SelectableText(e.comments)],
            ),
          HintText(
            "${BusinessTime.formatDate(e.createdAt, locale)} "
            "${BusinessTime.formatTime(e.createdAt, locale)}",
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.schoolEvaluations),
        actions: <Widget>[
          if (e != null)
            IconButton(
              tooltip: l10n.schoolPrint,
              icon: const Icon(LucideIcons.printer),
              onPressed: () => printEvaluations(context, [e]),
            ),
        ],
      ),
      body: body,
    );
  }
}

const int _skeletonRows = 6;
