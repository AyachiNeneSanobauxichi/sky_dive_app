import "package:freezed_annotation/freezed_annotation.dart";

part "no_fly.freezed.dart";

/// 禁飞卡片上的人（列表项或搜索结果）。
@freezed
abstract class NoFlyPerson with _$NoFlyPerson {
  const NoFlyPerson._();

  const factory NoFlyPerson({
    required String memberId,
    required String loginNo,
    required String name,
    String? nickname,
  }) = _NoFlyPerson;

  /// 卡片优先显示昵称。
  String get preferredName {
    final nick = nickname?.trim();
    return nick == null || nick.isEmpty ? name : nick;
  }
}

/// 禁飞规则：从 [effectiveFrom]（东京营业日）起禁飞，直到手动取消。
@freezed
abstract class NoFlyRule with _$NoFlyRule {
  const NoFlyRule._();

  const factory NoFlyRule({
    required String effectiveFrom,
    required bool active,
    required String note,
    required int revision,
  }) = _NoFlyRule;

  /// 已生效（今天在生效日之后）；生效日在未来 = 待生效。
  bool bannedOn(String todayKey) =>
      active && effectiveFrom.compareTo(todayKey) <= 0;
}

@freezed
abstract class NoFlyStatus with _$NoFlyStatus {
  const factory NoFlyStatus({
    required String memberId,

    /// 旧系统的会员停用状态（与禁飞无关，需另行处理）。
    required bool legacySuspended,
    NoFlyRule? rule,
  }) = _NoFlyStatus;
}

abstract final class NoFlyRules {
  static const int maxNoteLength = 1000;
  static const int maxQueryLength = 100;
}
