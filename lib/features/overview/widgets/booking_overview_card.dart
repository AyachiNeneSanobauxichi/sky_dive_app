import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/overview/controllers/index.dart";
import "package:sky_dive/features/overview/domain/index.dart";
import "package:sky_dive/features/overview/widgets/overview_section.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 未来预约概览（对齐 CC `reservationModule`）：四个汇总数字 + 未来 7 个有预约的营业日。
///
/// 四态：首次加载骨架 · 失败重试 · 有数据 · 日表为空（说明"近期没有预约"）。
/// 刷新时保留旧数字，不闪回骨架。
class BookingOverviewCard extends ConsumerWidget {
  const BookingOverviewCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(bookingOverviewProvider);

    final Widget body;
    if (overview.hasValue) {
      body = _OverviewBody(overview: overview.requireValue);
    } else if (overview.hasError) {
      body = SkyRetryCard(
        message: localizedFailureMessage(overview.error!, l10n),
        retryLabel: l10n.commonRetry,
        isRetrying: overview.isLoading,
        onRetry: () => ref.invalidate(bookingOverviewProvider),
      );
    } else {
      body = Skeletonizer(child: _OverviewBody(overview: _placeholder));
    }

    return OverviewSection(title: l10n.overviewBookingTitle, child: body);
  }
}

/// 骨架占位数据：只为撑出真实布局的形状。
final BookingOverview _placeholder = BookingOverview(
  future: const BookingCounts(people: 100, cameras: 10),
  month: const BookingCounts(people: 100, cameras: 10),
  days: <DailyBookingCounts>[
    for (var i = 0; i < _skeletonDays; i++)
      DailyBookingCounts(
        date: DateTime(_skeletonYear),
        counts: const BookingCounts(people: 10, cameras: 1),
      ),
  ],
);

const int _skeletonDays = 3;
const int _skeletonYear = 2026;

class _OverviewBody extends StatelessWidget {
  const _OverviewBody({required this.overview});

  final BookingOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.cardPadding,
      children: <Widget>[
        OverviewMetricGrid(
          children: <Widget>[
            OverviewMetric(
              icon: LucideIcons.users,
              label: l10n.overviewFutureTotal,
              value: number.format(overview.future.people),
              unit: l10n.overviewPersonTimes,
              emphasized: true,
            ),
            OverviewMetric(
              icon: LucideIcons.camera,
              label: l10n.overviewCameraTotal,
              value: number.format(overview.future.cameras),
              unit: l10n.overviewPersonTimes,
              emphasized: true,
            ),
            OverviewMetric(
              icon: LucideIcons.calendarCheck,
              label: l10n.overviewMonthTotal,
              value: number.format(overview.month.people),
              unit: l10n.overviewPersonTimes,
              emphasized: true,
            ),
            OverviewMetric(
              icon: LucideIcons.camera,
              label: l10n.overviewMonthCameraTotal,
              value: number.format(overview.month.cameras),
              unit: l10n.overviewPersonTimes,
              emphasized: true,
            ),
          ],
        ),
        const Divider(height: SkyBorderWidth.hairline),
        _DailyTable(days: overview.days, number: number),
      ],
    );
  }
}

class _DailyTable extends StatelessWidget {
  const _DailyTable({required this.days, required this.number});

  final List<DailyBookingCounts> days;
  final NumberFormat number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final muted = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySpacing.s8,
      children: <Widget>[
        Text(l10n.overviewNextDays, style: theme.textTheme.titleSmall),
        if (days.isEmpty)
          Text(l10n.overviewNoBookings, style: theme.textTheme.bodyMedium)
        else ...<Widget>[
          _Row(
            date: Text(l10n.overviewDate, style: muted),
            people: Text(l10n.overviewBookingCount, style: muted),
            cameras: Text(l10n.overviewCameraCount, style: muted),
          ),
          for (final day in days)
            _Row(
              date: _DayTitle(date: day.date),
              people: Text(
                number.format(day.counts.people),
                style: theme.textTheme.titleMedium,
              ),
              cameras: Text(
                number.format(day.counts.cameras),
                style: theme.textTheme.titleMedium,
              ),
            ),
        ],
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.date, required this.people, required this.cameras});

  final Widget date;
  final Widget people;
  final Widget cameras;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(child: date),
        SizedBox(
          width: _countColumnWidth,
          child: Align(alignment: Alignment.centerRight, child: people),
        ),
        SizedBox(
          width: _countColumnWidth,
          child: Align(alignment: Alignment.centerRight, child: cameras),
        ),
      ],
    );
  }
}

/// 日期 + 星期；今天（东京日历）用主色标「今天」，一眼找到当天那一行。
class _DayTitle extends StatelessWidget {
  const _DayTitle({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final isToday = date == businessToday();
    return Row(
      spacing: SkySpacing.s8,
      children: <Widget>[
        Text(
          DateFormat.MMMd(locale).format(date),
          style: theme.textTheme.bodyMedium,
        ),
        Text(
          isToday ? l10n.overviewToday : DateFormat.E(locale).format(date),
          style: theme.textTheme.labelMedium?.copyWith(
            color: isToday
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// 人数 / 摄像列宽：放得下 4 位数与表头，数字右对齐便于纵向比较。
const double _countColumnWidth = 76;
