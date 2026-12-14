import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/features/auth/data/auth_remote_data_source.dart";
import "package:sky_dive/features/auth/data/dto/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";

/// Auth 仓库：负责 DTO→Entity 映射，并把底层 [AppException] 统一转成面向 UI 的
/// [Failure] 抛出。controller 只依赖本类，不接触 DataSource / DTO / Dio。
class AuthRepository {
  const AuthRepository(this._source);

  final AuthRemoteDataSource _source;

  /// 账号密码登录。
  ///
  /// 账号 `trim`：手机键盘在词尾自动补的那个空格是最常见的"登录失败"来源，
  /// 而用户完全看不见它。密码**不 trim**——空格是密码的合法组成部分。
  Future<LoginGrant> login({
    required String username,
    required String password,
  }) => _guard(() async {
    final json = await _source.login(
      LoginRequestDto(loginName: username.trim(), password: password),
    );
    return LoginResponseDto.fromJson(json).toEntity();
  });

  /// 当前令牌对应的会话状态（是否须先改密）。
  Future<SessionStatus> sessionStatus() => _guard(() async {
    final json = await _source.me();
    return SessionStatusDto.fromJson(json).toEntity();
  });

  /// 取当前账号与规则契约，组成会话。契约不兼容时抛 [Failure.contractMismatch]。
  Future<StaffSession> loadSession() => _guard(() async {
    final account = StaffAccountDto.fromJson(await _source.profile());
    final rules = BusinessRulesDto.fromJson(await _source.rules()).toEntity();
    if (!StaffSession.isCompatible(rules)) {
      throw const Failure.contractMismatch();
    }
    return StaffSession(account: account.toEntity(), rules: rules);
  });

  /// 登出：请求服务端吊销当前会话。失败**不阻塞**本地登出（由 controller 兜底）。
  Future<void> logout() => _guard(_source.logout);

  /// 本人的统计口径与管理模式（决定删除种类）。
  Future<OperatorMode> operatorMode() => _guard(
    () async =>
        OperatorModeDto.fromJson(await _source.statisticsMode()).toEntity(),
  );

  /// 员工头像。服务端给的是带版本参数的相对地址；只接受员工资料目录，
  /// 防止把业务令牌带去任意路径。
  Future<Uint8List> avatar(String url) => _guard(() async {
    final uri = Uri.parse(url);
    final path = uri.path.replaceFirst(RegExp("^/+"), "");
    if (!_avatarPrefixes.any(path.startsWith)) throw const Failure.unknown();
    return Uint8List.fromList(await _source.avatar(path, uri.queryParameters));
  });

  static const List<String> _avatarPrefixes = <String>[
    "management/staff-profiles/",
    "staff-profiles/",
  ];

  /// 本人改密。
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required int revision,
  }) => _guard(
    () => _source.changePassword(
      PasswordChangeRequestDto(
        currentPassword: currentPassword,
        newPassword: newPassword,
        revision: revision,
      ),
    ),
  );

  /// 统一异常收敛：[AppException] 转 [Failure]；JSON 结构不符（类型转换失败）
  /// 视为未知失败，而不是让一个 `TypeError` 冒到界面上。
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
