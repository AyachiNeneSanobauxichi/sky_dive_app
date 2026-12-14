import "dart:typed_data";

import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/accounts/data/index.dart";
import "package:sky_dive/features/accounts/domain/index.dart";
import "package:sky_dive/features/auth/controllers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";

part "accounts_controller.g.dart";

@riverpod
AccountsRepository accountsRepository(Ref ref) =>
    AccountsRepository(ref.watch(dioClientProvider));

@riverpod
class ManagedAccounts extends _$ManagedAccounts {
  @override
  Future<List<ManagedAccount>> build() =>
      ref.read(accountsRepositoryProvider).accounts();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// 保存后：改的是本人账号时，改了密码或停用 → 本地登出；否则刷新会话（权限立即生效）。
  Future<AccountSaveResult> save(
    ManagedAccount a, {
    required bool isNew,
    String password = "",
    String? avatarBase64,
    bool removeAvatar = false,
  }) async {
    final result = await ref
        .read(accountsRepositoryProvider)
        .save(
          a,
          isNew: isNew,
          password: password,
          avatarBase64: avatarBase64,
          removeAvatar: removeAvatar,
        );
    if (_isSelf(a)) {
      final auth = ref.read(authControllerProvider.notifier);
      if (password.isNotEmpty || !a.account.enabled) {
        await auth.logout();
        return result;
      }
      await auth.refreshSession();
    }
    ref.invalidateSelf();
    return result;
  }

  Future<void> remove(ManagedAccount a, DeletionMode mode) async {
    await ref.read(accountsRepositoryProvider).delete(a, mode);
    await refresh();
  }

  /// 取消赋权；取消的是本人则直接登出。
  Future<void> revoke(ManagedAccount a) async {
    await ref.read(accountsRepositoryProvider).revoke(a);
    if (_isSelf(a)) {
      await ref.read(authControllerProvider.notifier).logout();
      return;
    }
    await refresh();
  }

  bool _isSelf(ManagedAccount a) =>
      ref
          .read(authControllerProvider)
          .value
          ?.sessionOrNull
          ?.account
          .accountId ==
      a.id;
}

/// 员工头像（地址带版本参数，换头像即换地址）。
@riverpod
Future<Uint8List> staffAvatar(Ref ref, String url) =>
    ref.watch(accountsRepositoryProvider).avatar(url);
