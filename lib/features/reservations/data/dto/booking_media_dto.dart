import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "booking_media_dto.freezed.dart";
part "booking_media_dto.g.dart";

@freezed
abstract class MediaAssetDto with _$MediaAssetDto {
  const MediaAssetDto._();

  const factory MediaAssetDto({
    required String assetId,
    @Default("") String fileName,
    @Default("") String contentType,
    @Default(0) int byteSize,
    @Default("") String sha256,
    @Default(0) int receivedBytes,
    required String state,
  }) = _MediaAssetDto;

  factory MediaAssetDto.fromJson(Map<String, dynamic> json) =>
      _$MediaAssetDtoFromJson(json);

  MediaAsset toEntity() => MediaAsset(
    assetId: assetId,
    fileName: fileName,
    contentType: contentType,
    byteSize: byteSize,
    sha256: sha256,
    receivedBytes: receivedBytes,
    state: MediaAssetState.fromCode(state),
  );
}

@freezed
abstract class MediaDeliveryDto with _$MediaDeliveryDto {
  const MediaDeliveryDto._();

  const factory MediaDeliveryDto({
    required String deliveryId,
    required String status,
    String? createdAt,
  }) = _MediaDeliveryDto;

  factory MediaDeliveryDto.fromJson(Map<String, dynamic> json) =>
      _$MediaDeliveryDtoFromJson(json);

  MediaDelivery toEntity() => MediaDelivery(
    deliveryId: deliveryId,
    state: MediaDeliveryState.fromCode(status),
    createdAt: BusinessTime.parse(createdAt),
  );
}

@freezed
abstract class MediaOverviewDto with _$MediaOverviewDto {
  const MediaOverviewDto._();

  const factory MediaOverviewDto({
    @Default("") String customerName,
    @Default(false) bool configured,
    @Default(0) int maximumFileBytes,
    @Default(0) int chunkBytes,
    @Default(<MediaAssetDto>[]) List<MediaAssetDto> assets,
    @Default(<MediaDeliveryDto>[]) List<MediaDeliveryDto> deliveries,
  }) = _MediaOverviewDto;

  factory MediaOverviewDto.fromJson(Map<String, dynamic> json) =>
      _$MediaOverviewDtoFromJson(json);

  MediaOverview toEntity() => MediaOverview(
    customerName: customerName,
    configured: configured,
    maximumFileBytes: maximumFileBytes,
    chunkBytes: chunkBytes,
    assets: assets.map((a) => a.toEntity()).toList(),
    deliveries: deliveries.map((d) => d.toEntity()).toList(),
  );
}
