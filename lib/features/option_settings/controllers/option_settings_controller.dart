import "dart:typed_data";

import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/controllers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/option_settings/data/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";

part "option_settings_controller.g.dart";

@riverpod
OptionSettingsRepository optionSettingsRepository(Ref ref) =>
    OptionSettingsRepository(ref.watch(dioClientProvider));

/// 跳伞地点 / 机型列表。
@riverpod
class ManagedOptions extends _$ManagedOptions {
  @override
  Future<List<ManagedOption>> build(OptionKind kind) =>
      ref.read(optionSettingsRepositoryProvider).options(kind);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(OptionDraft d, {required String requestId}) async {
    await ref
        .read(optionSettingsRepositoryProvider)
        .saveOption(kind, d, requestId: requestId);
    await refresh();
  }

  Future<void> remove(ManagedOption o, DeletionMode mode) async {
    await ref
        .read(optionSettingsRepositoryProvider)
        .deleteOption(kind, o, mode);
    await refresh();
  }
}

/// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。
@riverpod
Future<Uint8List> optionPhoto(Ref ref, String url) =>
    ref.watch(optionSettingsRepositoryProvider).photo(url);

@riverpod
class ManagedProducts extends _$ManagedProducts {
  @override
  Future<List<ManagedProduct>> build() =>
      ref.read(optionSettingsRepositoryProvider).products();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(ManagedProduct p) async {
    await ref.read(optionSettingsRepositoryProvider).saveProduct(p);
    await refresh();
  }

  Future<void> remove(ManagedProduct p, DeletionMode mode) async {
    await ref.read(optionSettingsRepositoryProvider).deleteProduct(p, mode);
    await refresh();
  }
}

/// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。
@riverpod
class DocumentPublications extends _$DocumentPublications {
  @override
  Future<DocumentPublication> build(DocumentLocale locale) =>
      ref.read(optionSettingsRepositoryProvider).document(locale);

  Future<void> publish(
    DocumentPublication d, {
    required String requestId,
  }) async {
    final saved = await ref
        .read(optionSettingsRepositoryProvider)
        .publish(locale, d, requestId: requestId);
    state = AsyncData(saved);
  }
}

/// 身份设置：身份列表就是会话规则里的 `staffIdentities`，改完刷新会话即可。
@riverpod
class IdentitySettings extends _$IdentitySettings {
  @override
  void build() {}

  Future<void> save(IdentityDraft d) async {
    await ref.read(optionSettingsRepositoryProvider).saveIdentity(d);
    await reload();
  }

  Future<void> remove(StaffIdentityRule i, DeletionMode mode) async {
    await ref.read(optionSettingsRepositoryProvider).deleteIdentity(i, mode);
    await reload();
  }

  Future<void> reload() =>
      ref.read(authControllerProvider.notifier).refreshSession();
}
