import "dart:convert";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/equipment/domain/index.dart";

part "equipment_dto.freezed.dart";
part "equipment_dto.g.dart";

@freezed
abstract class GearDocumentDto with _$GearDocumentDto {
  const GearDocumentDto._();

  const factory GearDocumentDto({
    required String id,
    required String name,
    required String type,
    int? byteSize,
    String? sha256,
  }) = _GearDocumentDto;

  factory GearDocumentDto.fromJson(Map<String, dynamic> json) =>
      _$GearDocumentDtoFromJson(json);

  GearDocument toEntity() => GearDocument(
    id: id,
    name: name,
    type: type,
    byteSize: byteSize,
    sha256: sha256,
  );
}

@freezed
abstract class MainPoolItemDto with _$MainPoolItemDto {
  const MainPoolItemDto._();

  const factory MainPoolItemDto({
    required String id,
    @Default("") String brand,
    @Default(0) num size,
    String? remarks,
    required bool available,
    required bool included,
    required String status,
    required int revision,
    @Default(0) int packingToday,
    String? lastPackedAt,
    String? lastPackedBy,
    String? rigName,
    GearDocumentDto? containerPhoto,
  }) = _MainPoolItemDto;

  factory MainPoolItemDto.fromJson(Map<String, dynamic> json) =>
      _$MainPoolItemDtoFromJson(json);

  MainPoolItem toEntity() => MainPoolItem(
    id: id,
    brand: brand,
    size: size.toDouble(),
    remarks: remarks,
    available: available,
    included: included,
    status: status,
    revision: revision,
    packingToday: packingToday,
    lastPackedAt: DateTime.tryParse(lastPackedAt ?? ""),
    lastPackedBy: lastPackedBy,
    rigName: rigName,
    containerPhoto: containerPhoto?.toEntity(),
  );
}

@freezed
abstract class PackingCountDto with _$PackingCountDto {
  const PackingCountDto._();

  const factory PackingCountDto({
    required String accountId,
    required String name,
    required int count,
  }) = _PackingCountDto;

  factory PackingCountDto.fromJson(Map<String, dynamic> json) =>
      _$PackingCountDtoFromJson(json);

  PackingCount toEntity() =>
      PackingCount(accountId: accountId, name: name, count: count);
}

/// BB `submitted` 是会员申报原样（snake_case），历史记录可能缺字段。
@freezed
abstract class GearSubmissionDto with _$GearSubmissionDto {
  const GearSubmissionDto._();

  const factory GearSubmissionDto({
    @JsonKey(name: "rig_name") String? rigName,
    @JsonKey(name: "main_canopy_brand") @Default("") String mainCanopyBrand,
    @JsonKey(name: "main_canopy_size") @Default(0) num mainCanopySize,
    @JsonKey(name: "main_canopy_dom") String? mainCanopyDom,
    @JsonKey(name: "reserve_parachute_brand") String? reserveParachuteBrand,
    @JsonKey(name: "reserve_parachute_size") num? reserveParachuteSize,
    @JsonKey(name: "reserve_parachute_dom") String? reserveParachuteDom,
    @JsonKey(name: "aad_brand") String? aadBrand,
    @JsonKey(name: "aad_dom") String? aadDom,
    @JsonKey(name: "last_repack_date") String? lastRepackDate,
    @JsonKey(name: "main_canopy_use_count") int? mainCanopyUseCount,
    @JsonKey(name: "reserve_use_count") int? reserveUseCount,
    @JsonKey(name: "reserve_repack_count") int? reserveRepackCount,
    @JsonKey(name: "aad_use_count") int? aadUseCount,
    @JsonKey(name: "aad_maintenance_date") String? aadMaintenanceDate,
    @JsonKey(name: "owner_name") String? ownerName,
    Map<String, GearDocumentDto>? documents,
  }) = _GearSubmissionDto;

  factory GearSubmissionDto.fromJson(Map<String, dynamic> json) =>
      _$GearSubmissionDtoFromJson(json);

  GearSubmission toEntity() => GearSubmission(
    rigName: rigName,
    mainCanopyBrand: mainCanopyBrand,
    mainCanopySize: mainCanopySize.toDouble(),
    mainCanopyDom: mainCanopyDom,
    reserveParachuteBrand: reserveParachuteBrand,
    reserveParachuteSize: reserveParachuteSize?.toDouble(),
    reserveParachuteDom: reserveParachuteDom,
    aadBrand: aadBrand,
    aadDom: aadDom,
    lastRepackDate: lastRepackDate,
    mainCanopyUseCount: mainCanopyUseCount,
    reserveUseCount: reserveUseCount,
    reserveRepackCount: reserveRepackCount,
    aadUseCount: aadUseCount,
    aadMaintenanceDate: aadMaintenanceDate,
    ownerName: ownerName,
    documents: <GearDocumentSlot, GearDocument>{
      for (final MapEntry(:key, :value) in (documents ?? const {}).entries)
        ?GearDocumentSlot.values.asNameMap()[key]: value.toEntity(),
    },
  );
}

@freezed
abstract class GearAuthorityDto with _$GearAuthorityDto {
  const GearAuthorityDto._();

  const factory GearAuthorityDto({
    required String eventId,
    required String action,
    required bool approved,
    String? confirmedRepackDate,
    @Default(0) int repackDurationDays,
    String? repackValidUntil,
    @Default("") String note,
    required int revision,
    @Default("") String engineerName,
    required String confirmedAt,
  }) = _GearAuthorityDto;

  factory GearAuthorityDto.fromJson(Map<String, dynamic> json) =>
      _$GearAuthorityDtoFromJson(json);

  GearAuthority toEntity() => GearAuthority(
    eventId: eventId,
    action: action,
    approved: approved,
    confirmedRepackDate: confirmedRepackDate,
    repackDurationDays: repackDurationDays,
    repackValidUntil: repackValidUntil,
    note: note,
    revision: revision,
    engineerName: engineerName,
    confirmedAt: DateTime.parse(confirmedAt),
  );
}

@freezed
abstract class GearDto with _$GearDto {
  const GearDto._();

  const factory GearDto({
    required String equipmentId,
    String? memberId,
    @Default("") String memberName,
    String? loginNo,
    required String sourceHash,
    required GearSubmissionDto submitted,
    GearAuthorityDto? authority,
    @Default(false) bool pendingReview,
    String? category,
    @Default(false) bool expiryBlocksFlight,
  }) = _GearDto;

  factory GearDto.fromJson(Map<String, dynamic> json) =>
      _$GearDtoFromJson(json);

  Gear toEntity() => Gear(
    equipmentId: equipmentId,
    memberId: memberId,
    memberName: memberName,
    loginNo: loginNo,
    sourceHash: sourceHash,
    submitted: submitted.toEntity(),
    authority: authority?.toEntity(),
    pendingReview: pendingReview,
    category: category,
    expiryBlocksFlight: expiryBlocksFlight,
  );
}

@freezed
abstract class GearHistoryDto with _$GearHistoryDto {
  const GearHistoryDto._();

  const factory GearHistoryDto({
    required GearAuthorityDto authority,
    required String sourceHash,
    required GearSubmissionDto submitted,
  }) = _GearHistoryDto;

  factory GearHistoryDto.fromJson(Map<String, dynamic> json) =>
      _$GearHistoryDtoFromJson(json);

  GearHistory toEntity() => GearHistory(
    authority: authority.toEntity(),
    sourceHash: sourceHash,
    submitted: submitted.toEntity(),
  );
}

/// 伞具保存表单（BB `GearManagementService.Form`，camelCase）。
/// 新选的文件以 data URL 内联；`removedDocumentSlots` 标记要删的槽。
Map<String, dynamic> gearFormJson(GearDraft d, String requestId) =>
    <String, dynamic>{
      "rigName": d.rigName.trim(),
      "category": d.category.code,
      "mainCanopyBrand": d.mainCanopyBrand.trim(),
      "mainCanopySize": d.mainCanopySize,
      "mainCanopyDom": d.mainCanopyDom,
      "mainCanopyUseCount": d.mainCanopyUseCount,
      "reserveParachuteBrand": d.reserveParachuteBrand.trim(),
      "reserveParachuteSize": d.reserveParachuteSize,
      "reserveParachuteDom": d.reserveParachuteDom,
      "reserveUseCount": d.reserveUseCount,
      "reserveRepackCount": d.reserveRepackCount,
      "aadBrand": d.aadBrand.trim(),
      "aadDom": d.aadDom,
      "aadUseCount": d.aadUseCount,
      "aadMaintenanceDate": d.aadMaintenanceDate,
      "lastRepackDate": d.lastRepackDate,
      "ownerName": d.ownerName.trim(),
      "approved": d.approved,
      "note": d.note,
      "documents": <String, dynamic>{
        for (final MapEntry(:key, :value) in d.documents.entries)
          key.name: <String, dynamic>{
            "id": value.id,
            "name": value.name,
            "type": value.type,
            "dataUrl": "data:${value.type};base64,${base64Encode(value.bytes)}",
          },
      },
      "removedDocumentSlots": <String>[for (final s in d.removedSlots) s.name],
      "sourceHash": d.sourceHash,
      "revision": d.revision,
      "requestId": requestId,
    };
