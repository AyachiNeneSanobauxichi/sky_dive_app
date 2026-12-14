import "package:flutter/material.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/attendance/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 出勤月历（对齐 CC `AttendanceCalendar`）：周一开头；
/// 已实际打卡显示绿色对勾，预计出勤显示主色圆点，选中日加底色。
class AttendanceCalendar extends StatelessWidget {
  const AttendanceCalendar({
    super.key,
    required this.month,
    required this.selectedDay,
    required this.planned,
    required this.actual,
    required this.canBack,
    required this.canForward,
    required this.onMonth,
    required this.onSelect,
  });

  final AttendanceMonth month;
  final String selectedDay;
  final Set<String> planned;
  final Set<String> actual;
  final bool canBack;
  final bool canForward;
  final ValueChanged<int> onMonth;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final success = context.statusColors.success;
    final first = month.first;
    final offset = first.weekday - DateTime.monday;
    final count = month.last.day;
    final weekdays = DateFormat.E(locale);
    final monday = DateTime(_mondayYear, 1, _mondayDay);

    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: canBack ? () => onMonth(-1) : null,
              icon: const Icon(LucideIcons.chevronLeft),
            ),
            Expanded(
              child: Text(
                DateFormat.yMMMM(locale).format(first),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
            IconButton(
              onPressed: canForward ? () => onMonth(1) : null,
              icon: const Icon(LucideIcons.chevronRight),
            ),
          ],
        ),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(SkySpacing.s8),
            child: GridView.count(
              crossAxisCount: DateTime.daysPerWeek,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: SkySpacing.s4,
              crossAxisSpacing: SkySpacing.s4,
              children: <Widget>[
                for (var i = 0; i < DateTime.daysPerWeek; i++)
                  Center(
                    child: Text(
                      weekdays.format(monday.add(Duration(days: i))),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                for (var i = 0; i < offset; i++) const SizedBox.shrink(),
                for (var d = 1; d <= count; d++)
                  _Day(
                    day: d,
                    checked: actual.contains(_key(d)),
                    planned: planned.contains(_key(d)),
                    selected: selectedDay == _key(d),
                    success: success,
                    onTap: () => onSelect(_key(d)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _key(int day) =>
      BusinessTime.keyOf(DateTime(month.year, month.month, day));
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.checked,
    required this.planned,
    required this.selected,
    required this.success,
    required this.onTap,
  });

  final int day;
  final bool checked;
  final bool planned;
  final bool selected;
  final Color success;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = checked
        ? success
        : planned
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;
    return Material(
      color: selected
          ? theme.colorScheme.primaryContainer
          : theme.colorScheme.surface.withValues(alpha: 0),
      borderRadius: BorderRadius.circular(SkyRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(SkyRadius.md),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: SkySpacing.s4,
          children: <Widget>[
            Text(
              "$day",
              style: theme.textTheme.bodyMedium?.copyWith(color: color),
            ),
            if (checked)
              Icon(LucideIcons.check, size: SkyIconSize.xs, color: success)
            else
              Container(
                width: SkySpacing.s4,
                height: SkySpacing.s4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: planned
                      ? theme.colorScheme.primary
                      : theme.colorScheme.surface.withValues(alpha: 0),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 2024-01-01 是周一，用来取本地化的星期简称。
const int _mondayYear = 2024;
const int _mondayDay = 1;
