import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/gift_cards/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 礼品券接口（BB `management/gift-cards*`）。字段是 snake_case；
/// 原始 / 修正口径由服务端按当前操作模式决定，客户端不传。
class GiftCardsRepository {
  const GiftCardsRepository(this._client);

  final DioClient _client;

  static const String _base = "management/gift-cards";

  Future<GiftCardsView> load() => _guard(() async {
    final feature = _feature(
      await _client.get<Map<String, dynamic>>("$_base/feature"),
    );
    final cards = await readAllPages<GiftCard>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_base/page",
        query: <String, dynamic>{"page": page, "size": defaultPageSize},
      ),
      _card,
    );
    final totals = _totals(
      await _client.get<Map<String, dynamic>>("$_base/totals"),
    );
    return GiftCardsView(feature: feature, cards: cards, totals: totals);
  });

  Future<GiftFeature> feature() => _guard(
    () async =>
        _feature(await _client.get<Map<String, dynamic>>("$_base/feature")),
  );

  Future<GiftFeature> setFeature({
    required int revision,
    required bool enabled,
  }) => _guard(
    () async => _feature(
      await _client.put<Map<String, dynamic>>(
        "$_base/feature",
        data: <String, dynamic>{
          "requestId": newRequestId(),
          "revision": revision,
          "enabled": enabled,
        },
      ),
    ),
  );

  Future<List<GiftHistory>> history(String id) => _guard(() async {
    final rows = await _client.get<List<dynamic>>("$_base/$id/history");
    return rows.cast<Map<String, dynamic>>().map(_history).toList();
  });

  Future<GiftExport> exportUnsold() => _guard(() async {
    final j = await _client.get<Map<String, dynamic>>("$_base/export-unsold");
    return (filename: j["filename"] as String, content: j["content"] as String);
  });

  /// 批量生成。同一表单 + 数量重试必须复用 [requestId]，服务端据此幂等。
  Future<void> create(
    GiftCardDraft draft, {
    required int quantity,
    required String requestId,
  }) => _guard(() async {
    await _client.post<dynamic>(
      "$_base/batch",
      data: <String, dynamic>{
        "requestId": requestId,
        "quantity": quantity,
        "card": _form(draft, 0),
      },
    );
  });

  Future<void> update(GiftCard card, GiftCardDraft draft) => _guard(() async {
    await _client.put<dynamic>(
      "$_base/${card.id}",
      data: _form(draft, card.revision),
    );
  });

  Future<void> markSold(GiftCard card) => _guard(() async {
    await _client.post<dynamic>(
      "$_base/${card.id}/sold",
      query: <String, dynamic>{"revision": card.revision},
    );
  });

  /// BB 删除参数走查询串（`revision`、`physical`、`deletionFlag`）。
  Future<void> delete(GiftCard card, DeletionMode mode) => _guard(() async {
    final query = Uri(
      queryParameters: <String, String>{
        "revision": "${card.revision}",
        "physical": "${mode.isPhysical}",
        if (mode.flag != null) "deletionFlag": "${mode.flag}",
      },
    ).query;
    await _client.delete<dynamic>("$_base/${card.id}?$query");
  });

  /// 生效日零点起；截止日含当天，存次日零点作排他上界。
  Map<String, dynamic> _form(GiftCardDraft d, int revision) {
    final end = BusinessTime.dateOf(d.endKey)!.add(const Duration(days: 1));
    return <String, dynamic>{
      "faceAmount": d.faceAmount,
      "saleAmount": d.saleAmount,
      "validFrom": BusinessTime.toIso(
        BusinessTime.instantAt(d.startKey, 0, 0)!,
      ),
      "expiresAt": BusinessTime.toIso(
        BusinessTime.instantAt(BusinessTime.keyOf(end), 0, 0)!,
      ),
      "platform": d.platform.trim(),
      "note": d.note,
      "enabled": d.enabled,
      "revision": revision,
    };
  }

  GiftFeature _feature(Map<String, dynamic> j) => GiftFeature(
    enabled: j["enabled"] as bool? ?? false,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
  );

  GiftCard _card(Map<String, dynamic> j) => GiftCard(
    id: j["card_id"] as String,
    queryId: j["query_id"] as String? ?? "",
    cdk: j["cdk"] as String?,
    faceAmount: j["face_amount"] as num? ?? 0,
    saleAmount: j["sale_amount"] as num? ?? 0,
    validFrom: BusinessTime.parse(j["valid_from"] as String?) ?? DateTime(0),
    expiresAt: BusinessTime.parse(j["expires_at"] as String?) ?? DateTime(0),
    platform: j["platform"] as String? ?? "",
    note: j["note"] as String? ?? "",
    enabled: j["enabled"] as bool? ?? false,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    verificationCount: (j["verification_count"] as num?)?.toInt() ?? 0,
    deletionStatus: (j["deletion_status"] as num?)?.toInt() ?? 0,
    creatorName: j["creator_name"] as String?,
    updaterName: j["updater_name"] as String?,
    createdAt: BusinessTime.parse(j["created_at"] as String?),
    updatedAt: BusinessTime.parse(j["updated_at"] as String?),
    consumerType: j["consumer_type"] as String?,
    consumerName: j["consumer_name"] as String?,
    consumerEmail: j["consumer_email"] as String?,
    bookingId: j["booking_id"] as String?,
    memberId: j["member_id"] as String?,
    usedAt: BusinessTime.parse(j["used_at"] as String?),
    soldAt: BusinessTime.parse(j["sold_at"] as String?),
    reservedUntil: BusinessTime.parse(j["reserved_until"] as String?),
  );

  GiftTotals _totals(Map<String, dynamic> j) {
    int c(String k) => (j[k] as num?)?.toInt() ?? 0;
    num a(String k) => j[k] as num? ?? 0;
    return GiftTotals(
      issuedCount: c("issued_count"),
      issuedAmount: a("issued_amount"),
      validCount: c("valid_count"),
      validAmount: a("valid_amount"),
      invalidCount: c("invalid_count"),
      invalidAmount: a("invalid_amount"),
      soldCount: c("sold_count"),
      soldAmount: a("sold_amount"),
      usedCount: c("used_count"),
      usedAmount: a("used_amount"),
      unusedValidCount: c("unused_valid_count"),
      unusedValidAmount: a("unused_valid_amount"),
      unusedInvalidCount: c("unused_invalid_count"),
      unusedInvalidAmount: a("unused_invalid_amount"),
    );
  }

  GiftHistory _history(Map<String, dynamic> j) => GiftHistory(
    consumerType: j["consumer_type"] as String? ?? "",
    consumerName: j["consumer_name"] as String? ?? "",
    consumerEmail: j["consumer_email"] as String? ?? "",
    usedAt: BusinessTime.parse(j["used_at"] as String?),
    releasedAt: BusinessTime.parse(j["released_at"] as String?),
    grossAmount: j["gross_amount"] as num? ?? 0,
    deductedAmount: j["deducted_amount"] as num? ?? 0,
    payableAmount: j["payable_amount"] as num? ?? 0,
  );

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AppException catch (e) {
      throw e.toFailure();
    } on Failure {
      rethrow;
    } on TypeError {
      throw const Failure.unknown();
    }
  }
}
