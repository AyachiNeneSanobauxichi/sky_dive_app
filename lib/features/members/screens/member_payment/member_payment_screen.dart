import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/features/registration/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 前台缴费确认（对齐 CC `RemoteMemberPaymentView`）。
///
/// 只确认现场已缴；期限与是否赠送以服务器复核为准。书类未审完、礼品券无效、
/// 一项都没勾时不能确认。勾选或备注变化即换请求号；同内容重试复用。
class MemberPaymentScreen extends ConsumerStatefulWidget {
  const MemberPaymentScreen({super.key, required this.memberId});

  final String memberId;

  @override
  ConsumerState<MemberPaymentScreen> createState() =>
      _MemberPaymentScreenState();
}

class _MemberPaymentScreenState extends ConsumerState<MemberPaymentScreen> {
  final _note = TextEditingController();
  MemberPaymentDraft _draft = const MemberPaymentDraft();
  String _requestId = newRequestId();
  bool _saving = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _change(MemberPaymentDraft next) => setState(() {
    _draft = next;
    _requestId = newRequestId();
  });

  Future<void> _pay() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmPaid),
        content: Text(l10n.memberPaymentHint),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.confirmPaid),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(memberPaymentControllerProvider(widget.memberId).notifier)
          .settle(_draft, _requestId);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.memberPaymentSaved);
      _note.clear();
      setState(() {
        _draft = const MemberPaymentDraft();
        _requestId = newRequestId();
      });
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
    final provider = memberPaymentControllerProvider(widget.memberId);
    final state = ref.watch(provider);
    final canPay = ref.watch(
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
                subtitle: Text(BoneMock.words(3)),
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
        child: _content(context, view, canPay: canPay),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.memberPayment)),
      body: body,
    );
  }

  Widget _content(
    BuildContext context,
    MemberPaymentView view, {
    required bool canPay,
  }) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final s = view.settlement;
    final gift = s.giftCard;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Widget origin(MemberOrigin? o) => HintText(
      o == null
          ? l10n.memberMissingPrice
          : l10n.memberSourceVersion(o.revision),
    );
    Widget toggle(String label, bool value, ValueChanged<bool>? onChanged) =>
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label),
          value: value,
          onChanged: _saving ? null : onChanged,
        );
    final canConfirm =
        s.documentsApproved &&
        gift?.valid != false &&
        _draft.any &&
        _draft.note.length <= MemberRules.maxReasonLength;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        HintText(l10n.memberPaymentHint),
        const SizedBox(height: SkySpacing.s12),
        if (gift != null)
          InfoSection(
            title: l10n.memberGiftCards,
            children: <Widget>[
              InfoRow(
                l10n.giftCardOriginalAmount,
                yen(gift.grossAmount, locale),
              ),
              GiftCardBlock(card: gift),
              InfoRow(
                l10n.paymentTotal,
                yen(gift.payableAmount < 0 ? 0 : gift.payableAmount, locale),
              ),
            ],
          ),
        InfoSection(
          title: l10n.memberEntitlements,
          children: <Widget>[
            InfoRow(
              l10n.memberFacilityEnd,
              s.facilityEndDate ?? l10n.memberNotActive,
            ),
            InfoRow(
              l10n.memberInsuranceEnd,
              s.insuranceEndDate ?? l10n.memberNotActive,
            ),
            if (!s.documentsApproved) HintText(l10n.memberReviewBeforePay),
            if (s.legacyReviewRequired) HintText(l10n.memberLegacyHint),
          ],
        ),
        if (canPay)
          InfoSection(
            title: l10n.memberPayment,
            children: <Widget>[
              // 设施费只有独立跳伞员单独收；学员随课程。
              if (s.type == MemberType.funjump &&
                  s.facilityPending) ...<Widget>[
                toggle(
                  l10n.memberFacilityPaid,
                  _draft.facility,
                  s.facilityOrigin == null
                      ? null
                      : (v) => _change(_draft.copyWith(facility: v)),
                ),
                origin(s.facilityOrigin),
              ],
              if (s.coursePending) ...<Widget>[
                toggle(
                  l10n.memberCoursePaid,
                  _draft.course,
                  (v) => _change(_draft.copyWith(course: v)),
                ),
                if (s.giftPending) HintText(l10n.memberGiftHint),
                origin(s.courseOrigin),
              ],
              if (s.insurancePending) ...<Widget>[
                toggle(
                  l10n.memberInsurancePaid,
                  _draft.insurance,
                  s.insuranceOrigin == null
                      ? null
                      : (v) => _change(_draft.copyWith(insurance: v)),
                ),
                origin(s.insuranceOrigin),
              ],
              const SizedBox(height: SkySpacing.s8),
              TextField(
                controller: _note,
                enabled: !_saving,
                maxLength: MemberRules.maxReasonLength,
                decoration: InputDecoration(labelText: l10n.memberNote),
                onChanged: (v) => _change(_draft.copyWith(note: v)),
              ),
              const SizedBox(height: SkySpacing.s8),
              SkyButton(
                label: l10n.confirmPaid,
                isLoading: _saving,
                onPressed: canConfirm ? _pay : null,
              ),
              const SizedBox(height: SkySpacing.s8),
            ],
          ),
        InfoSection(
          title: l10n.memberPaymentHistory,
          children: <Widget>[
            if (view.events.isEmpty) HintText(l10n.memberNoRecords),
            for (final e in view.events)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: SkySpacing.s6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: SkySpacing.s4,
                  children: <Widget>[
                    Text(e.actorName, style: theme.textTheme.bodyMedium),
                    Text(
                      "${BusinessTime.formatDate(e.paidAt, locale)} "
                      "${BusinessTime.formatTime(e.paidAt, locale)}",
                      style: muted,
                    ),
                    if (e.giftActivated) Text(l10n.memberGiftConfirmed),
                    if (e.note.isNotEmpty) Text(e.note),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

const int _skeletonRows = 6;
