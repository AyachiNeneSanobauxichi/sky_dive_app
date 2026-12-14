import "package:freezed_annotation/freezed_annotation.dart";

part "gift_card.freezed.dart";

/// 礼品券列表的四个互斥分类（对齐 CC `RemoteGiftCardsView.matches`）：
/// 占用中与已核销都算「已使用」；其余无效的归「已失效」；有效的再按是否售出区分。
enum GiftCategory { unsold, sold, used, invalid }

/// 一张礼品券（BB `GiftCardView`，管理接口才返回 CDK）。
///
/// [expiresAt] 是排他上界（截止日次日零点）；页面显示截止日要用 [lastValidAt]。
@freezed
abstract class GiftCard with _$GiftCard {
  const GiftCard._();

  const factory GiftCard({
    required String id,
    required String queryId,
    String? cdk,
    required num faceAmount,
    required num saleAmount,
    required DateTime validFrom,
    required DateTime expiresAt,
    required String platform,
    required String note,
    required bool enabled,
    required int revision,
    required int verificationCount,
    required int deletionStatus,
    String? creatorName,
    String? updaterName,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? consumerType,
    String? consumerName,
    String? consumerEmail,
    String? bookingId,
    String? memberId,
    DateTime? usedAt,
    DateTime? soldAt,
    DateTime? reservedUntil,
  }) = _GiftCard;

  bool get isDeleted => deletionStatus != 0;

  /// 还有未过期的占用（下单后尚未核销）。
  bool isReserved(DateTime now) =>
      reservedUntil != null && reservedUntil!.isAfter(now);

  bool isInUse(DateTime now) => usedAt != null || isReserved(now);

  DateTime get lastValidAt => expiresAt.subtract(const Duration(seconds: 1));

  GiftCategory category(DateTime now) {
    if (isInUse(now)) return GiftCategory.used;
    final valid =
        !isDeleted &&
        enabled &&
        !validFrom.isAfter(now) &&
        expiresAt.isAfter(now);
    if (!valid) return GiftCategory.invalid;
    return soldAt == null ? GiftCategory.unsold : GiftCategory.sold;
  }

  /// CDK 每 4 位一组，便于口头核对；缺失返回 null。
  String? get formattedCdk {
    final code = cdk;
    if (code == null || code.isEmpty) return null;
    final groups = <String>[];
    for (var i = 0; i < code.length; i += GiftCardRules.cdkGroup) {
      groups.add(
        code.substring(
          i,
          i + GiftCardRules.cdkGroup > code.length
              ? code.length
              : i + GiftCardRules.cdkGroup,
        ),
      );
    }
    return groups.join("-");
  }
}

/// 礼品券合计（金额按 JPY 整数显示）。`sold` 金额是售卖额，其余是面额。
@freezed
abstract class GiftTotals with _$GiftTotals {
  const factory GiftTotals({
    required int issuedCount,
    required num issuedAmount,
    required int validCount,
    required num validAmount,
    required int invalidCount,
    required num invalidAmount,
    required int soldCount,
    required num soldAmount,
    required int usedCount,
    required num usedAmount,
    required int unusedValidCount,
    required num unusedValidAmount,
    required int unusedInvalidCount,
    required num unusedInvalidAmount,
  }) = _GiftTotals;
}

/// 一次核销（或核销后又恢复）的记录。
@freezed
abstract class GiftHistory with _$GiftHistory {
  const factory GiftHistory({
    required String consumerType,
    required String consumerName,
    required String consumerEmail,
    DateTime? usedAt,
    DateTime? releasedAt,
    required num grossAmount,
    required num deductedAmount,
    required num payableAmount,
  }) = _GiftHistory;
}

/// 官网礼品功能开关（与手机端管理独立）。
@freezed
abstract class GiftFeature with _$GiftFeature {
  const factory GiftFeature({required bool enabled, required int revision}) =
      _GiftFeature;
}

/// 礼品券页面数据：开关、全部券、合计（一次读齐，避免三者口径错位）。
@freezed
abstract class GiftCardsView with _$GiftCardsView {
  const factory GiftCardsView({
    required GiftFeature feature,
    required List<GiftCard> cards,
    required GiftTotals totals,
  }) = _GiftCardsView;
}

/// 新建 / 编辑表单。日期都是东京营业日 `yyyy-MM-dd`，截止日含当天。
@freezed
abstract class GiftCardDraft with _$GiftCardDraft {
  const GiftCardDraft._();

  const factory GiftCardDraft({
    required int faceAmount,
    required int saleAmount,
    required String startKey,
    required String endKey,
    required String platform,
    required String note,
    required bool enabled,
  }) = _GiftCardDraft;

  bool get valid =>
      faceAmount >= 0 &&
      faceAmount <= GiftCardRules.maxAmount &&
      saleAmount >= 0 &&
      saleAmount <= GiftCardRules.maxAmount &&
      endKey.compareTo(startKey) >= 0 &&
      platform.trim().isNotEmpty &&
      platform.length <= GiftCardRules.maxPlatformLength &&
      note.length <= GiftCardRules.maxNoteLength;
}

/// 服务端导出的 CSV。
typedef GiftExport = ({String filename, String content});

/// 礼品券规则（与 BB `GiftCardService.Form` 校验一致）。
abstract final class GiftCardRules {
  static const int maxAmount = 9999999999;
  static const int maxQuantity = 100;
  static const int queryIdLength = 16;
  static const int maxPlatformLength = 50;
  static const int maxNoteLength = 1000;
  static const int cdkGroup = 4;
  static const String online = "ONLINE";
  static const String offline = "OFFLINE";
}
