import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/controllers/auth_controller.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "operator_mode_controller.g.dart";

/// 本人的统计口径与管理模式。换账号自动重取；未登录为 null。
///
/// keepAlive：多个业务页的删除动作都要同步读它，每次进页面都等一个请求太慢。
/// 各业务页在下拉刷新时调 [refresh]（对齐 CC 每次 reload 先 `refreshStatisticsMode`），
/// 别处改了模式也能在下一次刷新时跟上。
@Riverpod(keepAlive: true)
class OperatorModeController extends _$OperatorModeController {
  @override
  Future<OperatorMode?> build() async {
    final accountId = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.account.accountId,
      ),
    );
    if (accountId == null) return null;
    return ref.read(authRepositoryProvider).operatorMode();
  }

  /// 重新读取。失败以 [Failure] 抛给调用方（旧值保留在 state 里）。
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

/// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。
@riverpod
DeletionOptions deletionOptions(
  Ref ref, {
  required DeletionScope scope,
  required bool enabled,
}) {
  final session = ref.watch(
    authControllerProvider.select((s) => s.value?.sessionOrNull),
  );
  final mode = ref.watch(operatorModeControllerProvider).value;
  if (session == null) return DeletionOptions.none;
  return DeletionPolicy.resolve(
    session: session,
    mode: mode,
    scope: scope,
    enabled: enabled,
  );
}
