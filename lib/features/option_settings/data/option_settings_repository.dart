import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 选项设置接口：跳伞地点 / 机型（`management/options`）、商品（`management/products`）、
/// 现场文书（`management/document-publications`）、身份（`management/identities`）。
class OptionSettingsRepository {
  const OptionSettingsRepository(this._client);

  final DioClient _client;

  static const String _options = "management/options";
  static const String _products = "management/products";
  static const String _documents = "management/document-publications";
  static const String _identities = "management/identities";

  // —— 跳伞地点 / 机型 ——

  /// 含已停用的选项（设置页要能重新启用它们）。
  Future<List<ManagedOption>> options(OptionKind kind) => _guard(
    () async => (await _client.get<List<dynamic>>(
      "$_options/${kind.path}",
      query: <String, dynamic>{"includeDisabled": true},
    )).cast<Map<String, dynamic>>().map(_option).toList(),
  );

  /// 新建与修改同一个 PUT：requestId 让网络重试幂等。
  Future<void> saveOption(
    OptionKind kind,
    OptionDraft d, {
    required String requestId,
  }) => _guard(
    () => _client.put<dynamic>(
      "$_options/${kind.path}/${d.id}",
      data: <String, dynamic>{
        "requestId": requestId,
        "name": d.name.trim(),
        "shortCode": kind.isLocation ? d.shortCode.trim() : null,
        "enabled": d.enabled,
        "revision": d.revision,
        // 非地点不允许带照片（BB 会拒收）；地点为 null 时保留原照片。
        "photoBase64": kind.isLocation ? d.photoBase64 : null,
      },
    ),
  );

  /// 选项删除参数走请求体（与其他模块的查询串不同）。
  Future<void> deleteOption(
    OptionKind kind,
    ManagedOption o,
    DeletionMode mode,
  ) => _guard(
    () => _client.delete<dynamic>(
      "$_options/${kind.path}/${o.id}",
      data: <String, dynamic>{
        "requestId": newRequestId(),
        "revision": o.revision,
        "physical": mode.isPhysical,
        "deletionFlag": mode.flag,
      },
    ),
  );

  /// 地点照片。服务端给的是带版本参数的相对地址，拆成路径 + 查询再请求。
  Future<Uint8List> photo(String url) => _guard(() async {
    final uri = Uri.parse(url);
    final path = uri.path.replaceFirst(RegExp("^/+"), "");
    return Uint8List.fromList(
      await _client.getBytes(path, query: uri.queryParameters),
    );
  });

  // —— 商品 ——

  Future<List<ManagedProduct>> products() => _guard(
    () async => (await _client.get<List<dynamic>>(
      _products,
    )).cast<Map<String, dynamic>>().map(_product).toList(),
  );

  Future<void> saveProduct(ManagedProduct p) => _guard(
    () => _client.put<dynamic>(
      "$_products/${p.id}",
      data: <String, dynamic>{
        "itemCode": p.itemCode,
        "itemName": p.itemName.trim(),
        "itemType": p.itemType,
        "itemVariant": p.itemVariant,
        "priceExclTax": ProductRules.price(p.priceExclTax),
        "taxRate": ProductRules.rate(p.taxPercent),
        "revision": p.revision,
      },
    ),
  );

  Future<void> deleteProduct(ManagedProduct p, DeletionMode mode) => _guard(
    () => _client.delete<dynamic>(
      _deletePath("$_products/${p.id}", p.revision, mode),
    ),
  );

  // —— 现场文书 ——

  Future<DocumentPublication> document(DocumentLocale locale) => _guard(
    () async => _document(
      await _client.get<Map<String, dynamic>>("$_documents/${locale.code}"),
    ),
  );

  Future<DocumentPublication> publish(
    DocumentLocale locale,
    DocumentPublication d, {
    required String requestId,
  }) => _guard(
    () async => _document(
      await _client.put<Map<String, dynamic>>(
        "$_documents/${locale.code}",
        data: <String, dynamic>{
          "requestId": requestId,
          "revision": d.revision,
          "privacy": d.privacy,
          "terms": d.terms,
          "pledge": d.pledge,
        },
      ),
    ),
  );

  // —— 身份 ——

  Future<void> saveIdentity(IdentityDraft d) => _guard(
    () => _client.put<dynamic>(
      "$_identities/${d.code}",
      data: <String, dynamic>{"labels": d.labels, "revision": d.revision},
    ),
  );

  Future<void> deleteIdentity(StaffIdentityRule i, DeletionMode mode) => _guard(
    () => _client.delete<dynamic>(
      _deletePath("$_identities/${i.code}", i.revision, mode),
    ),
  );

  /// BB 删除参数走查询串。
  String _deletePath(String path, int revision, DeletionMode mode) {
    final query = Uri(
      queryParameters: <String, String>{
        "revision": "$revision",
        "physical": "${mode.isPhysical}",
        if (mode.flag != null) "deletionFlag": "${mode.flag}",
      },
    ).query;
    return "$path?$query";
  }

  ManagedOption _option(Map<String, dynamic> j) => ManagedOption(
    id: j["optionId"] as String,
    name: j["name"] as String? ?? "",
    shortCode: j["shortCode"] as String?,
    enabled: j["enabled"] as bool? ?? true,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    photoUrl: j["photoURL"] as String?,
  );

  ManagedProduct _product(Map<String, dynamic> j) => ManagedProduct(
    id: (j["id"] as num).toInt(),
    itemCode: (j["itemCode"] as num?)?.toInt() ?? 0,
    itemName: j["itemName"] as String? ?? "",
    itemType: (j["itemType"] as num?)?.toInt() ?? 1,
    itemVariant: (j["itemVariant"] as num?)?.toInt() ?? 1,
    priceExclTax: _decimal(j["priceExclTax"] as num?, 2),
    taxPercent: _decimal(((j["taxRate"] as num?) ?? 0) * 100, 2),
    priceInclTax: (j["priceInclTax"] as num?)?.toDouble() ?? 0,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
  );

  /// 数值 → 去掉多余尾零的文本（`15000.0` → `15000`，`8.50` → `8.5`）。
  static String _decimal(num? value, int scale) {
    final text = (value ?? 0).toStringAsFixed(scale);
    return text.contains(".") ? text.replaceFirst(RegExp(r"\.?0+$"), "") : text;
  }

  DocumentPublication _document(Map<String, dynamic> j) {
    final docs = (j["documents"] as Map<String, dynamic>?) ?? const {};
    return DocumentPublication(
      version: j["version"] as String? ?? "",
      privacy: docs["privacy"] as String? ?? "",
      terms: docs["terms"] as String? ?? "",
      pledge: docs["pledge"] as String? ?? "",
      revision: (j["revision"] as num?)?.toInt() ?? 0,
    );
  }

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
