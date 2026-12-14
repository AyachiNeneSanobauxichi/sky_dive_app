import "package:sky_dive/core/network/index.dart";

/// 概要数据源：BB `management/overview`（只取汇总数字，不拉顾客个人资料）。
class OverviewRemoteDataSource {
  const OverviewRemoteDataSource(this._client);

  final DioClient _client;

  static const String _overview = "management/overview";

  Future<Map<String, dynamic>> overview() =>
      _client.get<Map<String, dynamic>>(_overview);
}
