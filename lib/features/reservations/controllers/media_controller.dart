import "dart:async";
import "dart:io";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/reservations_controller.dart";
import "package:sky_dive/features/reservations/data/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "media_controller.freezed.dart";
part "media_controller.g.dart";

/// 当前账号的素材草稿存储；换账号即换目录。
@riverpod
MediaDraftStore mediaDraftStore(Ref ref) {
  final accountId = ref.watch(
    authControllerProvider.select(
      (s) => s.value?.sessionOrNull?.account.accountId ?? "",
    ),
  );
  return MediaDraftStore(accountId: accountId);
}

/// 素材页状态：服务器概况 + 本机草稿 + 是否有传输在进行。
@freezed
abstract class MediaState with _$MediaState {
  const factory MediaState({
    required MediaOverview overview,
    required List<MediaDraft> drafts,

    /// 正在导入 / 上传 / 操作：期间禁用其他传输按钮，也暂停轮询。
    @Default(false) bool busy,
  }) = _MediaState;
}

/// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
/// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。
@riverpod
class MediaController extends _$MediaController {
  Timer? _poll;
  String? _deliveryRequestId;

  @override
  Future<MediaState> build(String bookingId) async {
    ref.onDispose(() => _poll?.cancel());
    _poll = Timer.periodic(MediaRules.pollInterval, (_) => _pollTick());
    return _load();
  }

  ReservationsRepository get _repo => ref.read(reservationsRepositoryProvider);
  MediaDraftStore get _store => ref.read(mediaDraftStoreProvider);

  /// 读服务器概况与本机草稿；已被服务器收下（不再是接收中）的草稿顺手删掉。
  Future<MediaState> _load() async {
    final overview = await _repo.media(bookingId);
    var drafts = await _store.drafts(bookingId);
    final committed = overview.assets
        .where((a) => a.state != MediaAssetState.receiving)
        .map((a) => a.assetId)
        .toSet();
    for (final draft in drafts.where((d) => committed.contains(d.id))) {
      await _store.remove(bookingId, draft.id);
    }
    drafts = drafts.where((d) => !committed.contains(d.id)).toList();
    return MediaState(overview: overview, drafts: drafts);
  }

  Future<void> _pollTick() async {
    final current = state.value;
    if (current == null || current.busy || !current.overview.hasPendingWork) {
      return;
    }
    try {
      final next = await _load();
      if (ref.mounted && !(state.value?.busy ?? true)) state = AsyncData(next);
    } on Object {
      // 轮询失败静默：下一跳再试，不打断员工操作。
    }
  }

  Future<void> refresh() async {
    final next = await _load();
    if (ref.mounted) state = AsyncData(next);
  }

  void _setBusy(bool busy) {
    final current = state.value;
    if (current != null && ref.mounted) {
      state = AsyncData(current.copyWith(busy: busy));
    }
  }

  /// 在忙碌态下执行，结束后刷新（无论成败）。
  Future<T> _busy<T>(Future<T> Function() run) async {
    _setBusy(true);
    try {
      return await run();
    } finally {
      if (ref.mounted) {
        try {
          await refresh();
        } on Object {
          _setBusy(false);
        }
      }
    }
  }

  /// 导入选中的文件为草稿。返回失败原因（逐个文件），成功的照常加入。
  Future<List<MediaDraftError>> importFiles(
    List<({String path, String name})> files,
  ) => _busy(() async {
    final maximum = state.requireValue.overview.maximumFileBytes;
    final errors = <MediaDraftError>[];
    for (final file in files) {
      try {
        await _store.stage(
          bookingId,
          File(file.path),
          name: file.name,
          maximumBytes: maximum,
        );
      } on MediaDraftException catch (e) {
        errors.add(e.error);
      }
    }
    return errors;
  });

  /// 上传一份草稿：登记 → 从服务端已收字节处逐片续传 → 通知完成 → 删草稿。
  Future<void> upload(MediaDraft draft) => _busy(() async {
    final chunkBytes = state.requireValue.overview.chunkBytes;
    var asset = await _repo.startUpload(bookingId, draft);
    while (asset.state == MediaAssetState.receiving &&
        asset.receivedBytes < asset.byteSize) {
      // 页面已离开：停在这里，下次进来从 receivedBytes 续传。
      if (!ref.mounted) return;
      final bytes = await _store.chunk(
        bookingId,
        draft,
        offset: asset.receivedBytes,
        count: chunkBytes,
      );
      asset = await _repo.uploadChunk(
        bookingId,
        asset.assetId,
        asset.receivedBytes,
        bytes,
      );
      _replaceAsset(asset);
    }
    if (asset.state == MediaAssetState.receiving) {
      await _repo.assetAction(bookingId, asset.assetId, MediaAction.complete);
    }
    await _store.remove(bookingId, draft.id);
  });

  /// 进度条跟着每个分片走。
  void _replaceAsset(MediaAsset asset) {
    final current = state.value;
    if (current == null || !ref.mounted) return;
    final assets = <MediaAsset>[
      ...current.overview.assets.where((a) => a.assetId != asset.assetId),
      asset,
    ];
    state = AsyncData(
      current.copyWith(overview: current.overview.copyWith(assets: assets)),
    );
  }

  Future<void> removeDraft(MediaDraft draft) =>
      _busy(() => _store.remove(bookingId, draft.id));

  /// `retry`（云盘失败重试）或 `cancel`（取消本次上传）。
  Future<void> assetAction(MediaAsset asset, String action) =>
      _busy(() => _repo.assetAction(bookingId, asset.assetId, action));

  /// 发送交付邮件：素材全部就绪、没有待传草稿才可发。同一次发送重试复用请求号。
  Future<void> deliver() => _busy(() async {
    final current = state.requireValue;
    _deliveryRequestId ??= newRequestId();
    await _repo.deliver(
      bookingId,
      requestId: _deliveryRequestId!,
      assetIds: current.overview.activeAssets.map((a) => a.assetId).toList(),
    );
    _deliveryRequestId = null;
  });
}

/// 能否发交付邮件（对齐 CC `canDeliver`）。
bool canDeliverMedia(MediaState state) {
  final active = state.overview.activeAssets;
  return active.isNotEmpty &&
      active.every((a) => a.state == MediaAssetState.ready) &&
      state.drafts.isEmpty;
}

/// 航班名单批量发送素材邮件（对齐 CC 名单页「发送素材邮件」）。
///
/// 先读所有所选顾客的素材：只要有一位没有素材、有未就绪素材或本机还有草稿，
/// 整批都不发（返回 false）。都就绪后逐位提交；同一位顾客同一组素材的请求号
/// 在重试间保持不变，成功后才丢弃。名单页 watch 它以在页面存续期间保留请求号。
@riverpod
class MediaBatchDelivery extends _$MediaBatchDelivery {
  final Map<String, String> _requestIds = <String, String>{};

  @override
  void build() {}

  Future<bool> send(List<String> bookingIds) async {
    final repo = ref.read(reservationsRepositoryProvider);
    final store = ref.read(mediaDraftStoreProvider);
    final overviews = await Future.wait(bookingIds.map(repo.media));
    final drafts = await Future.wait(bookingIds.map(store.drafts));
    final ready = <(String, List<String>)>[];
    for (var i = 0; i < bookingIds.length; i++) {
      final state = MediaState(overview: overviews[i], drafts: drafts[i]);
      if (!canDeliverMedia(state)) return false;
      ready.add((
        bookingIds[i],
        overviews[i].activeAssets.map((a) => a.assetId).toList(),
      ));
    }
    for (final (bookingId, assetIds) in ready) {
      final key = "$bookingId|${assetIds.join(",")}";
      final requestId = _requestIds[key] ??= newRequestId();
      await repo.deliver(bookingId, requestId: requestId, assetIds: assetIds);
      _requestIds.remove(key);
    }
    return true;
  }
}
