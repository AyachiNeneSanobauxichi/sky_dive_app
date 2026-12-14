import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/roster_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 航班人员卡（对齐 CC `ServiceFlightPersonCard`），名单与准备池共用。
///
/// 顾客：姓名 · 小组 · 摄像数 · 未缴费；其他人：头像（有员工头像时显示真实头像）+ 名字。
/// 未完成航班再显示身高 / 体重 / 性别；员工额外有本班身份与伞包两个选择器。
class RosterMemberCard extends ConsumerWidget {
  const RosterMemberCard({
    super.key,
    required this.member,
    this.executed = false,
    this.weightKnown = true,
    this.identities = const <String>[],
    this.parachutes = const <MainParachute>[],
    this.onIdentity,
    this.onEquipment,
  });

  final RosterMember member;

  /// 航班已完成：只留名字（与性别），不再显示可变的体征与装备。
  final bool executed;

  /// 体重是否有档案值；没有时显示"—"而不是 0 kg。
  final bool weightKnown;

  /// 员工可选的本班身份；[onIdentity] 为 null 时只读显示。
  final List<String> identities;
  final ValueChanged<String>? onIdentity;

  /// 可选主伞；[onEquipment] 为 null 时只读显示。传 null id 表示清空。
  final List<MainParachute> parachutes;
  final ValueChanged<String?>? onEquipment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final color = rosterKindColor(context, member.kind);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final isVisitor = member.kind == RosterMemberKind.visitor;
    final name = member.isPlaceholder
        ? l10n.rosterPlaceholder
        : member.preferredName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SkySpacing.s6,
      children: <Widget>[
        Row(
          spacing: SkySpacing.s8,
          children: <Widget>[
            StaffAvatar(
              url: member.avatarUrl,
              size: SkyIconSize.xl,
              fallback: _Initial(
                name: name,
                color: color,
                staff: member.kind == RosterMemberKind.staff,
              ),
            ),
            Flexible(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: isVisitor ? color : null,
                ),
              ),
            ),
            if (isVisitor && (member.groupName?.isNotEmpty ?? false))
              Flexible(
                child: Text(
                  member.groupName!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: muted,
                ),
              ),
          ],
        ),
        if (isVisitor &&
            (member.cameraRequired > 0 || (!executed && member.paid == false)))
          Wrap(
            spacing: SkySpacing.s8,
            children: <Widget>[
              if (member.cameraRequired > 0)
                _Tag(
                  label: l10n.rosterCameraCount(member.cameraRequired),
                  color: theme.colorScheme.primary,
                ),
              if (!executed && member.paid == false)
                _Tag(label: l10n.rosterUnpaid, color: theme.colorScheme.error),
            ],
          ),
        if (!executed && !member.isPlaceholder)
          DefaultTextStyle.merge(
            style: muted,
            child: Wrap(
              spacing: SkySpacing.s16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                _Measure(
                  icon: LucideIcons.ruler,
                  text: member.height == null
                      ? missingValue
                      : l10n.unitCm(formatMeasure(member.height!)),
                ),
                _Measure(
                  icon: LucideIcons.weight,
                  text: weightKnown
                      ? l10n.unitKg(formatMeasure(member.weightKg))
                      : missingValue,
                ),
                if (!isVisitor) Text(genderSymbol(member.gender)),
              ],
            ),
          )
        else if (executed && !isVisitor && !member.isPlaceholder)
          Text(genderSymbol(member.gender), style: muted),
        if (member.isPlaceholder)
          _Measure(
            icon: LucideIcons.squareDashed,
            text: l10n.rosterPlaceholderHint,
            style: muted,
          ),
        if (member.kind == RosterMemberKind.staff)
          Wrap(
            spacing: SkySpacing.s16,
            alignment: WrapAlignment.spaceBetween,
            children: <Widget>[
              _IdentityControl(
                member: member,
                identities: identities,
                color: color,
                onChanged: onIdentity,
              ),
              if (member.boarding)
                _EquipmentControl(
                  member: member,
                  parachutes: parachutes,
                  color: color,
                  onChanged: onEquipment,
                ),
            ],
          ),
      ],
    );
  }
}

class _Initial extends StatelessWidget {
  const _Initial({
    required this.name,
    required this.color,
    required this.staff,
  });

  final String name;
  final Color color;
  final bool staff;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CircleAvatar(
      radius: SkyIconSize.xl / 2,
      backgroundColor: color.withValues(alpha: _tintAlpha),
      child: staff
          ? Icon(LucideIcons.user, size: SkyIconSize.md, color: color)
          : Text(
              name.characters.firstOrNull ?? "",
              style: theme.textTheme.labelLarge?.copyWith(color: color),
            ),
    );
  }
}

/// 类型色的浅底透明度（头像底、标签底）。
const double _tintAlpha = 0.12;

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: _tintAlpha),
        borderRadius: BorderRadius.circular(SkyRadius.chip),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SkySpacing.s8,
          vertical: SkySpacing.s2,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ),
    );
  }
}

class _Measure extends StatelessWidget {
  const _Measure({required this.icon, required this.text, this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: SkySpacing.s4,
      children: <Widget>[
        Icon(icon, size: SkyIconSize.xs, color: style?.color),
        Flexible(child: Text(text, style: style)),
      ],
    );
  }
}

/// 本班身份：可编辑时是下拉菜单，否则是只读文字。
class _IdentityControl extends ConsumerWidget {
  const _IdentityControl({
    required this.member,
    required this.identities,
    required this.color,
    required this.onChanged,
  });

  final RosterMember member;
  final List<String> identities;
  final Color color;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final language = Localizations.localeOf(context).languageCode;
    String title(String code) => session?.identityLabel(code, language) ?? code;
    final current = member.identity;
    final onChanged = this.onChanged;

    return _PickerAnchor<String>(
      icon: LucideIcons.idCard,
      tooltip: l10n.rosterIdentity,
      label: current == null ? missingValue : title(current),
      color: color,
      value: current,
      items: <(String, String)>[
        for (final code in identities) (code, title(code)),
      ],
      onSelected: onChanged == null || identities.isEmpty
          ? null
          : (code) {
              if (code != current) onChanged(code);
            },
    );
  }
}

/// 伞包：可选的是"可用且叠好"的主伞，再加上当前已分配的那顶（对齐 CC）。
class _EquipmentControl extends StatelessWidget {
  const _EquipmentControl({
    required this.member,
    required this.parachutes,
    required this.color,
    required this.onChanged,
  });

  final RosterMember member;
  final List<MainParachute> parachutes;
  final Color color;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final current = member.equipmentId;
    final currentBrand = parachutes
        .where((p) => p.id == current)
        .map((p) => p.brand)
        .firstOrNull;
    final options = parachutes.where((p) => p.id == current || p.selectable);
    final onChanged = this.onChanged;

    return _PickerAnchor<String>(
      icon: LucideIcons.backpack,
      tooltip: l10n.rosterEquipment,
      label:
          currentBrand ??
          (onChanged == null ? missingValue : l10n.rosterChooseEquipment),
      color: onChanged == null
          ? Theme.of(context).colorScheme.onSurfaceVariant
          : color,
      value: current ?? _none,
      items: <(String, String)>[
        (_none, l10n.rosterChooseEquipment),
        for (final p in options) (p.id, p.brand),
      ],
      onSelected: onChanged == null
          ? null
          : (id) {
              final next = id == _none ? null : id;
              if (next != current) onChanged(next);
            },
    );
  }
}

/// 菜单项的 null 值会被当成"取消"，所以"不选伞包"用空串哨兵。
const String _none = "";

/// 图标 + 当前值；可选时点开菜单。热区撑到 44。
class _PickerAnchor<T> extends StatelessWidget {
  const _PickerAnchor({
    required this.icon,
    required this.tooltip,
    required this.label,
    required this.color,
    required this.value,
    required this.items,
    required this.onSelected,
  });

  final IconData icon;
  final String tooltip;
  final String label;
  final Color color;
  final T? value;
  final List<(T, String)> items;
  final ValueChanged<T>? onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSelected = this.onSelected;
    final body = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: SkyControlSize.minTapTarget),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: SkySpacing.s6,
        children: <Widget>[
          Icon(
            icon,
            size: SkyIconSize.xs,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          Text(label, style: theme.textTheme.bodySmall?.copyWith(color: color)),
          if (onSelected != null)
            Icon(LucideIcons.chevronDown, size: SkyIconSize.xs, color: color),
        ],
      ),
    );
    if (onSelected == null) {
      return Semantics(label: tooltip, child: body);
    }
    return PopupMenuButton<T>(
      tooltip: tooltip,
      initialValue: value,
      onSelected: (v) {
        HapticFeedback.selectionClick();
        onSelected(v);
      },
      itemBuilder: (context) => <PopupMenuEntry<T>>[
        for (final (v, text) in items)
          PopupMenuItem<T>(value: v, child: Text(text)),
      ],
      child: body,
    );
  }
}
