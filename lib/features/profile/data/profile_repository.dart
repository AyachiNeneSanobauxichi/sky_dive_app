import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/profile/data/dto/index.dart";
import "package:sky_dive/features/profile/data/profile_remote_data_source.dart";
import "package:sky_dive/features/profile/domain/index.dart";

class ProfileRepository {
  const ProfileRepository(this._source);

  final ProfileRemoteDataSource _source;

  /// 保存本人资料。失败抛 [Failure]（版本冲突是 `MG003` 业务失败，文案由服务端给）。
  Future<void> update(ProfileUpdate update) async {
    try {
      await _source.update(ProfileUpdateDto.fromEntity(update));
    } on AppException catch (e) {
      throw e.toFailure();
    }
  }
}
