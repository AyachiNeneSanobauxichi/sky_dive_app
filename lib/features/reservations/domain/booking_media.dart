import "package:freezed_annotation/freezed_annotation.dart";

part "booking_media.freezed.dart";

/// 素材状态（BB `state`）。
enum MediaAssetState {
  receiving("RECEIVING"),
  queued("QUEUED"),
  uploading("UPLOADING"),
  ready("READY"),
  cancelled("CANCELLED"),
  failed("FAILED");

  const MediaAssetState(this.code);

  final String code;

  static MediaAssetState fromCode(String code) =>
      values.firstWhere((s) => s.code == code, orElse: () => failed);
}

/// 服务器上的一份顾客素材（照片 / 视频）。
@freezed
abstract class MediaAsset with _$MediaAsset {
  const factory MediaAsset({
    required String assetId,
    required String fileName,
    required String contentType,
    required int byteSize,
    required String sha256,
    required int receivedBytes,
    required MediaAssetState state,
  }) = _MediaAsset;
}

/// 交付邮件任务的状态分组。
enum MediaDeliveryState {
  sent,
  queued,
  cancelled,
  review;

  static MediaDeliveryState fromCode(String code) => switch (code) {
    "SENT" || "SENT_WITH_WARNING" => sent,
    "PENDING" || "RUNNING" || "RETRY" => queued,
    "CANCELLED" => cancelled,
    _ => review,
  };
}

@freezed
abstract class MediaDelivery with _$MediaDelivery {
  const factory MediaDelivery({
    required String deliveryId,
    required MediaDeliveryState state,
    DateTime? createdAt,
  }) = _MediaDelivery;
}

/// 一位顾客的素材交付概况（BB `management/bookings/{id}/media`）。
@freezed
abstract class MediaOverview with _$MediaOverview {
  const MediaOverview._();

  const factory MediaOverview({
    required String customerName,

    /// 服务端是否配置了素材暂存目录；没配置时不能上传。
    required bool configured,
    required int maximumFileBytes,
    required int chunkBytes,
    required List<MediaAsset> assets,
    required List<MediaDelivery> deliveries,
  }) = _MediaOverview;

  List<MediaAsset> get activeAssets =>
      assets.where((a) => a.state != MediaAssetState.cancelled).toList();

  /// 还有素材在服务端处理（转存云盘）或邮件在排队：页面需要定时刷新。
  bool get hasPendingWork =>
      assets.any(
        (a) =>
            a.state == MediaAssetState.queued ||
            a.state == MediaAssetState.uploading,
      ) ||
      deliveries.any((d) => d.state == MediaDeliveryState.queued);
}

/// 本机待上传的草稿：文件已复制进 App 私有目录并算好摘要，id 即服务端素材 id。
@freezed
abstract class MediaDraft with _$MediaDraft {
  const factory MediaDraft({
    required String id,
    required String name,
    required String contentType,
    required int byteSize,
    required String sha256,
  }) = _MediaDraft;
}

/// 素材规则。
abstract final class MediaRules {
  /// 每位顾客本机最多暂存的草稿数。
  static const int maxDrafts = 100;

  /// 有处理中的素材 / 邮件时的轮询间隔。
  static const Duration pollInterval = Duration(seconds: 4);
}

/// 选文件生成草稿失败的原因（界面按原因给出可操作的提示）。
enum MediaDraftError { tooLarge, unsupported, tooMany }

class MediaDraftException implements Exception {
  const MediaDraftException(this.error);

  final MediaDraftError error;
}
