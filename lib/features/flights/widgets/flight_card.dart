import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/roster_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 航班卡（对齐 CC `FlightCardLayout`）：航班号 · 移动倒计时 · 起飞时刻，
/// 下面是机型 / FH、人数 / 载重、人员分布与预计降落。
///
/// [roster] 为 null 表示名单没读到，相关数字显示"—"而不是拿容量冒充。
class FlightCard extends StatelessWidget {
  const FlightCard({
    super.key,
    required this.flight,
    required this.roster,
    required this.onTap,
    this.onEdit,
  });

  final Flight flight;
  final Roster? roster;
  final VoidCallback onTap;

  /// 可编辑时（计划中、今天、有修改权限）才给铅笔按钮。
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final roster = this.roster;
    String count(int Function(Roster r) pick) =>
        roster == null ? missingValue : pick(roster).toString();
    String time(DateTime? at) =>
        at == null ? missingValue : BusinessTime.formatTime(at, locale);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SkySemanticSpacing.cardPadding,
            SkySpacing.s12,
            SkySpacing.s4,
            SkySpacing.s4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s6,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: SkySpacing.s12),
                child: _Header(flight: flight, time: time),
              ),
              Text(
                "${flight.aircraftName} · "
                "${l10n.flightHeightValue(flight.flightHeight.toString())}",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              DefaultTextStyle.merge(
                style: muted,
                child: Wrap(
                  spacing: SkySpacing.s20,
                  runSpacing: SkySpacing.s4,
                  children: <Widget>[
                    _Stat(
                      icon: LucideIcons.users,
                      label: l10n.flightPeople,
                      value:
                          "${count((r) => r.validation.boardingCount)}"
                          "/${flight.maximumPeople}",
                    ),
                    _Stat(
                      icon: LucideIcons.weight,
                      label: l10n.flightMaximumLoad,
                      value: l10n.unitKg(
                        roster == null
                            ? missingValue
                            : formatMeasure(roster.validation.loadKg),
                      ),
                    ),
                  ],
                ),
              ),
              DefaultTextStyle.merge(
                style: muted,
                child: Wrap(
                  spacing: SkySpacing.s20,
                  runSpacing: SkySpacing.s4,
                  children: <Widget>[
                    _Stat(
                      icon: LucideIcons.usersRound,
                      label: l10n.flightCustomers,
                      value: count(
                        (r) => r.countKind(RosterMemberKind.visitor),
                      ),
                    ),
                    _Stat(
                      icon: LucideIcons.user,
                      label: l10n.flightTandem,
                      value: count(
                        (r) => r.countIdentity(const <String>{
                          StaffIdentity.tandemInstructor,
                        }),
                      ),
                    ),
                    _Stat(
                      icon: LucideIcons.camera,
                      label: l10n.flightPhotographers,
                      value: count(
                        (r) => r.countIdentity(const <String>{
                          StaffIdentity.photographer,
                        }),
                      ),
                    ),
                  ],
                ),
              ),
              if (flight.expectedReturnAt != null)
                Text(
                  l10n.flightReturnAt(time(flight.expectedReturnAt)),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: muted,
                      child: Wrap(
                        spacing: SkySpacing.s20,
                        children: <Widget>[
                          _Stat(
                            icon: LucideIcons.userCheck,
                            label: l10n.flightInstructors,
                            value: count(
                              (r) => r.countIdentity(const <String>{
                                StaffIdentity.affInstructor,
                                StaffIdentity.coach,
                              }),
                            ),
                          ),
                          _Stat(
                            icon: LucideIcons.graduationCap,
                            label: l10n.flightStudents,
                            value: count(
                              (r) => r.countKind(RosterMemberKind.school),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (onEdit != null)
                    IconButton(
                      onPressed: onEdit,
                      tooltip: l10n.commonEdit,
                      icon: const Icon(
                        LucideIcons.pencil,
                        size: SkyIconSize.md,
                      ),
                    )
                  else
                    const SizedBox(height: SkyControlSize.minTapTarget),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 卡头：有倒计时的航班两行（号 · 倒计时 · 起飞 / 进行中 · 移动时刻），
/// 没有的一行半（对齐 CC 两种卡头）。
class _Header extends ConsumerWidget {
  const _Header({required this.flight, required this.time});

  final Flight flight;
  final String Function(DateTime? at) time;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    // 只有需要倒计时的卡才订阅秒表：已完成 / 取消的卡不跟着每秒重建。
    final hasCountdown = flight.countdownAt(DateTime.now()) != null;
    final now = hasCountdown
        ? ref.watch(secondClockProvider).value ?? DateTime.now()
        : DateTime.now();
    final countdown = flight.countdownAt(now);

    final code = Text(
      flight.code,
      style: theme.textTheme.titleMedium?.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
    );
    final departure = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: SkySpacing.s8,
      children: <Widget>[
        Text(
          time(flight.departureAt),
          style: theme.textTheme.titleLarge?.copyWith(
            fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          ),
        ),
        Icon(
          LucideIcons.chevronRight,
          size: SkyIconSize.sm,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ],
    );
    final movement = Text(
      l10n.flightMovementAt(time(flight.movementAt)),
      style: theme.textTheme.labelSmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );

    if (countdown == null) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(child: code),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: SkySpacing.s4,
            children: <Widget>[departure, movement],
          ),
        ],
      );
    }

    return Column(
      spacing: SkySpacing.s4,
      children: <Widget>[
        Row(
          children: <Widget>[
            code,
            Expanded(
              child: Center(
                child: Semantics(
                  label: l10n.flightMovementTime,
                  child: Text(
                    countdown.text,
                    maxLines: 1,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: countdown.isOverdue
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurface,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            departure,
          ],
        ),
        Row(
          children: <Widget>[
            if (countdown.isInProgress)
              Text(
                l10n.flightInProgress,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: context.statusColors.success,
                ),
              ),
            const Spacer(),
            movement,
          ],
        ),
      ],
    );
  }
}

/// 图标 + 数字；图标的含义交给读屏标签。
class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      value: value,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: SkySpacing.s4,
        children: <Widget>[
          Icon(icon, size: SkyIconSize.xs),
          Text(
            value,
            style: const TextStyle(
              fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
