import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// - 点选登机人员 → 底部「组队」；长按已组队的人 → 解散（仅计划中）；
/// - 滑动移出名单（按删除策略，飞行中不可）；
/// - 员工的本班身份 / 伞包就地改（仅计划中）；
/// - 右上角「标为已执行 / 未执行」（今天、非未执飞）。
// TODO(flights): 已完成航班的顾客照片 / 视频上传与邮件发送，随预约模块（媒体）接入。
class FlightRosterScreen extends ConsumerStatefulWidget {
  const FlightRosterScreen({super.key, required this.flightId});

  final String flightId;

  @override
  ConsumerState<FlightRosterScreen> createState() => _FlightRosterScreenState();
}

class _FlightRosterScreenState extends ConsumerState<FlightRosterScreen> {
  final Set<String> _selected = <String>{};
  bool _changing = false;

  RosterController get _controller =>
      ref.read(rosterControllerProvider(widget.flightId).notifier);

  /// 串行执行一个写操作：进行中禁用其他操作，失败给出服务端原因。
  Future<void> _run(Future<void> Function() action, {String? success}) async {
    if (_changing) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _changing = true);
    try {
      await action();
      if (mounted && success != null) SkyToast.success(context, success);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _changing = false);
    }
  }

  void _toggle(RosterMember member) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_selected.remove(member.memberId)) _selected.add(member.memberId);
    });
  }

  Future<void> _formTeam() async {
    final ids = Set<String>.of(_selected);
    await _run(() async {
      await _controller.formTeam(ids);
      _selected.clear();
    });
  }

  Future<void> _dissolve(RosterTeam team) async {
    final l10n = AppLocalizations.of(context);
    HapticFeedback.mediumImpact();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.rosterDissolveConfirm(teamName(team.number))),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.rosterDissolveTeam),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _run(() async {
      await _controller.dissolveTeam(team);
      _selected.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(rosterControllerProvider(widget.flightId));
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canModify = session?.allows("flights", "modify") ?? false;
    final canDelete = session?.allows("flights", "delete") ?? false;
    final view = state.value;

    final phase = view?.roster.phase;
    final canToggle =
        view != null &&
        canModify &&
        view.flight.businessDate == BusinessTime.todayKey() &&
        phase != FlightPhase.notFlown;
    final canTeam =
        view != null &&
        canModify &&
        phase != FlightPhase.airborne &&
        phase != FlightPhase.notFlown &&
        phase != FlightPhase.completed;

    final Widget body;
    if (view == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () =>
                ref.invalidate(rosterControllerProvider(widget.flightId)),
          ),
        ],
      );
    } else if (view == null) {
      body = const Skeletonizer(child: _RosterSkeleton());
    } else {
      body = _content(
        context,
        view,
        canModify: canModify,
        canDelete: canDelete,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(view?.flight.code ?? ""),
        actions: <Widget>[
          if (canToggle)
            TextButton(
              onPressed: _changing
                  ? null
                  : () => _run(
                      _controller.toggleExecution,
                      success: l10n.flightSaved,
                    ),
              child: Text(
                phase == FlightPhase.completed
                    ? l10n.rosterMarkUnfinished
                    : l10n.rosterMarkExecuted,
              ),
            ),
        ],
      ),
      body: body,
      bottomNavigationBar: canTeam
          ? _SelectionBar(
              selected: _selected.length,
              total: view.roster.boardingMembers
                  .where((m) => !m.isPlaceholder)
                  .length,
              busy: _changing,
              onFormTeam: _selected.isEmpty ? null : _formTeam,
            )
          : null,
    );
  }

  Widget _content(
    BuildContext context,
    RosterView view, {
    required bool canModify,
    required bool canDelete,
  }) {
    final l10n = AppLocalizations.of(context);
    final roster = view.roster;
    final phase = roster.phase;
    final completed = phase == FlightPhase.completed;
    final ground = roster.groundMembers;

    // 选择只对还在名单上的人有效（会话刷新 / 别人移除后自动收口）。
    _selected.retainWhere((id) => roster.members.any((m) => m.memberId == id));

    Widget tile(RosterMember member) => _MemberTile(
      key: ValueKey(member.memberId),
      view: view,
      member: member,
      selected: _selected.contains(member.memberId),
      selectable:
          canModify &&
          member.boarding &&
          !member.isPlaceholder &&
          phase != FlightPhase.airborne &&
          !completed,
      editable: canModify && phase == FlightPhase.planned,
      deletable: canDelete && phase != FlightPhase.airborne && !_changing,
      onToggle: () => _toggle(member),
      onDissolve: _dissolve,
      onRemove: (mode) => _run(
        () => _controller.removeMember(member, mode),
        success: l10n.deletionDone,
      ),
      onIdentity: (code) =>
          _run(() => _controller.updateMember(member, identity: code)),
      onEquipment: (id) => _run(
        () => _controller.updateMember(
          member,
          equipmentId: id,
          clearEquipment: id == null,
        ),
      ),
    );

    return RefreshIndicator(
      onRefresh: () => _controller.refresh().catchError((Object _) {
        // 失败由页面错误态展示，下拉动作本身照常收起。
      }),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          FlightInfoPanel(flight: view.flight, roster: roster),
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          _SectionHeader(
            title: completed ? l10n.rosterCompletedPeople : l10n.rosterBoarding,
            count: roster.validation.boardingCount,
          ),
          if (roster.boardingMembers.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: SkySpacing.s12),
              child: Text(
                l10n.rosterEmpty,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          for (final member in roster.ordered(roster.boardingMembers))
            tile(member),
          if (!completed && canModify)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _changing
                    ? null
                    : () => context.push(
                        context.childLocation(<String>[
                          RoutePath.flightPoolSegment,
                        ]),
                      ),
                icon: const Icon(LucideIcons.userPlus, size: SkyIconSize.md),
                label: Text(l10n.rosterAddPeople),
              ),
            ),
          if (ground.isNotEmpty) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            _SectionHeader(title: l10n.rosterGround, count: ground.length),
            for (final member in roster.ordered(ground)) tile(member),
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySpacing.s8),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
          Text(
            count.toString(),
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// 名单上的一行：组队底色 + 组名、人员卡、选择圈；滑动移出、长按解散。
class _MemberTile extends StatelessWidget {
  const _MemberTile({
    super.key,
    required this.view,
    required this.member,
    required this.selected,
    required this.selectable,
    required this.editable,
    required this.deletable,
    required this.onToggle,
    required this.onDissolve,
    required this.onRemove,
    required this.onIdentity,
    required this.onEquipment,
  });

  final RosterView view;
  final RosterMember member;
  final bool selected;
  final bool selectable;

  /// 计划中且有修改权限：可改身份 / 伞包、可解散组队。
  final bool editable;
  final bool deletable;
  final VoidCallback onToggle;
  final ValueChanged<RosterTeam> onDissolve;
  final ValueChanged<DeletionMode> onRemove;
  final ValueChanged<String> onIdentity;
  final ValueChanged<String?> onEquipment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final roster = view.roster;
    final teamNumber = roster.teamNumberOf(member);
    final team = roster.teamOf(member);
    final surface = teamNumber == null
        ? theme.colorScheme.surfaceContainer
        : context.statusColors.teamSurface(teamNumber - 1);
    final identities =
        view.staff
            .where((s) => s.accountId == member.accountId)
            .map((s) => s.identities)
            .firstOrNull ??
        const <String>[];

    final tile = Material(
      color: surface,
      child: InkWell(
        onTap: selectable ? onToggle : null,
        onLongPress: editable && team != null ? () => onDissolve(team) : null,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SkySpacing.s12,
            SkySpacing.s8,
            SkySpacing.s4,
            SkySpacing.s8,
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: SkySpacing.s4,
                  children: <Widget>[
                    if (teamNumber != null)
                      Text(
                        l10n.rosterTeam(teamName(teamNumber)),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    RosterMemberCard(
                      member: member,
                      executed: roster.phase == FlightPhase.completed,
                      identities: identities,
                      parachutes: view.parachutes,
                      onIdentity: editable ? onIdentity : null,
                      onEquipment: editable ? onEquipment : null,
                    ),
                  ],
                ),
              ),
              if (selectable)
                SizedBox.square(
                  dimension: SkyControlSize.minTapTarget,
                  child: Icon(
                    selected ? LucideIcons.circleCheck : LucideIcons.circle,
                    color: theme.colorScheme.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: SkySpacing.s8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SkyRadius.md),
        child: DeletionSwipe(
          scope: DeletionScope.flight,
          enabled: deletable,
          groupTag: roster.flightId,
          onDelete: onRemove,
          child: tile,
        ),
      ),
    );
  }
}

/// 底部选择条：已选 / 可选人数 + 组队。
class _SelectionBar extends StatelessWidget {
  const _SelectionBar({
    required this.selected,
    required this.total,
    required this.busy,
    required this.onFormTeam,
  });

  final int selected;
  final int total;
  final bool busy;
  final VoidCallback? onFormTeam;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Material(
      color: theme.colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: SkySemanticSpacing.screenPadding,
            vertical: SkySpacing.s8,
          ),
          child: Row(
            children: <Widget>[
              Text(
                "$selected/$total",
                style: theme.textTheme.titleSmall?.copyWith(
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
              const Spacer(),
              SkyButton(
                label: l10n.rosterFormTeam,
                icon: LucideIcons.users,
                size: SkyButtonSize.small,
                isFullWidth: false,
                isLoading: busy && onFormTeam != null,
                onPressed: busy ? null : onFormTeam,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RosterSkeleton extends StatelessWidget {
  const _RosterSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
      children: <Widget>[
        for (var i = 0; i < _skeletonRows; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: SkySpacing.s8),
            child: ListTile(
              leading: const CircleAvatar(),
              title: Text(BoneMock.name),
              subtitle: Text(BoneMock.words(3)),
            ),
          ),
      ],
    );
  }
}

const int _skeletonRows = 6;
