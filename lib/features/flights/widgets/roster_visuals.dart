import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 名单成员的类型色（对齐 CC `ParticipantKind.color`）：
/// 顾客 = 成功绿、员工 = 品牌蓝、独立跳伞员 = 正文色、学员 = 警示橙。
/// 同一种颜色贯穿名单、准备池与航班卡，员工靠颜色就能扫出"谁是顾客"。
Color rosterKindColor(BuildContext context, RosterMemberKind kind) {
  final scheme = Theme.of(context).colorScheme;
  final status = context.statusColors;
  return switch (kind) {
    RosterMemberKind.visitor => status.success,
    RosterMemberKind.staff => scheme.primary,
    RosterMemberKind.funJump => scheme.onSurface,
    RosterMemberKind.school => status.warning,
    RosterMemberKind.placeholder => scheme.onSurfaceVariant,
  };
}

/// 起飞条件问题码 → 本地化说明。
String rosterIssueLabel(String code, AppLocalizations l10n) =>
    switch (RosterIssue.fromCode(code)) {
      RosterIssue.load => l10n.rosterIssueLoad,
      RosterIssue.pilot => l10n.rosterIssuePilot,
      RosterIssue.tandem => l10n.rosterIssueTandem,
      RosterIssue.camera => l10n.rosterIssueCamera,
      RosterIssue.mainParachute => l10n.rosterIssueMainParachute,
      RosterIssue.other => l10n.rosterIssueOther,
    };

/// 性别符号（1 男 / 2 女 / 其他）。符号不是文案，三种语言通用。
String genderSymbol(int? gender) => switch (gender) {
  null => _missing,
  1 => "♂",
  2 => "♀",
  _ => "⚥",
};

/// 数值缺失时的占位符。
const String _missing = "—";
const String missingValue = _missing;

/// 体重 / 身高这类最多一位小数的数值：整数不带 `.0`。
String formatMeasure(double value) {
  final rounded = (value * _tenths).round() / _tenths;
  return rounded == rounded.roundToDouble()
      ? rounded.toInt().toString()
      : rounded.toStringAsFixed(1);
}

const int _tenths = 10;
