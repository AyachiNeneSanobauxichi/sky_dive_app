import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/profile/data/index.dart";
import "package:sky_dive/features/profile/domain/index.dart";

part "profile_controller.g.dart";

@riverpod
ProfileRepository profileRepository(Ref ref) =>
    ProfileRepository(ProfileRemoteDataSource(ref.watch(dioClientProvider)));

/// 资料保存动作。state 只表达"这次提交"的进行态 / 失败，数据本身在会话里。
@riverpod
class ProfileEditController extends _$ProfileEditController {
  @override
  FutureOr<void> build() {}

  /// 保存成功后刷新会话：资料卡、身份、版本号都以服务端回读为准。
  /// 失败以 [Failure] 抛给页面（页面要留在原地让员工改）。
  Future<void> save(ProfileUpdate update) async {
    state = const AsyncLoading<void>();
    try {
      await ref.read(profileRepositoryProvider).update(update);
      await ref.read(authControllerProvider.notifier).refreshSession();
      // 管理开关决定删除种类与统计开关，改了就立即重读。
      if (update.managementEnabled != null) {
        await ref.read(operatorModeControllerProvider.notifier).refresh();
      }
      state = const AsyncData<void>(null);
    } on Object catch (error, stack) {
      state = AsyncError<void>(error, stack);
      rethrow;
    }
  }
}
