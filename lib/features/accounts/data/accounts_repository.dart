import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/accounts/domain/index.dart";
import "package:sky_dive/features/auth/data/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 账号管理接口（BB `management/accounts`）。响应从不包含密码或散列；
/// 只有新建账号时返回一次临时密码。
class AccountsRepository {
  const AccountsRepository(this._client);

  final DioClient _client;

  static const String _accounts = "management/accounts";

  Future<List<ManagedAccount>> accounts() => _guard(
    () => readAllPages<ManagedAccount>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_accounts/page",
        query: <String, dynamic>{"page": page, "size": defaultPageSize},
      ),
      _account,
    ),
  );

  /// 新建与修改同一个 PUT。无官网公开权时不提交官网资料，也不删除既有头像。
  Future<AccountSaveResult> save(
    ManagedAccount a, {
    required bool isNew,
    String password = "",
    String? avatarBase64,
    bool removeAvatar = false,
  }) => _guard(() async {
    final s = a.account;
    final public = a.canPublishWebsiteProfile;
    final j = await _client.put<Map<String, dynamic>>(
      "$_accounts/${a.id}",
      data: <String, dynamic>{
        "issueInitialPassword": isNew,
        "profileFieldsPresent": true,
        "loginName": s.loginName.trim(),
        "displayName": s.displayName.trim(),
        "password": isNew || password.isEmpty ? null : password,
        "nickname": s.nickname.trim(),
        "phone": s.phone.trim(),
        "allowsScreenshots": s.allowsScreenshots,
        "enabled": s.enabled,
        "validFrom": BusinessTime.toIso(a.validFrom),
        "validUntil": a.validUntil == null
            ? null
            : BusinessTime.toIso(a.validUntil!),
        "revision": s.revision,
        "identities": s.identities.toList(),
        "modulePermissions": <String, List<String>>{
          for (final e in s.modulePermissions.entries) e.key: e.value.toList(),
        },
        "height": s.height,
        "weight": s.weight,
        "gender": s.gender,
        "publicFieldsPresent": public,
        "jumpCount": public ? (s.jumpCount ?? 0) : null,
        "biography": public ? (s.biography ?? "") : null,
        "avatarBase64": public ? avatarBase64 : null,
        "removeAvatar": public && removeAvatar,
      },
    );
    return (
      account: _account(j),
      temporaryPassword: j["temporaryPassword"] as String?,
    );
  });

  Future<void> delete(ManagedAccount a, DeletionMode mode) => _guard(() {
    final query = Uri(
      queryParameters: <String, String>{
        "revision": "${a.account.revision}",
        "physical": "${mode.isPhysical}",
        if (mode.flag != null) "deletionFlag": "${mode.flag}",
      },
    ).query;
    return _client.delete<dynamic>("$_accounts/${a.id}?$query");
  });

  /// 取消全部身份赋权（独立于删除，版本冲突不覆盖他人的赋权）。
  Future<void> revoke(ManagedAccount a) => _guard(
    () => _client.put<dynamic>(
      "$_accounts/${a.id}/authorization/revoke",
      data: <String, dynamic>{"revision": a.account.revision},
    ),
  );

  /// 员工头像。只接受员工资料目录下的地址，防止把令牌带去任意路径。
  Future<Uint8List> avatar(String url) => _guard(() async {
    final uri = Uri.parse(url);
    final path = uri.path.replaceFirst(RegExp("^/+"), "");
    if (!_avatarPrefixes.any(path.startsWith)) throw const Failure.unknown();
    return Uint8List.fromList(
      await _client.getBytes(path, query: uri.queryParameters),
    );
  });

  static const List<String> _avatarPrefixes = <String>[
    "management/staff-profiles/",
    "staff-profiles/",
  ];

  ManagedAccount _account(Map<String, dynamic> j) => ManagedAccount(
    account: StaffAccountDto.fromJson(j).toEntity(),
    validFrom: BusinessTime.parse(j["validFrom"] as String?) ?? DateTime.now(),
    validUntil: BusinessTime.parse(j["validUntil"] as String?),
  );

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
