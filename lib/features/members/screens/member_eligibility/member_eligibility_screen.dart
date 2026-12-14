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

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
///
/// 业务日来自服务器；确认时冻结看到的版本。同一选择重试复用请求号，改选或刷新换新。
/// [admit] = 扫码进入且需放行：健康良好确认后重新核对资格，可入池即放行。
class MemberEligibilityScreen extends ConsumerStatefulWidget {
  const MemberEligibilityScreen({
    super.key,
    required this.memberId,
    this.admit = false,
  });

  final String memberId;
  final bool admit;

  @override
  ConsumerState<MemberEligibilityScreen> createState() =>
      _MemberEligibilityScreenState();
}

class _MemberEligibilityScreenState
    extends ConsumerState<MemberEligibilityScreen> {
  bool _saving = false;

  /// 待确认的选择及其请求号；看到的资格版本变化即作废。
  (bool, MemberEligibility, String, String)? _pending;

  Future<void> _record(MemberEligibility seen, bool healthy) async {
    final l10n = AppLocalizations.of(context);
    final pending = _pending;
    final reuse =
        pending != null && pending.$1 == healthy && pending.$2 == seen;
    final request = reuse
        ? pending
        : (healthy, seen, newRequestId(), newRequestId());
    _pending = request;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.memberTodayHealth),
        content: Text(
          healthy ? l10n.memberHealthGood : l10n.memberHealthUnwell,
        ),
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
          .read(memberEligibilityControllerProvider(widget.memberId).notifier)
          .recordHealth(
            seen: seen,
            healthy: healthy,
            requestId: request.$3,
            admitRequestId: widget.admit ? request.$4 : null,
          );
      _pending = null;
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.memberHealthSaved);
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
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final provider = memberEligibilityControllerProvider(widget.memberId);
    final state = ref.watch(provider);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("registration", "modify") ?? false,
      ),
    );
    final value = state.value;

    final Widget body;
    if (value == null && state.hasError) {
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
    } else if (value == null) {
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
      final statusColor = value.eligibleForPool
          ? context.statusColors.success
          : theme.colorScheme.error;
      final health = value.health;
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
            InfoSection(
              title: null,
              children: <Widget>[
                InfoRow(l10n.memberName, value.preferredName),
                InfoRow(l10n.memberFacilityNumber, value.loginNo),
              ],
            ),
            InfoSection(
              title: l10n.memberEligibility,
              children: <Widget>[
                InfoRow(l10n.memberBusinessDate, value.businessDate),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: SkySpacing.s6),
                  child: Row(
                    spacing: SkySpacing.s8,
                    children: <Widget>[
                      Icon(
                        value.eligibleForPool
                            ? LucideIcons.circleCheck
                            : LucideIcons.circleX,
                        color: statusColor,
                        size: SkyIconSize.md,
                      ),
                      Expanded(
                        child: Text(
                          value.eligibleForPool
                              ? l10n.memberEligibilityReady
                              : l10n.memberEligibilityBlocked,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                for (final issue in value.issues)
                  HintText("• ${memberIssueLabel(issue, l10n)}"),
                HintText(l10n.memberEligibilityHint),
              ],
            ),
            InfoSection(
              title: l10n.memberTodayHealth,
              children: <Widget>[
                if (health == null)
                  HintText(l10n.memberHealthMissing)
                else ...<Widget>[
                  Text(
                    health.healthy
                        ? l10n.memberHealthGood
                        : l10n.memberHealthUnwell,
                    style: theme.textTheme.bodyMedium,
                  ),
                  HintText(
                    "${BusinessTime.formatDate(health.confirmedAt, locale)} "
                    "${BusinessTime.formatTime(health.confirmedAt, locale)}",
                  ),
                  if (value.healthStale)
                    HintText(
                      l10n.memberHealthStale,
                      color: theme.colorScheme.error,
                    ),
                ],
                if (canModify) ...<Widget>[
                  const SizedBox(height: SkySpacing.s8),
                  SkyButton(
                    label: l10n.memberHealthGood,
                    isLoading: _saving && _pending?.$1 == true,
                    onPressed: _saving ? null : () => _record(value, true),
                  ),
                  const SizedBox(height: SkySpacing.s8),
                  OutlinedButton(
                    onPressed: _saving ? null : () => _record(value, false),
                    child: Text(l10n.memberHealthUnwell),
                  ),
                  HintText(l10n.memberHealthHint),
                  const SizedBox(height: SkySpacing.s8),
                ],
              ],
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.memberEligibility)),
      body: body,
    );
  }
}

const int _skeletonRows = 6;
