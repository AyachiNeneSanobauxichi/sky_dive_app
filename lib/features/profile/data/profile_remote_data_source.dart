import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/profile/data/dto/index.dart";

/// 本人资料数据源（BB `management/profile`）。读取在 auth 的会话加载里完成，这里只管写。
class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._client);

  final DioClient _client;

  static const String _profile = "management/profile";

  Future<void> update(ProfileUpdateDto body) async {
    await _client.put<dynamic>(_profile, data: body.toJson());
  }
}
