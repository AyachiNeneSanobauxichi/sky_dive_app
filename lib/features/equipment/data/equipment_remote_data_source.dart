import "package:sky_dive/core/network/index.dart";

/// 装备数据源：主伞池（`management/main-parachutes`）、伞具工程（`management/equipment`）、
/// 工作区文件上传（叠伞照片）。
class EquipmentRemoteDataSource {
  const EquipmentRemoteDataSource(this._client);

  final DioClient _client;

  static const String _pool = "management/main-parachutes";
  static const String _equipment = "management/equipment";

  Future<List<dynamic>> pool() => _client.get<List<dynamic>>(
    _pool,
    query: <String, dynamic>{"all": "true"},
  );

  Future<List<dynamic>> todayCounts() =>
      _client.get<List<dynamic>>("$_pool/today-counts");

  Future<void> membership(
    String id, {
    required bool included,
    required int revision,
    required bool physical,
    int? deletionFlag,
  }) async {
    await _client.put<dynamic>(
      "$_pool/$id",
      data: <String, dynamic>{
        "included": included,
        "revision": revision,
        "physical": physical,
        "deletionFlag": deletionFlag,
      },
    );
  }

  Future<void> pack(
    String id, {
    required String requestId,
    required String photoId,
    required int revision,
  }) async {
    await _client.post<dynamic>(
      "$_pool/$id/packing",
      data: <String, dynamic>{
        "requestId": requestId,
        "photoId": photoId,
        "revision": revision,
      },
    );
  }

  /// 上传工作区文件（同 id 重传幂等），返回文件信息。
  Future<Map<String, dynamic>> uploadWorkspaceFile(
    String id,
    List<int> bytes, {
    required String module,
    required String name,
    required String type,
  }) => _client.postBytes<Map<String, dynamic>>(
    "management/workspace-files/$id",
    bytes,
    query: <String, dynamic>{"module": module, "name": name, "type": type},
  );

  Future<Map<String, dynamic>> gears({
    required String query,
    required String category,
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    _equipment,
    query: <String, dynamic>{
      "query": query,
      "category": category,
      "page": page,
      "size": size,
    },
  );

  Future<Map<String, dynamic>> gear(String id) =>
      _client.get<Map<String, dynamic>>("$_equipment/$id/engineering");

  Future<Map<String, dynamic>> history(
    String id, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_equipment/$id/engineering/history",
    query: <String, dynamic>{"page": page, "size": size},
  );

  Future<void> saveGear(String id, Map<String, dynamic> body) async {
    await _client.put<dynamic>("$_equipment/$id", data: body);
  }

  Future<void> repack(String id, Map<String, dynamic> body) async {
    await _client.post<dynamic>(
      "$_equipment/$id/engineering/repack",
      data: body,
    );
  }

  Future<void> deleteGear(String id, {required String sourceHash}) async {
    await _client.delete<dynamic>(
      "$_equipment/$id?sourceHash=${Uri.encodeQueryComponent(sourceHash)}",
      data: <String, dynamic>{},
    );
  }

  Future<List<int>> document(String id, String slot) =>
      _client.getBytes("$_equipment/$id/documents/$slot");
}
