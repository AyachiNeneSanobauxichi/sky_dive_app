import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/attendance/controllers/index.dart";
import "package:sky_dive/features/attendance/domain/index.dart";
import "package:sky_dive/features/attendance/widgets/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 出勤（对齐 CC `RemoteAttendanceView`）：今日打卡、月历申报预计出勤、
/// 当日出勤人员、当日工作记录（全员查阅可切换人员）。
///
/// 预计出勤只能改今天及以后、未实际打卡的日子；个人只能看上月 ~ 下月。
class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  /// 本地勾选的预计出勤日；服务端数据到达时重置为已登记的计划。
  Set<String> _selected = <String>{};
  bool _changing = false;
  String _checkInRequestId = newRequestId();

  String? get _accountId =>
      ref.read(authControllerProvider).value?.sessionOrNull?.account.accountId;

  @override
  void initState() {
    super.initState();
    ref.listenManual(attendanceEntriesProvider, (_, next) {
      final items = next.value;
      if (items == null || next.isLoading) return;
      setState(() => _selected = _plannedOf(items));
    }, fireImmediately: true);
  }

  Set<String> _plannedOf(List<StaffAttendance> items) => items
      .where((a) => a.accountId == _accountId && a.planned)
      .map((a) => a.businessDate)
      .toSet();

  Set<String> _actualOf(List<StaffAttendance> items, {required bool all}) =>
      items
          .where((a) => a.checkedIn && (all || a.accountId == _accountId))
          .map((a) => a.businessDate)
          .toSet();

  bool _allows(StaffSession? s, String op) => s?.allows(_module, op) ?? false;

  /// 个人只能在上月 ~ 下月之间翻页。
  bool _canMove(AttendanceMonth month, int offset, {required bool review}) {
    if (review) return true;
    final now = AttendanceMonth.of(
      BusinessTime.dateOf(BusinessTime.todayKey())!,
    );
    return month.shift(offset).distanceFrom(now).abs() <=
        AttendanceRules.personalMonthRange;
  }

  void _shiftMonth(AttendanceMonth month, int offset) {
    final next = month.shift(offset);
    ref.read(attendanceMonthControllerProvider.notifier).set(next);
    ref
        .read(attendanceDayProvider.notifier)
        .set(BusinessTime.keyOf(next.first));
  }

  void _select(
    String day, {
    required bool canSelect,
    required Set<String> actual,
  }) {
    ref.read(attendanceDayProvider.notifier).set(day);
    if (!canSelect || _changing || actual.contains(day)) return;
    if (day.compareTo(BusinessTime.todayKey()) < 0) return;
    HapticFeedback.selectionClick();
    setState(() {
      _selected = <String>{..._selected};
      if (!_selected.remove(day)) _selected.add(day);
    });
  }

  Future<void> _run(Future<void> Function() action, String done) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _changing = true);
    try {
      await action();
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, done);
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _changing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canSelect = _allows(session, "use");
    final canReview = _allows(session, "review");
    final accountId = session?.account.accountId;
    final month = ref.watch(attendanceMonthControllerProvider);
    final day = ref.watch(attendanceDayProvider);
    final state = ref.watch(attendanceEntriesProvider);
    final items = state.value;
    final today = BusinessTime.todayKey();
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final checkedToday =
        items?.any(
          (a) =>
              a.accountId == accountId &&
              a.businessDate == today &&
              a.checkedIn,
        ) ??
        false;
    final actualMine = items == null
        ? const <String>{}
        : _actualOf(items, all: false);
    final busy = _changing || state.isLoading;
    final people =
        (items ?? const <StaffAttendance>[])
            .where((a) => a.businessDate == day && (a.planned || a.checkedIn))
            .toList()
          ..sort((a, b) => a.displayName.compareTo(b.displayName));
    final dayTitle = BusinessTime.formatDate(
      BusinessTime.instantAt(day, 0, 0)!,
      locale,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moduleAttendance)),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(attendanceRecordPeopleProvider);
          ref.invalidate(attendanceDailyRecordsProvider);
          await ref
              .read(attendanceEntriesProvider.notifier)
              .refresh()
              .catchError((Object _) {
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
            if (canSelect) ...<Widget>[
              SkyButton(
                label: checkedToday
                    ? l10n.attendanceCheckedIn
                    : l10n.attendanceCheckIn,
                isLoading: _changing && !checkedToday,
                onPressed: checkedToday || busy || items == null
                    ? null
                    : () => _run(() async {
                        await ref
                            .read(attendanceEntriesProvider.notifier)
                            .checkIn(_checkInRequestId);
                        _checkInRequestId = newRequestId();
                        ref.read(attendanceDayProvider.notifier).set(today);
                      }, l10n.attendanceCheckedIn),
              ),
              const SizedBox(height: SkySemanticSpacing.sectionGap),
            ],
            if (items == null && state.hasError)
              SkyRetryCard(
                message: localizedFailureMessage(state.error!, l10n),
                retryLabel: l10n.commonRetry,
                isRetrying: state.isLoading,
                onRetry: () => ref.invalidate(attendanceEntriesProvider),
              )
            else
              Skeletonizer(
                enabled: items == null,
                child: AttendanceCalendar(
                  month: month,
                  selectedDay: day,
                  planned: _selected,
                  actual: items == null
                      ? const <String>{}
                      : _actualOf(items, all: canReview),
                  canBack: !busy && _canMove(month, -1, review: canReview),
                  canForward: !busy && _canMove(month, 1, review: canReview),
                  onMonth: (offset) => _shiftMonth(month, offset),
                  onSelect: (d) =>
                      _select(d, canSelect: canSelect, actual: actualMine),
                ),
              ),
            if (canSelect) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.itemGap),
              Text(
                "${l10n.attendancePlannedDays} ${_selected.length}",
                style: theme.textTheme.titleSmall,
              ),
              Text(l10n.attendanceFutureOnlyHint, style: muted),
              const SizedBox(height: SkySemanticSpacing.itemGap),
              SkyButton(
                label: l10n.attendanceSubmit,
                isLoading: _changing,
                onPressed:
                    busy ||
                        accountId == null ||
                        items == null ||
                        BusinessTime.keyOf(month.last).compareTo(today) < 0
                    ? null
                    : () => _run(
                        () => ref
                            .read(attendanceEntriesProvider.notifier)
                            .submit(accountId, _selected),
                        l10n.attendanceSubmitted,
                      ),
              ),
            ],
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            InfoSection(
              title: "${l10n.attendancePeopleForDay} · $dayTitle",
              children: <Widget>[
                if (people.isEmpty)
                  Text(l10n.attendanceNobody, style: muted)
                else
                  for (final p in people)
                    _PersonRow(
                      name: p.displayName,
                      status: p.checkedIn
                          ? l10n.attendanceActualRecorded
                          : l10n.attendancePlanned,
                      checked: p.checkedIn,
                    ),
              ],
            ),
            if ((canSelect || canReview) && accountId != null) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              _DailyRecords(
                day: day,
                dayTitle: dayTitle,
                me: accountId,
                review: canReview,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.name,
    required this.status,
    required this.checked,
  });

  final String name;
  final String status;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s4),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(name, style: theme.textTheme.bodyMedium)),
          Text(
            status,
            style: theme.textTheme.bodySmall?.copyWith(
              color: checked
                  ? context.statusColors.success
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// 当日工作记录：全员查阅可选人员（默认本人，不在列表中则第一位），
/// 否则固定本人。只显示身份与合并后的数量。
class _DailyRecords extends ConsumerWidget {
  const _DailyRecords({
    required this.day,
    required this.dayTitle,
    required this.me,
    required this.review,
  });

  final String day;
  final String dayTitle;
  final String me;
  final bool review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    String? target = me;
    Widget? picker;
    if (review) {
      final peopleState = ref.watch(attendanceRecordPeopleProvider(day));
      final people = peopleState.value;
      final chosen = ref.watch(attendanceRecordAccountProvider);
      if (people == null) {
        target = null;
        if (peopleState.hasError) {
          return SkyRetryCard(
            message: localizedFailureMessage(peopleState.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: peopleState.isLoading,
            onRetry: () => ref.invalidate(attendanceRecordPeopleProvider(day)),
          );
        }
      } else {
        bool has(String? id) => people.any((p) => p.accountId == id);
        target = has(chosen)
            ? chosen
            : has(me)
            ? me
            : people.firstOrNull?.accountId;
        picker = DropdownButtonFormField<String>(
          initialValue: target,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.attendanceRecordPerson),
          hint: Text(l10n.commonPleaseSelect),
          items: <DropdownMenuItem<String>>[
            for (final p in people)
              DropdownMenuItem<String>(
                value: p.accountId,
                child: Text(p.displayName),
              ),
          ],
          onChanged: people.isEmpty
              ? null
              : (v) {
                  if (v != null) {
                    ref.read(attendanceRecordAccountProvider.notifier).set(v);
                  }
                },
        );
      }
    }

    final records = target == null
        ? null
        : ref.watch(attendanceDailyRecordsProvider(target, day));
    final data = records?.value;

    return InfoSection(
      title: "${l10n.attendanceTodayRecords} · $dayTitle",
      children: <Widget>[
        ?picker,
        if (picker != null) const SizedBox(height: SkySemanticSpacing.itemGap),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.attendanceActual,
                style: theme.textTheme.labelLarge,
              ),
            ),
            Text(l10n.attendanceQuantity, style: theme.textTheme.labelLarge),
          ],
        ),
        if (records != null && data == null && records.hasError)
          SkyRetryCard(
            message: localizedFailureMessage(records.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: records.isLoading,
            onRetry: () =>
                ref.invalidate(attendanceDailyRecordsProvider(target!, day)),
          )
        else if (data == null)
          Skeletonizer(child: Text(BoneMock.words(3)))
        else if (data.quantities.isEmpty)
          Text(l10n.attendanceRecordEmpty, style: muted)
        else
          for (final q in data.quantities)
            InfoRow(
              session?.identityLabel(q.identity, language) ?? q.identity,
              "${q.count}",
            ),
      ],
    );
  }
}

const String _module = "attendance";
