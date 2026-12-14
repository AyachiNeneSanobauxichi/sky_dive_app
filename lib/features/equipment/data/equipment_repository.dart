import "dart:typed_data";

import "package:crypto/crypto.dart";
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/equipment/data/dto/index.dart";
import "package:sky_dive/features/equipment/data/equipment_remote_data_source.dart";
import "package:sky_dive/features/equipment/domain/index.dart";

/// 装备仓库：DTO → 实体，网络异常 → [Failure]。
class EquipmentRepository {
  const EquipmentRepository(this._source);

  final EquipmentRemoteDataSource _source;

  // —— 主伞池 ——

  Future<List<MainPoolItem>> pool() => _guard(() async {
    final list = await _source.pool();
    return <MainPoolItem>[
      for (final e in list)
        MainPoolItemDto.fromJson(e as Map<String, dynamic>).toEntity(),
    ];
  });

  Future<List<PackingCount>> todayCounts() => _guard(() async {
    final list = await _source.todayCounts();
    return <PackingCount>[
      for (final e in list)
        PackingCountDto.fromJson(e as Map<String, dynamic>).toEntity(),
    ];
  });

  /// 加入（[mode] 为 null）或按删除策略移出主伞池。
  Future<void> setIncluded(
    MainPoolItem item, {
    required bool included,
    DeletionMode? mode,
  }) => _guard(
    () => _source.membership(
      item.id,
      included: included,
      revision: item.revision,
      physical: mode?.isPhysical ?? false,
      deletionFlag: mode?.flag,
    ),
  );

  /// 叠伞完成：先传照片（[uploadId] 重试复用），再登记。
  Future<void> pack(
    MainPoolItem item, {
    required Uint8List jpeg,
    required String uploadId,
    required String requestId,
  }) => _guard(() async {
    final file = await _source.uploadWorkspaceFile(
      uploadId,
      jpeg,
      module: _packingModule,
      name: _packingFileName,
      type: _jpeg,
    );
    await _source.pack(
      item.id,
      requestId: requestId,
      photoId: file["id"] as String,
      revision: item.revision,
    );
  });

  // —— 伞具工程 ——

  Future<List<Gear>> gears({required String query, required String category}) =>
      _guard(
        () => readAllPages<Gear>(
          (page) => _source.gears(
            query: query,
            category: category,
            page: page,
            size: defaultPageSize,
          ),
          (json) => GearDto.fromJson(json).toEntity(),
        ),
      );

  Future<Gear> gear(String id) =>
      _guard(() async => GearDto.fromJson(await _source.gear(id)).toEntity());

  Future<List<GearHistory>> history(String id) => _guard(
    () => readAllPages<GearHistory>(
      (page) => _source.history(id, page: page, size: defaultPageSize),
      (json) => GearHistoryDto.fromJson(json).toEntity(),
    ),
  );

  /// 新增或保存伞具（同一个 [id] 即新增后的伞具 id）。
  Future<void> saveGear(String id, GearDraft draft, String requestId) =>
      _guard(() => _source.saveGear(id, gearFormJson(draft, requestId)));

  /// 登记本次备伞 Repack（以当前表单的日期与备注为准）。
  Future<void> recordRepack(
    Gear gear, {
    required String requestId,
    required String repackDate,
    required String note,
  }) => _guard(
    () => _source.repack(gear.equipmentId, <String, dynamic>{
      "requestId": requestId,
      "sourceHash": gear.sourceHash,
      "revision": gear.authority?.revision ?? 0,
      "approved": true,
      "confirmedRepackDate": repackDate,
      "note": note,
    }),
  );

  /// 物理删除（仅超级管理员）。
  Future<void> deleteGear(Gear gear) => _guard(
    () => _source.deleteGear(gear.equipmentId, sourceHash: gear.sourceHash),
  );

  /// 下载槽位文件，并按元数据核对大小与摘要（防止拿到旧文件或被截断）。
  Future<Uint8List> document(
    String equipmentId,
    GearDocumentSlot slot,
    GearDocument meta,
  ) => _guard(() async {
    final bytes = Uint8List.fromList(
      await _source.document(equipmentId, slot.name),
    );
    final size = meta.byteSize;
    final digest = meta.sha256;
    if ((size != null && bytes.length != size) ||
        (digest != null && sha256.convert(bytes).toString() != digest)) {
      throw const Failure.unknown();
    }
    return bytes;
  });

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

const String _packingModule = "mainParachutes";
const String _packingFileName = "packing.jpg";
const String _jpeg = "image/jpeg";
