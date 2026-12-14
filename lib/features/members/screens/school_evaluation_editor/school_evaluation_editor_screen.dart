import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 添加学习评价（对齐 CC `SchoolEvaluationEditor`）。
///
/// 只能选本人担任主 / 副教练、学员实际参加且已完成的航班；选航班带出科目。
/// 保存后永久保留，不覆盖已有评价。同一份内容重试复用请求号。
class SchoolEvaluationEditorScreen extends ConsumerStatefulWidget {
  const SchoolEvaluationEditorScreen({super.key, required this.memberId});

  final String memberId;

  @override
  ConsumerState<SchoolEvaluationEditorScreen> createState() =>
      _SchoolEvaluationEditorScreenState();
}

class _SchoolEvaluationEditorScreenState
    extends ConsumerState<SchoolEvaluationEditorScreen> {
  final _subject = TextEditingController();
  final _result = TextEditingController();
  final _minutes = TextEditingController();
  final _comments = TextEditingController();

  SchoolEvaluationDraft _draft = const SchoolEvaluationDraft();
  bool _initialized = false;
  bool _saving = false;
  String _requestId = newRequestId();
  SchoolEvaluationDraft? _requestFor;

  @override
  void dispose() {
    _subject.dispose();
    _result.dispose();
    _minutes.dispose();
    _comments.dispose();
    super.dispose();
  }

  /// 科目由航班带出，不算用户输入；只有结果、学时、评价有内容才需要确认放弃。
  bool get _dirty =>
      _draft.result.isNotEmpty ||
      _draft.comments.isNotEmpty ||
      _draft.minutes != null;

  void _pick(SchoolEvaluationCandidate? flight) {
    final subject = flight?.subject ?? "";
    _subject.text = subject;
    setState(
      () => _draft = _draft.copyWith(
        flightId: flight?.flightId,
        subject: subject,
      ),
    );
  }

  Future<void> _save(SchoolEvaluationCandidate flight) async {
    final l10n = AppLocalizations.of(context);
    if (_requestFor != _draft) {
      _requestFor = _draft;
      _requestId = newRequestId();
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(schoolEvaluationsControllerProvider(widget.memberId).notifier)
          .add(requestId: _requestId, flight: flight, draft: _draft);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.schoolEvaluationSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      HapticFeedback.mediumImpact();
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = schoolEvaluationCandidatesProvider(widget.memberId);
    final state = ref.watch(provider);
    final person = ref
        .watch(memberEligibilityControllerProvider(widget.memberId))
        .value;
    final candidates = state.value;
    // 首次拿到候选航班时默认选第一班（CC 同款）。
    if (candidates != null && !_initialized) {
      _initialized = true;
      final first = candidates.firstOrNull;
      if (first != null) {
        _draft = _draft.copyWith(
          flightId: first.flightId,
          subject: first.subject,
        );
        _subject.text = first.subject;
      }
    }
    final selected = candidates
        ?.where((c) => c.flightId == _draft.flightId)
        .firstOrNull;

    final Widget body;
    if (candidates == null && state.hasError) {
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
    } else if (candidates == null) {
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
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          InfoSection(
            title: null,
            children: <Widget>[InfoRow(l10n.memberName, person?.name)],
          ),
          if (candidates.isEmpty)
            HintText(l10n.schoolEvaluationNoFlight)
          else
            DropdownButtonFormField<String>(
              initialValue: selected?.flightId,
              decoration: InputDecoration(
                labelText: l10n.schoolEvaluationFlight,
              ),
              hint: Text(l10n.commonPleaseSelect),
              items: <DropdownMenuItem<String>>[
                for (final c in candidates)
                  DropdownMenuItem<String>(
                    value: c.flightId,
                    child: Text(
                      "${c.businessDate} · ${l10n.schoolFlightNumber(c.flightNumber)}",
                    ),
                  ),
              ],
              onChanged: _saving
                  ? null
                  : (id) => _pick(
                      candidates.where((c) => c.flightId == id).firstOrNull,
                    ),
            ),
          HintText(l10n.schoolEvaluationFlightHint),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          TextField(
            controller: _subject,
            enabled: !_saving,
            maxLength: MemberRules.maxSubjectLength,
            maxLines: null,
            decoration: InputDecoration(
              labelText: l10n.schoolEvaluationSubject,
            ),
            onChanged: (v) =>
                setState(() => _draft = _draft.copyWith(subject: v)),
          ),
          TextField(
            controller: _result,
            enabled: !_saving,
            maxLength: MemberRules.maxSubjectLength,
            maxLines: null,
            decoration: InputDecoration(labelText: l10n.schoolEvaluationResult),
            onChanged: (v) =>
                setState(() => _draft = _draft.copyWith(result: v)),
          ),
          TextField(
            controller: _minutes,
            enabled: !_saving,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              labelText: l10n.schoolEvaluationMinutes,
            ),
            onChanged: (v) => setState(
              () => _draft = _draft.copyWith(minutes: int.tryParse(v)),
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          TextField(
            controller: _comments,
            enabled: !_saving,
            maxLength: MemberRules.maxCommentsLength,
            minLines: _commentLines,
            maxLines: null,
            decoration: InputDecoration(
              labelText: l10n.schoolEvaluationComments,
              alignLabelWithHint: true,
            ),
            onChanged: (v) =>
                setState(() => _draft = _draft.copyWith(comments: v)),
          ),
          HintText(l10n.schoolEvaluationPermanent),
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          SkyButton(
            label: l10n.commonSave,
            isLoading: _saving,
            onPressed: selected != null && _draft.valid
                ? () => _save(selected)
                : null,
          ),
        ],
      );
    }

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.schoolEvaluationAdd)),
        body: body,
      ),
    );
  }
}

const int _skeletonRows = 5;
const int _commentLines = 5;
