import "package:sky_dive/core/network/index.dart";

/// 会员接口（BB `management/members/*`）。
class MembersRemoteDataSource {
  const MembersRemoteDataSource(this._client);

  final DioClient _client;

  static const String _members = "management/members";

  Map<String, dynamic> _page(int page, int size) => <String, dynamic>{
    "page": page,
    "size": size,
  };

  Future<Map<String, dynamic>> members({
    required String type,
    required String query,
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    _members,
    query: <String, dynamic>{
      "type": type,
      "query": query,
      ..._page(page, size),
    },
  );

  Future<Map<String, dynamic>> settlement(String memberId) =>
      _client.get<Map<String, dynamic>>("$_members/$memberId/settlement");

  Future<Map<String, dynamic>> applications(
    String memberId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/applications",
    query: _page(page, size),
  );

  Future<Map<String, dynamic>> application(
    String memberId,
    String applicationId,
  ) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/applications/$applicationId",
  );

  Future<List<int>> file(String memberId, String applicationId, String id) =>
      _client.getBytes(
        "$_members/$memberId/applications/$applicationId/files/$id",
      );

  Future<Map<String, dynamic>> reviews(
    String memberId,
    String applicationId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/applications/$applicationId/reviews",
    query: _page(page, size),
  );

  Future<void> review(
    String memberId,
    String applicationId,
    Map<String, dynamic> body,
  ) async {
    await _client.post<dynamic>(
      "$_members/$memberId/applications/$applicationId/reviews",
      data: body,
    );
  }

  Future<Map<String, dynamic>> settlements(
    String memberId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/settlements",
    query: _page(page, size),
  );

  Future<void> settle(String memberId, Map<String, dynamic> body) async {
    await _client.post<dynamic>("$_members/$memberId/settlement", data: body);
  }

  Future<Map<String, dynamic>> eligibility(String memberId) =>
      _client.get<Map<String, dynamic>>("$_members/$memberId/eligibility");

  Future<void> health(String memberId, Map<String, dynamic> body) async {
    await _client.put<dynamic>("$_members/$memberId/health", data: body);
  }

  Future<void> admit(String memberId, Map<String, dynamic> body) async {
    await _client.post<dynamic>("$_members/$memberId/admissions", data: body);
  }

  Future<Map<String, dynamic>> evaluations(
    String memberId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/school-evaluations",
    query: _page(page, size),
  );

  Future<Map<String, dynamic>> evaluation(String memberId, String id) => _client
      .get<Map<String, dynamic>>("$_members/$memberId/school-evaluations/$id");

  Future<Map<String, dynamic>> candidates(
    String memberId, {
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    "$_members/$memberId/school-evaluations/candidates",
    query: _page(page, size),
  );

  Future<void> evaluate(String memberId, Map<String, dynamic> body) async {
    await _client.post<dynamic>(
      "$_members/$memberId/school-evaluations",
      data: body,
    );
  }
}
