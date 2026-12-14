// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GearDocumentDto _$GearDocumentDtoFromJson(Map<String, dynamic> json) =>
    _GearDocumentDto(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      byteSize: (json['byteSize'] as num?)?.toInt(),
      sha256: json['sha256'] as String?,
    );

Map<String, dynamic> _$GearDocumentDtoToJson(_GearDocumentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'byteSize': instance.byteSize,
      'sha256': instance.sha256,
    };

_MainPoolItemDto _$MainPoolItemDtoFromJson(Map<String, dynamic> json) =>
    _MainPoolItemDto(
      id: json['id'] as String,
      brand: json['brand'] as String? ?? "",
      size: json['size'] as num? ?? 0,
      remarks: json['remarks'] as String?,
      available: json['available'] as bool,
      included: json['included'] as bool,
      status: json['status'] as String,
      revision: (json['revision'] as num).toInt(),
      packingToday: (json['packingToday'] as num?)?.toInt() ?? 0,
      lastPackedAt: json['lastPackedAt'] as String?,
      lastPackedBy: json['lastPackedBy'] as String?,
      rigName: json['rigName'] as String?,
      containerPhoto: json['containerPhoto'] == null
          ? null
          : GearDocumentDto.fromJson(
              json['containerPhoto'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$MainPoolItemDtoToJson(_MainPoolItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'size': instance.size,
      'remarks': instance.remarks,
      'available': instance.available,
      'included': instance.included,
      'status': instance.status,
      'revision': instance.revision,
      'packingToday': instance.packingToday,
      'lastPackedAt': instance.lastPackedAt,
      'lastPackedBy': instance.lastPackedBy,
      'rigName': instance.rigName,
      'containerPhoto': instance.containerPhoto,
    };

_PackingCountDto _$PackingCountDtoFromJson(Map<String, dynamic> json) =>
    _PackingCountDto(
      accountId: json['accountId'] as String,
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PackingCountDtoToJson(_PackingCountDto instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'name': instance.name,
      'count': instance.count,
    };

_GearSubmissionDto _$GearSubmissionDtoFromJson(Map<String, dynamic> json) =>
    _GearSubmissionDto(
      rigName: json['rig_name'] as String?,
      mainCanopyBrand: json['main_canopy_brand'] as String? ?? "",
      mainCanopySize: json['main_canopy_size'] as num? ?? 0,
      mainCanopyDom: json['main_canopy_dom'] as String?,
      reserveParachuteBrand: json['reserve_parachute_brand'] as String?,
      reserveParachuteSize: json['reserve_parachute_size'] as num?,
      reserveParachuteDom: json['reserve_parachute_dom'] as String?,
      aadBrand: json['aad_brand'] as String?,
      aadDom: json['aad_dom'] as String?,
      lastRepackDate: json['last_repack_date'] as String?,
      mainCanopyUseCount: (json['main_canopy_use_count'] as num?)?.toInt(),
      reserveUseCount: (json['reserve_use_count'] as num?)?.toInt(),
      reserveRepackCount: (json['reserve_repack_count'] as num?)?.toInt(),
      aadUseCount: (json['aad_use_count'] as num?)?.toInt(),
      aadMaintenanceDate: json['aad_maintenance_date'] as String?,
      ownerName: json['owner_name'] as String?,
      documents: (json['documents'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, GearDocumentDto.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$GearSubmissionDtoToJson(_GearSubmissionDto instance) =>
    <String, dynamic>{
      'rig_name': instance.rigName,
      'main_canopy_brand': instance.mainCanopyBrand,
      'main_canopy_size': instance.mainCanopySize,
      'main_canopy_dom': instance.mainCanopyDom,
      'reserve_parachute_brand': instance.reserveParachuteBrand,
      'reserve_parachute_size': instance.reserveParachuteSize,
      'reserve_parachute_dom': instance.reserveParachuteDom,
      'aad_brand': instance.aadBrand,
      'aad_dom': instance.aadDom,
      'last_repack_date': instance.lastRepackDate,
      'main_canopy_use_count': instance.mainCanopyUseCount,
      'reserve_use_count': instance.reserveUseCount,
      'reserve_repack_count': instance.reserveRepackCount,
      'aad_use_count': instance.aadUseCount,
      'aad_maintenance_date': instance.aadMaintenanceDate,
      'owner_name': instance.ownerName,
      'documents': instance.documents,
    };

_GearAuthorityDto _$GearAuthorityDtoFromJson(Map<String, dynamic> json) =>
    _GearAuthorityDto(
      eventId: json['eventId'] as String,
      action: json['action'] as String,
      approved: json['approved'] as bool,
      confirmedRepackDate: json['confirmedRepackDate'] as String?,
      repackDurationDays: (json['repackDurationDays'] as num?)?.toInt() ?? 0,
      repackValidUntil: json['repackValidUntil'] as String?,
      note: json['note'] as String? ?? "",
      revision: (json['revision'] as num).toInt(),
      engineerName: json['engineerName'] as String? ?? "",
      confirmedAt: json['confirmedAt'] as String,
    );

Map<String, dynamic> _$GearAuthorityDtoToJson(_GearAuthorityDto instance) =>
    <String, dynamic>{
      'eventId': instance.eventId,
      'action': instance.action,
      'approved': instance.approved,
      'confirmedRepackDate': instance.confirmedRepackDate,
      'repackDurationDays': instance.repackDurationDays,
      'repackValidUntil': instance.repackValidUntil,
      'note': instance.note,
      'revision': instance.revision,
      'engineerName': instance.engineerName,
      'confirmedAt': instance.confirmedAt,
    };

_GearDto _$GearDtoFromJson(Map<String, dynamic> json) => _GearDto(
  equipmentId: json['equipmentId'] as String,
  memberId: json['memberId'] as String?,
  memberName: json['memberName'] as String? ?? "",
  loginNo: json['loginNo'] as String?,
  sourceHash: json['sourceHash'] as String,
  submitted: GearSubmissionDto.fromJson(
    json['submitted'] as Map<String, dynamic>,
  ),
  authority: json['authority'] == null
      ? null
      : GearAuthorityDto.fromJson(json['authority'] as Map<String, dynamic>),
  pendingReview: json['pendingReview'] as bool? ?? false,
  category: json['category'] as String?,
  expiryBlocksFlight: json['expiryBlocksFlight'] as bool? ?? false,
);

Map<String, dynamic> _$GearDtoToJson(_GearDto instance) => <String, dynamic>{
  'equipmentId': instance.equipmentId,
  'memberId': instance.memberId,
  'memberName': instance.memberName,
  'loginNo': instance.loginNo,
  'sourceHash': instance.sourceHash,
  'submitted': instance.submitted,
  'authority': instance.authority,
  'pendingReview': instance.pendingReview,
  'category': instance.category,
  'expiryBlocksFlight': instance.expiryBlocksFlight,
};

_GearHistoryDto _$GearHistoryDtoFromJson(Map<String, dynamic> json) =>
    _GearHistoryDto(
      authority: GearAuthorityDto.fromJson(
        json['authority'] as Map<String, dynamic>,
      ),
      sourceHash: json['sourceHash'] as String,
      submitted: GearSubmissionDto.fromJson(
        json['submitted'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$GearHistoryDtoToJson(_GearHistoryDto instance) =>
    <String, dynamic>{
      'authority': instance.authority,
      'sourceHash': instance.sourceHash,
      'submitted': instance.submitted,
    };
