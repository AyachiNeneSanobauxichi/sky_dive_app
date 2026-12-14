import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 申请详情与人工审核（对齐 CC `RemoteMemberApplicationView`）。
///
/// - 快照分组只读；附件点开查看（图片 / PDF）。
/// - 当前版本且有 `registration.modify` 时按模块审核：「整份书类」只能通过；
///   驳回必须写备注。同一份审核内容重试复用请求号，改任何一项就换新。
class MemberApplicationScreen extends ConsumerStatefulWidget {
  const MemberApplicationScreen({
    super.key,
    required this.memberId,
    required this.applicationId,
  });

  final String memberId;
  final String applicationId;

  @override
  ConsumerState<MemberApplicationScreen> createState() =>
      _MemberApplicationScreenState();
}

class _MemberApplicationScreenState
    extends ConsumerState<MemberApplicationScreen> {
  final _reason = TextEditingController();
  String _module = MemberModule.basicInfo;
  String _decision = MemberDecision.approved;
  String _requestId = newRequestId();
  bool _saving = false;
  String? _opening;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _changed(VoidCallback change) => setState(() {
    change();
    _requestId = newRequestId();
  });

  Future<void> _open(MemberFile file) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _opening = file.fileId);
    try {
      final bytes = await ref.read(
        memberFileProvider(widget.memberId, widget.applicationId, file).future,
      );
      if (!mounted) return;
      await showSkyDocumentViewer(
        context,
        title: file.fileName,
        bytes: bytes,
        pdf: file.contentType == _pdf,
      );
    } on Object {
      if (mounted) SkyToast.error(context, l10n.memberFileOpenError);
    } finally {
      if (mounted) setState(() => _opening = null);
    }
  }

  Future<void> _review() async {
    final l10n = AppLocalizations.of(context);
    final approve = _decision == MemberDecision.approved;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(approve ? l10n.memberApprove : l10n.memberReject),
        content: Text(memberModuleLabel(_module, l10n)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.commonSave),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(
            memberApplicationControllerProvider(
              widget.memberId,
              widget.applicationId,
            ).notifier,
          )
          .review(
            requestId: _requestId,
            module: _module,
            decision: _decision,
            reason: _reason.text,
          );
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.memberReviewSaved);
      _reason.clear();
      _requestId = newRequestId();
    } on Object catch (error) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = memberApplicationControllerProvider(
      widget.memberId,
      widget.applicationId,
    );
    final state = ref.watch(provider);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("registration", "modify") ?? false,
      ),
    );
    final view = state.value;

    final Widget body;
    if (view == null && state.hasError) {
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
    } else if (view == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                title: Text(BoneMock.words(2)),
                subtitle: Text(BoneMock.words(4)),
              ),
          ],
        ),
      );
    } else {
      body = RefreshIndicator(
        onRefresh: () =>
            ref.read(provider.notifier).refresh().catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: _content(context, view, canReview: canModify && view.current),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.memberApplicationDetails)),
      body: body,
    );
  }

  Widget _content(
    BuildContext context,
    MemberApplicationView view, {
    required bool canReview,
  }) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final detail = view.detail;
    final school = view.settlement.type == MemberType.school;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    String at(DateTime t) =>
        "${BusinessTime.formatDate(t, locale)} ${BusinessTime.formatTime(t, locale)}";

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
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
            InfoRow(l10n.memberVersion, detail.revision.toString()),
            if (detail.legacyReceipt) HintText(l10n.memberLegacyHint),
            if (!view.current) HintText(l10n.memberHistoricalHint),
          ],
        ),
        if (detail.snapshot case final snapshot?)
          MemberSnapshotSections(value: snapshot, school: school),
        if (detail.files.isNotEmpty)
          InfoSection(
            title: l10n.memberAttachments,
            children: <Widget>[
              for (final f in detail.files)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    f.contentType == _pdf
                        ? LucideIcons.fileText
                        : LucideIcons.image,
                  ),
                  title: Text(f.fileName),
                  subtitle: Text(
                    "${memberModuleLabel(f.category, l10n)} · ${formatBytes(f.byteSize)}",
                    style: muted,
                  ),
                  trailing: _opening == f.fileId
                      ? const SizedBox.square(
                          dimension: SkyIconSize.md,
                          child: CircularProgressIndicator(
                            strokeWidth: SkyBorderWidth.thick,
                          ),
                        )
                      : const Icon(LucideIcons.chevronRight),
                  onTap: _opening == null && !_saving ? () => _open(f) : null,
                ),
            ],
          ),
        if (canReview) _reviewSection(context, view),
        InfoSection(
          title: l10n.memberReviewHistory,
          children: <Widget>[
            if (view.reviews.isEmpty) HintText(l10n.memberNoRecords),
            for (final e in view.reviews)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: SkySpacing.s6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: SkySpacing.s4,
                  children: <Widget>[
                    Text(
                      "${memberModuleLabel(e.module, l10n)} · ${memberDecisionLabel(e.decision, l10n)}",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: e.approved ? null : theme.colorScheme.error,
                      ),
                    ),
                    if (e.reason.isNotEmpty) Text(e.reason),
                    Text("${e.actorName} · ${at(e.completedAt)}", style: muted),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _reviewSection(BuildContext context, MemberApplicationView view) {
    final l10n = AppLocalizations.of(context);
    final modules = MemberModule.reviewable(view.settlement.type);
    if (!modules.contains(_module)) _module = modules.first;
    final key = MemberModule.reviewKey(_module);
    final reason = _reason.text;
    final rejecting = _decision == MemberDecision.rejected;
    final valid =
        reason.length <= MemberRules.maxReasonLength &&
        !(rejecting && reason.trim().isEmpty);

    return InfoSection(
      title: l10n.memberReview,
      children: <Widget>[
        const SizedBox(height: SkySpacing.s8),
        DropdownButtonFormField<String>(
          initialValue: _module,
          decoration: InputDecoration(labelText: l10n.memberReviewModule),
          items: <DropdownMenuItem<String>>[
            for (final m in modules)
              DropdownMenuItem<String>(
                value: m,
                child: Text(memberModuleLabel(m, l10n)),
              ),
          ],
          onChanged: _saving
              ? null
              : (m) => _changed(() {
                  _module = m!;
                  // 整份书类只能确认通过。
                  if (m == MemberModule.document) {
                    _decision = MemberDecision.approved;
                  }
                }),
        ),
        const SizedBox(height: SkySpacing.s12),
        SegmentedButton<String>(
          segments: <ButtonSegment<String>>[
            ButtonSegment<String>(
              value: MemberDecision.approved,
              label: Text(l10n.memberApproved),
            ),
            if (_module != MemberModule.document)
              ButtonSegment<String>(
                value: MemberDecision.rejected,
                label: Text(l10n.memberRejected),
              ),
          ],
          selected: <String>{_decision},
          showSelectedIcon: false,
          onSelectionChanged: _saving
              ? null
              : (s) => _changed(() => _decision = s.first),
        ),
        const SizedBox(height: SkySpacing.s12),
        TextField(
          controller: _reason,
          enabled: !_saving,
          maxLength: MemberRules.maxReasonLength,
          maxLines: null,
          decoration: InputDecoration(
            labelText: l10n.memberReviewNotes,
            helperText: rejecting ? l10n.memberRejectReasonRequired : null,
          ),
          onChanged: (_) => _changed(() {}),
        ),
        if (key != null)
          InfoRow(
            l10n.memberCurrentDecision,
            memberReviewStatusLabel(
              view.settlement.moduleReviews[key] ?? 0,
              l10n,
            ),
          ),
        const SizedBox(height: SkySpacing.s8),
        SkyButton(
          label: l10n.commonSave,
          isLoading: _saving,
          onPressed: valid ? _review : null,
        ),
        const SizedBox(height: SkySpacing.s8),
      ],
    );
  }
}

const String _pdf = "application/pdf";
const int _skeletonRows = 8;
