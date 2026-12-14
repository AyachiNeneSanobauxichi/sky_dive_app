// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_media_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaAssetDto _$MediaAssetDtoFromJson(Map<String, dynamic> json) =>
    _MediaAssetDto(
      assetId: json['assetId'] as String,
      fileName: json['fileName'] as String? ?? "",
      contentType: json['contentType'] as String? ?? "",
      byteSize: (json['byteSize'] as num?)?.toInt() ?? 0,
      sha256: json['sha256'] as String? ?? "",
      receivedBytes: (json['receivedBytes'] as num?)?.toInt() ?? 0,
      state: json['state'] as String,
    );

Map<String, dynamic> _$MediaAssetDtoToJson(_MediaAssetDto instance) =>
    <String, dynamic>{
      'assetId': instance.assetId,
      'fileName': instance.fileName,
      'contentType': instance.contentType,
      'byteSize': instance.byteSize,
      'sha256': instance.sha256,
      'receivedBytes': instance.receivedBytes,
      'state': instance.state,
    };

_MediaDeliveryDto _$MediaDeliveryDtoFromJson(Map<String, dynamic> json) =>
    _MediaDeliveryDto(
      deliveryId: json['deliveryId'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$MediaDeliveryDtoToJson(_MediaDeliveryDto instance) =>
    <String, dynamic>{
      'deliveryId': instance.deliveryId,
      'status': instance.status,
      'createdAt': instance.createdAt,
    };

_MediaOverviewDto _$MediaOverviewDtoFromJson(Map<String, dynamic> json) =>
    _MediaOverviewDto(
      customerName: json['customerName'] as String? ?? "",
      configured: json['configured'] as bool? ?? false,
      maximumFileBytes: (json['maximumFileBytes'] as num?)?.toInt() ?? 0,
      chunkBytes: (json['chunkBytes'] as num?)?.toInt() ?? 0,
      assets:
          (json['assets'] as List<dynamic>?)
              ?.map((e) => MediaAssetDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaAssetDto>[],
      deliveries:
          (json['deliveries'] as List<dynamic>?)
              ?.map((e) => MediaDeliveryDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaDeliveryDto>[],
    );

Map<String, dynamic> _$MediaOverviewDtoToJson(_MediaOverviewDto instance) =>
    <String, dynamic>{
      'customerName': instance.customerName,
      'configured': instance.configured,
      'maximumFileBytes': instance.maximumFileBytes,
      'chunkBytes': instance.chunkBytes,
      'assets': instance.assets,
      'deliveries': instance.deliveries,
    };
