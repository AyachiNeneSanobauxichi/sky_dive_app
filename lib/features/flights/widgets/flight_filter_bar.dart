import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 航班页顶部筛选（对齐 CC `FlightsPageLayout`）：今天日期、起止日、地点、未完成 / 已执行。
///
/// 起止日变化会重取看板；地点与状态是本地过滤，切换即时生效不打接口。
class FlightFilterBar extends ConsumerWidget {
  const FlightFilterBar({super.key, required this.bases});

  final List<OperationalOption> bases;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(flightFilterControllerProvider);
    final notifier = ref.read(flightFilterControllerProvider.notifier);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String label(String key) {
      final date = BusinessTime.dateOf(key);
      return date == null ? key : DateFormat.yMMMd(locale).format(date);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySpacing.s8,
      children: <Widget>[
        Row(
          spacing: SkySpacing.s6,
          children: <Widget>[
            Icon(
              LucideIcons.calendar,
              size: SkyIconSize.xs,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            Text(
              l10n.flightsToday(label(BusinessTime.todayKey())),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        Row(
          spacing: SkySpacing.s8,
          children: <Widget>[
            Expanded(
              child: _FilterButton(
                caption: l10n.flightsFrom,
                value: label(filter.from),
                onTap: () async {
                  final day = await _pickDay(context, filter.from);
                  if (day != null) notifier.setFrom(day);
                },
              ),
            ),
            Expanded(
              child: _FilterButton(
                caption: l10n.flightsTo,
                value: label(filter.to),
                onTap: () async {
                  // 结束日不早于开始日（对齐 CC `in: from...`）。
                  final day = await _pickDay(
                    context,
                    filter.to,
                    first: filter.from,
                  );
                  if (day != null) notifier.setTo(day);
                },
              ),
            ),
          ],
        ),
        // 菜单项的 null 值会被当成"取消选择"，所以"全部"用空串哨兵表示。
        PopupMenuButton<String>(
          initialValue: filter.baseId ?? _allBases,
          tooltip: l10n.flightBase,
          onSelected: (id) {
            HapticFeedback.selectionClick();
            notifier.setBase(id == _allBases ? null : id);
          },
          itemBuilder: (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: _allBases,
              child: Text(l10n.flightsAllBases),
            ),
            for (final base in bases)
              PopupMenuItem<String>(value: base.id, child: Text(base.name)),
          ],
          child: _FilterButton(
            caption: l10n.flightBase,
            value:
                bases
                    .where((b) => b.id == filter.baseId)
                    .map((b) => b.name)
                    .firstOrNull ??
                l10n.flightsAllBases,
            trailing: LucideIcons.chevronDown,
          ),
        ),
        SegmentedButton<bool>(
          segments: <ButtonSegment<bool>>[
            ButtonSegment<bool>(
              value: false,
              label: Text(l10n.flightsUnfinished),
            ),
            ButtonSegment<bool>(value: true, label: Text(l10n.flightsExecuted)),
          ],
          selected: <bool>{filter.executed},
          showSelectedIcon: false,
          onSelectionChanged: (value) {
            HapticFeedback.selectionClick();
            notifier.setExecuted(value.first);
          },
        ),
      ],
    );
  }

  static Future<String?> _pickDay(
    BuildContext context,
    String current, {
    String? first,
  }) async {
    final initial = BusinessTime.dateOf(current) ?? DateTime.now();
    final firstDate =
        (first == null ? null : BusinessTime.dateOf(first)) ??
        DateTime(_minYear);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(firstDate) ? firstDate : initial,
      firstDate: firstDate,
      lastDate: DateTime(_maxYear),
    );
    return picked == null ? null : BusinessTime.keyOf(picked);
  }
}

const String _allBases = "";
const int _minYear = 2020;
const int _maxYear = 2100;

/// 筛选项：小字标题 + 当前值。传 [onTap] 时自己可点；作为菜单锚点时不传。
class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.caption,
    required this.value,
    this.onTap,
    this.trailing,
  });

  final String caption;
  final String value;
  final VoidCallback? onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: SkyControlSize.input),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SkySpacing.s12,
          vertical: SkySpacing.s6,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    caption,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (trailing != null)
              Icon(
                trailing,
                size: SkyIconSize.sm,
                color: theme.colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
    return Material(
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(SkyRadius.input),
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
