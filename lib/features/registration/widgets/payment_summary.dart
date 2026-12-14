import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/features/registration/widgets/registration_visuals.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 已付预约金的押金状态码。
const int _depositPaid = 2;

/// 支付金额区（对齐 CC）：套餐金额、预付款、礼品券核验、支付合计。
class PaymentSummary extends ConsumerWidget {
  const PaymentSummary({super.key, required this.booking});

  final BookingDetails booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final bookingId = booking.booking.bookingId;
    final gift = ref.watch(giftSettlementProvider(bookingId));
    final prepayment = booking.depositStatus == _depositPaid
        ? (booking.depositAmount ?? 0)
        : 0;
    final billing = booking.billingAmount;
    final total = billing == null
        ? null
        : (billing - prepayment < 0 ? 0 : billing - prepayment);

    return InfoSection(
      title: l10n.payment,
      children: <Widget>[
        InfoRow(
          l10n.packageAmount,
          yen(gift.value?.grossAmount ?? billing, locale),
        ),
        InfoRow(l10n.registrationPrepayment, yen(prepayment, locale)),
        if (gift.value case final card?) GiftCardBlock(card: card),
        if (gift.hasError)
          Text(
            localizedFailureMessage(gift.error!, l10n),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(top: SkySpacing.s8),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.paymentTotal,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              Text(
                yen(total, locale),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 礼品券核验结果（有效性、无效原因、本单抵扣、核验基准时间）。会员缴费页也复用。
class GiftCardBlock extends StatelessWidget {
  const GiftCardBlock({super.key, required this.card});

  final GiftSettlement card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final color = card.valid
        ? context.statusColors.success
        : theme.colorScheme.error;
    final reason = switch (card.reason) {
      "DELETED" => l10n.giftCardInvalidDeleted,
      "OUTSIDE_ORDER_VALIDITY" => l10n.giftCardInvalidOrder,
      _ => l10n.giftCardInvalidDisabled,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SkySpacing.s4,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                card.valid
                    ? LucideIcons.circleCheck
                    : LucideIcons.triangleAlert,
                size: SkyIconSize.sm,
                color: color,
              ),
              const SizedBox(width: SkySpacing.s4),
              Text(
                card.valid ? l10n.giftCardValid : l10n.giftCardInvalid,
                style: theme.textTheme.bodyMedium?.copyWith(color: color),
              ),
            ],
          ),
          if (!card.valid)
            Text(
              reason,
              style: theme.textTheme.bodySmall?.copyWith(color: color),
            ),
          InfoRow(
            l10n.giftCardDeduction,
            "−${yen(card.deductedAmount, locale)}",
          ),
          Text(
            l10n.giftCardOrderTime(
              "${BusinessTime.formatDate(card.orderAt, locale)} "
              "${BusinessTime.formatTime(card.orderAt, locale)}",
            ),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
