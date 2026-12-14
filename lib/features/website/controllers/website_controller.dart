import "dart:typed_data";

import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/website/data/index.dart";
import "package:sky_dive/features/website/domain/index.dart";

part "website_controller.g.dart";

@riverpod
WebsiteRepository websiteRepository(Ref ref) =>
    WebsiteRepository(ref.watch(dioClientProvider));

@riverpod
class HomeNotices extends _$HomeNotices {
  @override
  Future<List<HomeNotice>> build() =>
      ref.read(websiteRepositoryProvider).notices();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(HomeNotice n) async {
    await ref.read(websiteRepositoryProvider).saveNotice(n);
    await refresh();
  }

  Future<void> remove(HomeNotice n, DeletionMode mode) async {
    await ref.read(websiteRepositoryProvider).deleteNotice(n, mode);
    await refresh();
  }
}

@riverpod
class WebsiteEvents extends _$WebsiteEvents {
  @override
  Future<List<WebsiteEvent>> build() =>
      ref.read(websiteRepositoryProvider).events();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(WebsiteEvent e) async {
    await ref.read(websiteRepositoryProvider).saveEvent(e);
    await refresh();
  }
}

/// 海报图片（按 id 缓存，换海报即换 id）。
@riverpod
Future<Uint8List> eventPoster(Ref ref, String id) =>
    ref.watch(websiteRepositoryProvider).poster(id);

@riverpod
class PageMaintenances extends _$PageMaintenances {
  @override
  Future<List<PageMaintenance>> build() =>
      ref.read(websiteRepositoryProvider).maintenance();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(PageMaintenance m) async {
    await ref.read(websiteRepositoryProvider).saveMaintenance(m);
    await refresh();
  }

  Future<void> remove(PageMaintenance m, DeletionMode mode) async {
    await ref.read(websiteRepositoryProvider).deleteMaintenance(m, mode);
    await refresh();
  }
}
