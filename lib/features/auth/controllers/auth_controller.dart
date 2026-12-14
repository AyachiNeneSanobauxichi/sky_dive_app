import "dart:async";

import "package:flutter/painting.dart" show PaintingBinding;
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/core/storage/index.dart";
import "package:sky_dive/features/auth/data/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "auth_controller.g.dart";

/// Auth 数据源 DI。
@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) =>
    AuthRemoteDataSource(ref.watch(dioClientProvider));

/// Auth 仓库 DI。
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepository(ref.watch(authRemoteDataSourceProvider));

/// 全局登录态控制器（对齐 CC `OperationalSession`）。
///
/// - `AsyncLoading`（仅冷启动 [build] 期间）：登录态未定，路由停在 splash。
/// - `AsyncData(AuthState)`：已定态，驱动路由守卫重定向。
///
/// 登录 / 改密 / 登出**不**把本 provider 置 loading，以免误触发 splash——按钮 loading 由
/// 页面各自的本地标记承载；失败以 [Failure] 上抛，页面本地捕获提示。
///
/// keepAlive 必需：autoDispose 会在无监听者时重跑 [build]，造成登录态抖动甚至误登出。
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  /// 等服务端确认登出的上限。这是业务等待而非动效时长，故不取 `SkyMotion`。
  static const Duration _serverLogoutTimeout = Duration(seconds: 5);

  /// 会话代数：每次登录 / 清会话自增。异步请求回来时代数变了，说明期间换过账号或
  /// 已登出——旧结果必须丢弃，不能把上一个人的资料写进新会话（对应 CC `sessionGeneration`）。
  int _generation = 0;

  AuthRepository get _repo => ref.read(authRepositoryProvider);
  SecureStorage get _storage => ref.read(secureStorageProvider);
  AccessTokenStore get _tokenStore => ref.read(accessTokenStoreProvider);

  @override
  Future<AuthState> build() async {
    // 订阅拦截器广播的「会话失效」事件，翻转为未登录。
    final sub = ref
        .watch(authEventsProvider)
        .onUnauthorized
        .listen((_) => _onSessionExpired());
    ref.onDispose(sub.cancel);

    // 门禁 Cookie 先进内存：恢复会话的第一个请求就要带上它。
    await ref.read(testGateStoreProvider).load();

    final stored = await _storage.readSession();
    if (stored == null || stored.isExpiredAt(DateTime.now())) {
      await _clearSession();
      return const AuthState.unauthenticated();
    }

    _tokenStore.set(stored.accessToken);
    try {
      return await _resolve(_generation);
    } on UnauthorizedFailure {
      await _clearSession();
      return const AuthState.unauthenticated(
        reason: SignedOutReason.sessionExpired,
      );
    } on Object {
      // 网络不通 / 服务端故障：本次进不去，但**保留**已存的令牌——
      // 下次启动网络好了还能直接恢复，不必为一次断网重新输密码。
      _tokenStore.clear();
      return const AuthState.unauthenticated();
    }
  }

  /// 用当前令牌确定会话：先问 `auth/me` 要不要改密，再取账号与规则契约。
  Future<AuthState> _resolve(int generation) async {
    final status = await _repo.sessionStatus();
    _ensureGeneration(generation);
    if (status.passwordChangeRequired) {
      return AuthState.passwordChangeRequired(
        accountRevision: status.accountRevision,
      );
    }
    final session = await _repo.loadSession();
    _ensureGeneration(generation);
    return AuthState.authenticated(session);
  }

  void _ensureGeneration(int generation) {
    if (generation != _generation) throw const _StaleSession();
  }

  /// 账号密码登录。
  ///
  /// [gateUsername] / [gatePassword] 是测试站门禁凭据，与业务账号**无关**；
  /// 都留空时复用已保存的门禁 Cookie。成功返回新的登录态（已落地到 [state]）。
  Future<AuthState> signIn({
    required String username,
    required String password,
    String gateUsername = "",
    String gatePassword = "",
  }) async {
    final generation = ++_generation;
    try {
      await _authenticateGate(gateUsername, gatePassword);
      final grant = await _repo.login(username: username, password: password);
      _ensureGeneration(generation);
      _tokenStore.set(grant.accessToken);

      final next = await _resolve(generation);
      if (next is Authenticated) {
        await _writeStorage(
          () => _storage.writeSession(
            StoredSession(
              accessToken: grant.accessToken,
              expiresAt: grant.expiresAt,
            ),
          ),
        );
      } else {
        // 改密前的受限令牌只放本次内存：关掉 app 后要重新用临时密码登录。
        await _storage.clear();
      }
      await _writeStorage(
        () => _storage.writeRememberedUsername(username.trim()),
      );
      state = AsyncData(next);
      return next;
    } on _StaleSession {
      // 登录途中被新的登录 / 登出顶替：这次结果作废，什么都不改。
      return state.value ?? const AuthState.unauthenticated();
    } on Object {
      if (generation == _generation) _tokenStore.clear();
      rethrow;
    }
  }

  Future<void> _authenticateGate(String username, String password) async {
    try {
      await ref
          .read(testGateClientProvider)
          .authenticate(
            username: username,
            password: password,
            origin: ref.read(testGateStoreProvider).origin,
          );
    } on AppException catch (e) {
      throw e.toFailure();
    }
  }

  /// 重新拉取账号与规则（回到前台、下拉刷新、改完资料后）。
  ///
  /// 失败以 [Failure] 上抛给调用方提示；会话失效由拦截器事件统一处理，这里不重复。
  Future<void> refreshSession() async {
    if (state.value is! Authenticated) return;
    final generation = _generation;
    try {
      final next = await _resolve(generation);
      if (generation == _generation) state = AsyncData(next);
    } on _StaleSession {
      return;
    }
  }

  /// 本人改密（首次登录强制改密与"我的"里主动改密共用）。
  ///
  /// 成功后 BB 吊销该账号**全部**会话，所以这里直接本地登出、不再请求 `auth/logout`；
  /// 保存过的生物识别凭据存的是旧密码，一并删除，免得下次 Face ID 登录必然失败。
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final revision = switch (state.value) {
      PasswordChangeRequired(:final accountRevision) => accountRevision,
      Authenticated(:final session) => session.account.revision,
      _ => null,
    };
    if (revision == null) throw const Failure.unauthorized();

    await _repo.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      revision: revision,
    );
    await _storage.deleteBiometricCredential();
    await _clearSession();
    state = const AsyncData(
      AuthState.unauthenticated(reason: SignedOutReason.passwordChanged),
    );
  }

  /// 登出：请求后端吊销会话（尽力而为、有等待上限），无论成败都清空本地会话。
  ///
  /// 先请求再清 token：鉴权头是拦截器在发送那一刻取的，先清就等于发了个匿名请求，
  /// 服务端那边的会话根本不会被吊销。离线时照样本地登出，但不声称服务端已吊销。
  Future<void> logout() async {
    if (state.value is Unauthenticated) return;
    try {
      await _repo.logout().timeout(_serverLogoutTimeout);
    } on Object {
      // 后端登出失败 / 超时不阻塞本地登出。
    }
    await _clearSession();
    state = const AsyncData(AuthState.unauthenticated());
  }

  /// 会话失效（拦截器广播）：先翻转态（立刻离开需要登录的页面），再清理。
  Future<void> _onSessionExpired() async {
    if (state.value is Unauthenticated) return;
    state = const AsyncData(
      AuthState.unauthenticated(reason: SignedOutReason.sessionExpired),
    );
    try {
      await _clearSession();
    } on Object {
      // 安全存储抹除失败不影响"已登出"这个结论，下次登录会覆盖写入。
    }
  }

  /// 清空本地会话：内存令牌、持久化令牌、图片解码缓存（换账号不该闪出上一个人的头像）。
  ///
  /// 各页面的数据缓存不用在这里逐个清：业务 controller 都是 autoDispose，
  /// 登出触发重定向后整个外壳卸载，无监听者即销毁，下次登录重新取数。
  Future<void> _clearSession() async {
    _generation++;
    _tokenStore.clear();
    await _storage.clear();
    PaintingBinding.instance.imageCache
      ..clear()
      ..clearLiveImages();
  }

  /// 安全存储写失败（钥匙串不可用、设备未解锁）转成明确的失败，而不是一个平台异常。
  Future<void> _writeStorage(Future<void> Function() write) async {
    try {
      await write();
    } on Object {
      throw const Failure.secureStorage();
    }
  }
}

/// 内部信号：异步结果回来时会话已经换代，结果作废。
class _StaleSession implements Exception {
  const _StaleSession();
}
