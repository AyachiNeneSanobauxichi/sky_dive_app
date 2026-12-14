import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/no_fly/domain/index.dart";

/// 禁飞接口（BB `management/no-fly*`、`management/members/{id}/no-fly`）。
///
/// 结构简单，直接在仓库里解析，不单设 DTO：字段与实体一一对应。
class NoFlyRepository {
  const NoFlyRepository(this._client);

  final DioClient _client;

  static const int pageSize = 50;

  NoFlyPerson _person(Map<String, dynamic> j) => NoFlyPerson(
    memberId: j["memberId"] as String,
    loginNo: j["loginNo"] as String? ?? "",
    name: j["name"] as String? ?? "",
    nickname: j["nickname"] as String?,
  );

  /// 已设置禁飞的会员（默认只看生效中的）。
  Future<PageDto<NoFlyPerson>> list({
    required bool activeOnly,
    required int page,
  }) => _guard(
    () async => PageDto<NoFlyPerson>.fromJson(
      await _client.get<Map<String, dynamic>>(
        "management/no-fly",
        query: <String, dynamic>{
          "activeOnly": activeOnly,
          "page": page,
          "size": pageSize,
        },
      ),
      _person,
    ),
  );

  /// 按会员号或姓名找人（只要 `noFly.use`，不暴露会员申请）。
  Future<PageDto<NoFlyPerson>> search(String query, {required int page}) =>
      _guard(
        () async => PageDto<NoFlyPerson>.fromJson(
          await _client.get<Map<String, dynamic>>(
            "management/no-fly/members",
            query: <String, dynamic>{
              "query": query,
              "page": page,
              "size": pageSize,
            },
          ),
          _person,
        ),
      );

  Future<NoFlyStatus> status(String memberId) => _guard(
    () async =>
        _status(await _client.get<Map<String, dynamic>>(_path(memberId))),
  );

  Future<NoFlyStatus> save(
    String memberId, {
    required String requestId,
    required int revision,
    required String effectiveFrom,
    required String note,
  }) => _guard(
    () async => _status(
      await _client.put<Map<String, dynamic>>(
        _path(memberId),
        data: <String, dynamic>{
          "requestId": requestId,
          "revision": revision,
          "effectiveFrom": effectiveFrom,
          "note": note,
        },
      ),
    ),
  );

  Future<NoFlyStatus> revoke(
    String memberId, {
    required String requestId,
    required int revision,
  }) => _guard(
    () async => _status(
      await _client.post<Map<String, dynamic>>(
        "${_path(memberId)}/revoke",
        data: <String, dynamic>{"requestId": requestId, "revision": revision},
      ),
    ),
  );

  String _path(String memberId) => "management/members/$memberId/no-fly";

  NoFlyStatus _status(Map<String, dynamic> j) {
    final rule = j["rule"] as Map<String, dynamic>?;
    return NoFlyStatus(
      memberId: j["memberId"] as String,
      legacySuspended: j["legacySuspended"] as bool? ?? false,
      rule: rule == null
          ? null
          : NoFlyRule(
              effectiveFrom: rule["effectiveFrom"] as String,
              active: rule["active"] as bool,
              note: rule["note"] as String? ?? "",
              revision: (rule["revision"] as num).toInt(),
            ),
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
