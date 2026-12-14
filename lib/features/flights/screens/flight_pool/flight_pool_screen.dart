import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 准备池：往航班名单里加人（对齐 CC `RemoteFlightRosterEditor`）。
///
/// 顾客 / 会员来自当天已就绪的参与记录，员工来自当天可上航班的员工；
/// 已在名单上的人不再出现。员工选身份（既能登机又能地勤的再选岗位），
/// 档案缺体重的填本班体重（不改个人档案）；未打卡的员工不能上（超管除外）。
class FlightPoolScreen extends ConsumerStatefulWidget {
  const FlightPoolScreen({super.key, required this.flightId});

  final String flightId;

  @override
  ConsumerState<FlightPoolScreen> createState() => _FlightPoolScreenState();
}

class _FlightPoolScreenState extends ConsumerState<FlightPoolScreen> {
  final _search = TextEditingController();
  final Set<String> _selected = <String>{};
  final Map<String, String> _roles = <String, String>{};
  final Set<String> _ground = <String>{};
  final Map<String, TextEditingController> _weights =
      <String, TextEditingController>{};

  /// 选中的人 → 新成员 id；占位卡 id。重试时保持不变（见 [PoolSelection]）。
  final Map<String, String> _memberIds = <String, String>{};
  final List<String> _placeholderIds = <String>[];

  bool _saving = false;
  String? _requestId;
  Object? _attempted;

  @override
  void dispose() {
    _search.dispose();
    for (final c in _weights.values) {
      c.dispose();
    }
    super.dispose();
  }

  List<StaffIdentityRule> get _rules =>
      ref
          .read(authControllerProvider)
          .value
          ?.sessionOrNull
          ?.rules
          .staffIdentities ??
      const <StaffIdentityRule>[];

  StaffIdentityRule? _rule(String code) =>
      _rules.where((r) => r.code == code).firstOrNull;

  /// 员工在本航班可担任的身份：本人持有、且规则允许登机或地勤。
  List<String> _identities(FlightStaff person) => _rules
      .where(
        (r) => person.identities.contains(r.code) && (r.boarding || r.ground),
      )
      .map((r) => r.code)
      .toList();

  String _role(FlightStaff person) =>
      _roles[person.accountId] ?? _identities(person).firstOrNull ?? "";

  bool _boards(FlightStaff person) =>
      !_ground.contains(person.accountId) &&
      (_rule(_role(person))?.boarding ?? false);

  TextEditingController _weightController(FlightStaff person) =>
      _weights.putIfAbsent(person.accountId, TextEditingController.new);

  /// 本班体重：填写的优先，其次档案；不在 (0, 500] 内视为没有。
  double? _staffWeight(FlightStaff person) {
    final typed = double.tryParse(
      _weightController(person).text.trim().replaceAll(",", "."),
    );
    final value = typed ?? person.weight;
    return value != null &&
            value.isFinite &&
            value > 0 &&
            value <= PoolRules.maxWeightKg
        ? value
        : null;
  }

  String? _staffIssue(FlightStaff person, AppLocalizations l10n) {
    if (_staffWeight(person) == null) return l10n.poolStaffWeightRequired;
    if (!person.checkedIn &&
        _role(person) != StaffIdentity.superAdministrator) {
      return l10n.poolStaffCheckInRequired;
    }
    return null;
  }

  void _toggle(String id, String? issue) {
    if (_selected.contains(id)) {
      HapticFeedback.selectionClick();
      setState(() => _selected.remove(id));
      return;
    }
    if (issue != null) {
      SkyToast.warning(context, issue);
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      _selected.add(id);
      _memberIds.putIfAbsent(id, newRequestId);
    });
  }

  void _setPlaceholders(int count) {
    HapticFeedback.selectionClick();
    setState(() {
      while (_placeholderIds.length > count) {
        _placeholderIds.removeLast();
      }
      while (_placeholderIds.length < count) {
        _placeholderIds.add(newRequestId());
      }
    });
  }

  Future<void> _save(RosterView view, FlightPool pool) async {
    final l10n = AppLocalizations.of(context);
    final guests = pool.guests.where((g) => _selected.contains(g.id)).toList();
    final staff = <StaffAssignment>[];
    for (final person in pool.staff.where(
      (p) => _selected.contains(p.accountId),
    )) {
      final issue = _staffIssue(person, l10n);
      if (issue != null) {
        SkyToast.error(context, issue);
        return;
      }
      staff.add(
        StaffAssignment(
          staff: person,
          identity: _role(person),
          boarding: _boards(person),
          weightKg: _staffWeight(person)!,
        ),
      );
    }
    final selection = PoolSelection(
      guests: guests,
      staff: staff,
      memberIds: Map<String, String>.of(_memberIds),
      placeholderIds: List<String>.of(_placeholderIds),
    );
    // 内容（含名单版本）不变才复用请求号。
    final fingerprint = (selection, view.roster.revision);
    if (fingerprint != _attempted || _requestId == null) {
      _attempted = fingerprint;
      _requestId = newRequestId();
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(rosterControllerProvider(widget.flightId).notifier)
          .addMembers(selection, _requestId!);
      if (!mounted) return;
      SkyToast.success(context, l10n.poolAdded);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final view = ref.watch(rosterControllerProvider(widget.flightId)).value;
    final pool = ref.watch(flightPoolProvider(widget.flightId));

    final Widget body;
    final value = pool.value;
    if (value == null && pool.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(pool.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: pool.isLoading,
            onRetry: () => ref.invalidate(flightPoolProvider(widget.flightId)),
          ),
        ],
      );
    } else if (value == null || view == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                leading: const CircleAvatar(),
                title: Text(BoneMock.name),
                subtitle: Text(BoneMock.words(2)),
              ),
          ],
        ),
      );
    } else {
      body = _content(context, view, value);
    }

    final added = view == null || value == null ? 0 : _addedBoarding(value);
    final overCapacity =
        view != null &&
        view.roster.validation.boardingCount + added >
            view.flight.maximumPeople;
    final count = _selected.length + _placeholderIds.length;

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.poolTitle)),
        body: body,
        bottomNavigationBar: view == null || value == null
            ? null
            : Material(
                color: Theme.of(context).colorScheme.surface,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: SkySemanticSpacing.screenPadding,
                      vertical: SkySpacing.s8,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: SkySpacing.s4,
                      children: <Widget>[
                        if (overCapacity)
                          Text(
                            l10n.poolOverCapacity,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                          ),
                        SkyButton(
                          label: l10n.poolAddCount(count),
                          icon: LucideIcons.userPlus,
                          isLoading: _saving,
                          onPressed: count == 0 || overCapacity || _saving
                              ? null
                              : () => _save(view, value),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  int _addedBoarding(FlightPool pool) =>
      pool.guests.where((g) => _selected.contains(g.id)).length +
      pool.staff
          .where((p) => _selected.contains(p.accountId) && _boards(p))
          .length +
      _placeholderIds.length;

  Widget _content(BuildContext context, RosterView view, FlightPool pool) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final members = view.roster.members;
    final query = _search.text.trim().toLowerCase();
    bool matches(String name) =>
        query.isEmpty || name.toLowerCase().contains(query);

    final guests = pool.guests
        .where(
          (g) =>
              !members.any(
                (m) =>
                    (g.bookingId != null && m.bookingId == g.bookingId) ||
                    (g.fsId != null && m.fsId == g.fsId),
              ) &&
              matches(g.name),
        )
        .toList();
    final staff = pool.staff
        .where(
          (p) =>
              !members.any((m) => m.accountId == p.accountId) &&
              (matches(p.preferredName) || matches(p.displayName)) &&
              _identities(p).isNotEmpty,
        )
        .toList();
    final maxPlaceholders =
        (view.flight.maximumPeople - view.roster.validation.boardingCount)
            .clamp(0, FlightRules.maxPeople);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return RefreshIndicator(
      onRefresh: () => ref
          .refresh(flightPoolProvider(widget.flightId).future)
          .then<void>((_) {}, onError: (Object _) {}),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap,
        ),
        children: <Widget>[
          Text(l10n.poolHint, style: muted),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            onTapOutside: skyDismissKeyboardOnTapOutside,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.commonSearchName,
              prefixIcon: const Icon(LucideIcons.search, size: SkyIconSize.md),
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(LucideIcons.squareDashed, size: SkyIconSize.md),
                    const SizedBox(width: SkySpacing.s8),
                    Expanded(
                      child: Text(
                        l10n.poolPlaceholderCount(_placeholderIds.length),
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.commonCancel,
                      onPressed: _placeholderIds.isEmpty || _saving
                          ? null
                          : () => _setPlaceholders(_placeholderIds.length - 1),
                      icon: const Icon(LucideIcons.minus),
                    ),
                    IconButton(
                      tooltip: l10n.commonAdd,
                      onPressed:
                          _placeholderIds.length >= maxPlaceholders || _saving
                          ? null
                          : () => _setPlaceholders(_placeholderIds.length + 1),
                      icon: const Icon(LucideIcons.plus),
                    ),
                  ],
                ),
                Text(l10n.rosterPlaceholderHint, style: muted),
              ],
            ),
          ),
          if (guests.isEmpty && staff.isEmpty) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkyEmptyState(
              icon: LucideIcons.users,
              title: l10n.poolTitle,
              description: l10n.poolEmpty,
            ),
          ],
          if (guests.isNotEmpty) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            Text(l10n.poolGuests, style: theme.textTheme.titleSmall),
            const SizedBox(height: SkySpacing.s8),
            for (final guest in guests)
              _Card(
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: RosterMemberCard(
                        member: _guestPreview(guest),
                        weightKnown: guest.hasWeight,
                      ),
                    ),
                    _SelectButton(
                      name: guest.name,
                      selected: _selected.contains(guest.id),
                      color: rosterKindColor(context, guest.kind),
                      onTap: () => _toggle(
                        guest.id,
                        guest.hasWeight ? null : l10n.poolGuestWeightRequired,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (staff.isNotEmpty) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            Text(l10n.poolStaff, style: theme.textTheme.titleSmall),
            const SizedBox(height: SkySpacing.s8),
            for (final person in staff) _staffCard(context, person),
          ],
        ],
      ),
    );
  }

  Widget _staffCard(BuildContext context, FlightStaff person) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final rule = _rule(_role(person));
    final issue = _staffIssue(person, l10n);
    final hasProfileWeight = (person.weight ?? 0) > 0;

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SkySpacing.s8,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: RosterMemberCard(
                  member: _staffPreview(person),
                  weightKnown: _staffWeight(person) != null,
                  identities: _identities(person),
                  onIdentity: _saving
                      ? null
                      : (code) => setState(() {
                          _roles[person.accountId] = code;
                          _ground.remove(person.accountId);
                        }),
                ),
              ),
              _SelectButton(
                name: person.preferredName,
                selected: _selected.contains(person.accountId),
                color: theme.colorScheme.primary,
                onTap: () => _toggle(person.accountId, issue),
              ),
            ],
          ),
          // 同一身份既能登机又能地勤时，才需要选岗位。
          if (rule != null && rule.boarding && rule.ground)
            SegmentedButton<bool>(
              segments: <ButtonSegment<bool>>[
                ButtonSegment<bool>(
                  value: false,
                  label: Text(l10n.rosterBoarding),
                ),
                ButtonSegment<bool>(
                  value: true,
                  label: Text(l10n.rosterGround),
                ),
              ],
              selected: <bool>{_ground.contains(person.accountId)},
              showSelectedIcon: false,
              onSelectionChanged: _saving
                  ? null
                  : (value) => setState(() {
                      HapticFeedback.selectionClick();
                      if (value.first) {
                        _ground.add(person.accountId);
                      } else {
                        _ground.remove(person.accountId);
                      }
                    }),
            ),
          if (!hasProfileWeight)
            TextField(
              controller: _weightController(person),
              enabled: !_saving,
              onChanged: (_) => setState(() {}),
              onTapOutside: skyDismissKeyboardOnTapOutside,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r"^\d*[.,]?\d*")),
              ],
              decoration: InputDecoration(labelText: l10n.poolWeight),
            ),
          if (issue != null)
            Text(
              issue,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }

  RosterMember _guestPreview(PoolGuest guest) => RosterMember(
    memberId: guest.id,
    kind: guest.kind,
    bookingId: guest.bookingId,
    displayName: guest.name,
    boarding: true,
    weightKg: guest.weightKg ?? 0,
    cameraRequired: guest.cameraRequired,
    paid: guest.paid,
    fsId: guest.fsId,
  );

  RosterMember _staffPreview(FlightStaff person) => RosterMember(
    memberId: person.accountId,
    kind: RosterMemberKind.staff,
    accountId: person.accountId,
    displayName: person.displayName,
    identity: _role(person),
    boarding: _boards(person),
    weightKg: _staffWeight(person) ?? 0,
    cameraRequired: 0,
    height: person.height,
    gender: person.gender,
    nickname: person.nickname,
  );
}

const int _skeletonRows = 6;

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySpacing.s8),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SkySpacing.s12,
            SkySpacing.s8,
            SkySpacing.s4,
            SkySpacing.s8,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _SelectButton extends StatelessWidget {
  const _SelectButton({
    required this.name,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context).poolSelect(name),
      onPressed: onTap,
      icon: Icon(
        selected ? LucideIcons.circleCheck : LucideIcons.circle,
        color: color,
      ),
    );
  }
}
