import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 会员详情（对齐 CC `RemoteMemberDetailView`）：姓名与设施使用号、资格与当天健康、
/// 禁飞与学习评价入口、已成立权益、本次申请与审核、前台缴费、申请历史。
class MemberDetailScreen extends ConsumerWidget {
  const MemberDetailScreen({super.key, required this.memberId});

  final String memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(memberOverviewControllerProvider(memberId));
    final person = ref
        .watch(memberEligibilityControllerProvider(memberId))
        .value;
    final overview = state.value;
    final canNoFly = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.allows(_noFlyModule, _useOp) ?? false,
      ),
    );
    void open(List<String> segments) =>
        context.push(context.childLocation(segments));

    final Widget body;
    if (overview == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () =>
                ref.invalidate(memberOverviewControllerProvider(memberId)),
          ),
        ],
      );
    } else if (overview == null) {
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
      final s = overview.settlement;
      final latest = overview.applications.firstOrNull;
      final current =
          latest != null && latest.revision == s.applicationRevision;
      body = RefreshIndicator(
        onRefresh: () => ref
            .read(memberOverviewControllerProvider(memberId).notifier)
            .refresh()
            .catchError((Object _) {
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
            InfoSection(
              title: null,
              children: <Widget>[
                InfoRow(l10n.memberName, person?.name),
                InfoRow(l10n.memberFacilityNumber, person?.loginNo),
                InfoRow(
                  l10n.memberRegistrationType,
                  memberTypeLabel(s.type, l10n),
                ),
              ],
            ),
            SkySettingsSection(
              title: l10n.memberServices,
              children: <Widget>[
                SkyOptionTile(
                  icon: LucideIcons.heartPulse,
                  label: l10n.memberEligibility,
                  onTap: () => open(<String>[RoutePath.eligibilitySegment]),
                ),
                if (canNoFly)
                  SkyOptionTile(
                    icon: LucideIcons.shieldBan,
                    label: l10n.moduleNoFly,
                    onTap: () => open(<String>[RoutePath.noFlySegment]),
                  ),
                // 学习历史不因学员转为独立跳伞员而隐藏。
                SkyOptionTile(
                  icon: LucideIcons.notebookPen,
                  label: l10n.schoolEvaluations,
                  onTap: () => open(<String>[RoutePath.evaluationsSegment]),
                ),
              ],
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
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
                if (s.legacyReviewRequired) HintText(l10n.memberLegacyHint),
              ],
            ),
            // 只有最新申请就是当前结算版本时，才能审核与确认缴费。
            if (current) ...<Widget>[
              SkySettingsSection(
                title: l10n.memberCurrentApplication,
                children: <Widget>[
                  SkyOptionTile(
                    icon: LucideIcons.fileCheck,
                    label: l10n.memberApplicationDetails,
                    onTap: () => open(<String>[
                      RoutePath.applicationsSegment,
                      latest.applicationId,
                    ]),
                  ),
                  SkyOptionTile(
                    icon: LucideIcons.wallet,
                    label: l10n.memberPayment,
                    onTap: () => open(<String>[RoutePath.memberPaymentSegment]),
                  ),
                ],
              ),
              const SizedBox(height: SkySemanticSpacing.sectionGap),
            ],
            if (overview.applications.isNotEmpty)
              SkySettingsSection(
                title: l10n.memberVersions,
                children: <Widget>[
                  for (final a in overview.applications)
                    SkyOptionTile(
                      icon: LucideIcons.fileText,
                      label:
                          "${a.isRegister ? l10n.memberNewApplication : l10n.memberUpdatedApplication} · ${a.revision}",
                      description: <String>[
                        "${BusinessTime.formatDate(a.submittedAt, locale)} "
                            "${BusinessTime.formatTime(a.submittedAt, locale)}",
                        if (a.legacyReceipt) l10n.memberLegacyHint,
                      ].join("\n"),
                      onTap: () => open(<String>[
                        RoutePath.applicationsSegment,
                        a.applicationId,
                      ]),
                    ),
                ],
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(person?.preferredName ?? l10n.memberQuery)),
      body: body,
    );
  }
}

const int _skeletonRows = 8;

const String _noFlyModule = "noFly";
const String _useOp = "use";
