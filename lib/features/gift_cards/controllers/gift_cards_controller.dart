import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/gift_cards/data/index.dart";
import "package:sky_dive/features/gift_cards/domain/index.dart";

part "gift_cards_controller.g.dart";

@riverpod
GiftCardsRepository giftCardsRepository(Ref ref) =>
    GiftCardsRepository(ref.watch(dioClientProvider));

/// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）。原始 / 修正口径切换后自动重读。
@riverpod
class GiftCardsController extends _$GiftCardsController {
  @override
  Future<GiftCardsView> build() {
    ref.watch(operatorModeControllerProvider.select((m) => m.value?.corrected));
    return _repo.load();
  }

  GiftCardsRepository get _repo => ref.read(giftCardsRepositoryProvider);

  /// 下拉刷新：先刷新本人口径，再重取。
  Future<void> refresh() async {
    await ref.read(operatorModeControllerProvider.notifier).refresh();
    ref.invalidateSelf();
    await future;
  }

  /// 官网礼品开关。失败（版本冲突 / 结果不明）时回读服务端状态再抛错，
  /// 不把本地切换当成已保存。
  Future<void> setFeature({required bool enabled}) async {
    final current = state.value;
    if (current == null || current.feature.enabled == enabled) return;
    try {
      final feature = await _repo.setFeature(
        revision: current.feature.revision,
        enabled: enabled,
      );
      _patchFeature(feature);
    } on Object {
      try {
        _patchFeature(await _repo.feature());
      } on Object {
        // 回读失败保持原状态，错误以首个为准。
      }
      rethrow;
    }
  }

  void _patchFeature(GiftFeature feature) {
    final current = state.value;
    if (current != null) state = AsyncData(current.copyWith(feature: feature));
  }

  Future<void> create(
    GiftCardDraft draft, {
    required int quantity,
    required String requestId,
  }) async {
    await _repo.create(draft, quantity: quantity, requestId: requestId);
    await _reload();
  }

  Future<void> save(GiftCard card, GiftCardDraft draft) async {
    await _repo.update(card, draft);
    await _reload();
  }

  Future<void> markSold(GiftCard card) async {
    await _repo.markSold(card);
    await _reload();
  }

  Future<void> remove(GiftCard card, DeletionMode mode) async {
    await _repo.delete(card, mode);
    await _reload();
  }

  Future<GiftExport> exportUnsold() => _repo.exportUnsold();

  Future<void> _reload() async {
    ref.invalidateSelf();
    await future;
  }
}

/// 单张券的核销与恢复记录。
@riverpod
Future<List<GiftHistory>> giftCardHistory(Ref ref, String id) =>
    ref.watch(giftCardsRepositoryProvider).history(id);
