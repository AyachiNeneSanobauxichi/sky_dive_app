import "dart:typed_data";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/equipment/data/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";

part "equipment_controller.freezed.dart";
part "equipment_controller.g.dart";

@riverpod
EquipmentRepository equipmentRepository(Ref ref) => EquipmentRepository(
  EquipmentRemoteDataSource(ref.watch(dioClientProvider)),
);

/// 主伞池 + 今日叠伞数。
@freezed
abstract class MainPoolState with _$MainPoolState {
  const factory MainPoolState({
    required List<MainPoolItem> items,
    required List<PackingCount> counts,
  }) = _MainPoolState;
}

/// 主伞池（对齐 CC `ServiceMainParachutes`）。统计口径（修正模式）变化时自动重取。
@riverpod
class MainPoolController extends _$MainPoolController {
  @override
  Future<MainPoolState> build() async {
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    final repo = ref.read(equipmentRepositoryProvider);
    final (items, counts) = await (repo.pool(), repo.todayCounts()).wait;
    return MainPoolState(items: items, counts: counts);
  }

  /// 下拉刷新：先刷新本人管理模式（口径），再重取。
  Future<void> refresh() async {
    await ref.read(operatorModeControllerProvider.notifier).refresh();
    ref.invalidateSelf();
    await future;
  }

  Future<void> setIncluded(
    MainPoolItem item, {
    required bool included,
    DeletionMode? mode,
  }) async {
    await ref
        .read(equipmentRepositoryProvider)
        .setIncluded(item, included: included, mode: mode);
    ref.invalidateSelf();
    await future;
  }

  Future<void> pack(
    MainPoolItem item, {
    required Uint8List jpeg,
    required String uploadId,
    required String requestId,
  }) async {
    await ref
        .read(equipmentRepositoryProvider)
        .pack(item, jpeg: jpeg, uploadId: uploadId, requestId: requestId);
    ref.invalidateSelf();
  }
}

/// 伞具列表筛选：搜索词（提交后生效）+ 属性。
@freezed
abstract class GearFilter with _$GearFilter {
  const factory GearFilter({
    @Default("") String query,

    /// null = 全部。
    GearCategory? category,
  }) = _GearFilter;
}

@riverpod
class GearFilterController extends _$GearFilterController {
  @override
  GearFilter build() => const GearFilter();

  void setQuery(String query) => state = state.copyWith(query: query.trim());
  void setCategory(GearCategory? category) =>
      state = state.copyWith(category: category);
}

/// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）。
@riverpod
class GearListController extends _$GearListController {
  @override
  Future<List<Gear>> build() {
    final filter = ref.watch(gearFilterControllerProvider);
    return ref
        .read(equipmentRepositoryProvider)
        .gears(query: filter.query, category: filter.category?.code ?? _all);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> add(String id, GearDraft draft, String requestId) async {
    await ref.read(equipmentRepositoryProvider).saveGear(id, draft, requestId);
    ref.invalidateSelf();
  }

  Future<void> delete(Gear gear) async {
    await ref.read(equipmentRepositoryProvider).deleteGear(gear);
    ref.invalidateSelf();
    await future;
  }
}

/// 伞具详情 + Repack 历史。
@freezed
abstract class GearDetail with _$GearDetail {
  const factory GearDetail({
    required Gear gear,
    required List<GearHistory> history,
  }) = _GearDetail;
}

@riverpod
class GearDetailController extends _$GearDetailController {
  @override
  Future<GearDetail> build(String equipmentId) async {
    final repo = ref.read(equipmentRepositoryProvider);
    final (gear, history) = await (
      repo.gear(equipmentId),
      repo.history(equipmentId),
    ).wait;
    return GearDetail(gear: gear, history: history);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> save(GearDraft draft, String requestId) async {
    await ref
        .read(equipmentRepositoryProvider)
        .saveGear(equipmentId, draft, requestId);
    ref.invalidate(gearListControllerProvider);
    await refresh();
  }

  Future<void> recordRepack({
    required String requestId,
    required String repackDate,
    required String note,
  }) async {
    await ref
        .read(equipmentRepositoryProvider)
        .recordRepack(
          state.requireValue.gear,
          requestId: requestId,
          repackDate: repackDate,
          note: note,
        );
    ref.invalidate(gearListControllerProvider);
    await refresh();
  }
}

/// 伞具槽位文件（已核对大小与摘要）。
@riverpod
Future<Uint8List> gearDocument(
  Ref ref,
  String equipmentId,
  GearDocumentSlot slot,
  GearDocument meta,
) => ref.watch(equipmentRepositoryProvider).document(equipmentId, slot, meta);

const String _all = "ALL";
