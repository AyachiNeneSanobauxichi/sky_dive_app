import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/registration/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 现场登记详情（对齐 CC `VisitorRegistrationDetail`）：顾客资料只读，
/// 「下一页」进入登记确认（称重 / 证件 / 条款 / 签名 / 支付）；到场或已入池时可修正资料。
class ParticipationDetailScreen extends ConsumerWidget {
  const ParticipationDetailScreen({super.key, required this.participationId});

  final String participationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final provider = registrationControllerProvider(participationId);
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
            CustomerLabel(name: BoneMock.name, cameras: 0, status: 1),
            for (var i = 0; i < _skeletonRows; i++)
              InfoRow(BoneMock.words(1), BoneMock.words(2)),
          ],
        ),
      );
    } else {
      final p = record.participation;
      final details = record.booking;
      final booking = details.booking;
      final admittedAt = p.admittedAt;
      body = RefreshIndicator(
        onRefresh: () =>
            ref.read(provider.notifier).refresh().catchError((Object _) {
              // 失败由错误态展示。
            }),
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
            ExpandableSummaryCard(
              header: CustomerLabel(
                name: booking.customerName,
                group: booking.groupName,
                cameras: details.info.cameraNumber,
                status: booking.bookingStatus,
                gender: details.info.gender,
                registered: p.paid,
              ),
              details: <Widget>[
                InfoRow(l10n.bookingGroup, booking.groupName),
                InfoRow(
                  l10n.bookingCancelFlag,
                  details.cancelDisabled
                      ? l10n.bookingCannotCancel
                      : l10n.bookingCanCancel,
                ),
                InfoRow(
                  l10n.bookingChangeCount,
                  booking.changeCount.toString(),
                ),
                InfoRow(
                  l10n.registrationRegisteredAt,
                  admittedAt == null
                      ? null
                      : "${BusinessTime.formatDate(admittedAt, locale)} "
                            "${BusinessTime.formatTime(admittedAt, locale)}",
                ),
                InfoRow(
                  l10n.bookingStatus,
                  participationStateLabel(p.state, l10n),
                ),
              ],
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            BookingInfoSections(details: details),
            SkyButton(
              label: l10n.registrationNext,
              variant: SkyButtonVariant.secondary,
              onPressed: () => context.push(
                context.childLocation(<String>[RoutePath.consentSegment]),
              ),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            Text(
              l10n.registrationProfileEditHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    final canEdit =
        record != null && canModify && record.participation.profileEditable;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.bookingTitle),
        actions: <Widget>[
          if (canEdit)
            TextButton(
              onPressed: () => context.push(
                context.childLocation(<String>[
                  RoutePath.participationEditSegment,
                ]),
              ),
              child: Text(l10n.commonEdit),
            ),
        ],
      ),
      body: body,
    );
  }
}

const int _skeletonRows = 8;
