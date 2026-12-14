import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/features/registration/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 支付（对齐 CC `ServiceVisitorStatusView`）：金额明细 → 确认已缴（书类已确认才可）；
/// 已缴可退款（二次确认，撤销付款确认并重置登记资料）。
class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key, required this.participationId});

  final String participationId;

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  bool _saving = false;

  /// 同一目标（缴 / 退）的重试复用请求号。
  String? _requestId;
  bool? _target;

  Future<void> _setPaid(bool paid) async {
    final l10n = AppLocalizations.of(context);
    if (_target != paid || _requestId == null) {
      _target = paid;
      _requestId = newRequestId();
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(registrationControllerProvider(widget.participationId).notifier)
          .setPaid(paid, _requestId!);
      _requestId = null;
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, paid ? l10n.paymentSaved : l10n.refundDone);
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirmRefund(String customerName) async {
    final l10n = AppLocalizations.of(context);
    HapticFeedback.mediumImpact();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(LucideIcons.undo2),
        title: Text(l10n.refund),
        content: Text("$customerName\n${l10n.refundConfirm}"),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.keepPayment),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.confirmRefund),
          ),
        ],
      ),
    );
    if (confirmed == true) await _setPaid(false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final provider = registrationControllerProvider(widget.participationId);
    final state = ref.watch(provider);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("registration", "modify") ?? false,
      ),
    );
    final record = state.value;

    final Widget body;
    if (record == null && state.hasError) {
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
    } else if (record == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              InfoRow(BoneMock.words(1), BoneMock.words(2)),
          ],
        ),
      );
    } else {
      final p = record.participation;
      final details = record.booking;
      final admittedAt = p.admittedAt;
      body = RefreshIndicator(
        onRefresh: () {
          ref.invalidate(giftSettlementProvider(p.bookingId));
          return ref.read(provider.notifier).refresh().catchError((Object _) {
            // 失败由错误态展示。
          });
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            CustomerLabel(
              name: p.customerName,
              group: details.booking.groupName,
              cameras: details.info.cameraNumber,
              status: details.booking.bookingStatus,
              gender: details.info.gender,
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            PaymentSummary(booking: details),
            if (p.paid) ...<Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    LucideIcons.circleCheck,
                    size: SkyIconSize.md,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: SkySpacing.s8),
                  Text(
                    l10n.bookingPaidLabel,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              InfoRow(
                l10n.registrationRegisteredAt,
                admittedAt == null
                    ? null
                    : "${BusinessTime.formatDate(admittedAt, locale)} "
                          "${BusinessTime.formatTime(admittedAt, locale)}",
              ),
              const SizedBox(height: SkySemanticSpacing.itemGap),
              SkyButton(
                label: l10n.returnToDetails,
                variant: SkyButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: SkySpacing.s8),
              SkyButton(
                label: l10n.refund,
                variant: SkyButtonVariant.danger,
                isLoading: _saving,
                onPressed: canModify && !_saving
                    ? () => _confirmRefund(p.customerName)
                    : null,
              ),
            ] else ...<Widget>[
              if (!p.documentsConfirmed)
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: SkySemanticSpacing.itemGap,
                  ),
                  child: Text(
                    l10n.documentsPending,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              SkyButton(
                label: l10n.confirmPaid,
                isLoading: _saving,
                onPressed:
                    canModify &&
                        p.documentsConfirmed &&
                        details.billingAmount != null &&
                        p.state != ParticipationState.withdrawn
                    ? () => _setPaid(true)
                    : null,
              ),
            ],
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.payment)),
      body: body,
    );
  }
}

const int _skeletonRows = 6;
