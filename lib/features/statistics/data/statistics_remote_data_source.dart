import "package:sky_dive/core/network/index.dart";

/// 统计接口（BB `management/statistics/*`）。
class StatisticsRemoteDataSource {
  const StatisticsRemoteDataSource(this._client);

  final DioClient _client;

  static const String _base = "management/statistics";

  Map<String, dynamic> _range(String from, String to) => <String, dynamic>{
    "from": from,
    "to": to,
  };

  Future<void> setMode({required bool corrected}) async {
    await _client.put<dynamic>(
      "$_base/mode",
      data: <String, dynamic>{"corrected": corrected},
    );
  }

  Future<Map<String, dynamic>> report(String from, String to) =>
      _client.get<Map<String, dynamic>>(_base, query: _range(from, to));

  Future<Map<String, dynamic>> finance(String from, String to) => _client
      .get<Map<String, dynamic>>("$_base/finance", query: _range(from, to));

  Future<Map<String, dynamic>> comparison(String from, String to) =>
      _client.get<Map<String, dynamic>>(
        "$_base/finance/comparison",
        query: _range(from, to),
      );

  Future<Map<String, dynamic>> export(String from, String to) => _client
      .get<Map<String, dynamic>>("$_base/export", query: _range(from, to));

  Future<void> displayValues(Map<String, dynamic> body) async {
    await _client.put<dynamic>("$_base/display-values", data: body);
  }

  Future<void> addItem(String id, Map<String, dynamic> body) async {
    await _client.put<dynamic>("$_base/finance/items/$id", data: body);
  }

  Future<void> entry(String itemId, String day, Map<String, dynamic> body) =>
      _client.put<dynamic>("$_base/finance/items/$itemId/$day", data: body);

  Future<void> rate(String code, Map<String, dynamic> body) async {
    await _client.put<dynamic>("$_base/finance/rates/$code", data: body);
  }

  Future<Map<String, dynamic>> unifyPreview(String from, String to) =>
      _client.get<Map<String, dynamic>>(
        "$_base/unify-preview",
        query: <String, dynamic>{"auditFrom": from, "auditTo": to},
      );

  Future<void> unify(Map<String, dynamic> body) async {
    await _client.post<dynamic>("$_base/unify", data: body);
  }

  /// 证据上传到工作区（同 id 重传幂等）。
  Future<Map<String, dynamic>> uploadFile(
    String id,
    List<int> bytes, {
    required String name,
    required String type,
  }) => _client.postBytes<Map<String, dynamic>>(
    "management/workspace-files/$id",
    bytes,
    query: <String, dynamic>{
      "module": "statistics",
      "name": name,
      "type": type,
    },
  );

  Future<List<int>> file(String id) =>
      _client.getBytes("management/workspace-files/$id/content");
}
