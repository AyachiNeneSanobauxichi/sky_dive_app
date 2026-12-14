import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/no_fly/data/index.dart";
import "package:sky_dive/features/no_fly/domain/index.dart";

part "no_fly_controller.g.dart";

@riverpod
NoFlyRepository noFlyRepository(Ref ref) =>
    NoFlyRepository(ref.watch(dioClientProvider));

/// 搜索词（提交后生效）。空 = 显示已禁飞列表。
@riverpod
class NoFlyQuery extends _$NoFlyQuery {
  @override
  String build() => "";

  void submit(String query) => state = query.trim();
}

/// 禁飞页的人员列表（对齐 CC `RemoteMemberNoFlyListView`）：
/// 没有搜索词时是生效中的禁飞名单，有搜索词时是匹配的会员；「加载更多」按 id 去重。
@riverpod
class NoFlyPeople extends _$NoFlyPeople {
  @override
  Future<Paged<NoFlyPerson>> build() async {
    final query = ref.watch(noFlyQueryProvider);
    return _wrap(await _fetch(query, 0));
  }

  Future<PageDto<NoFlyPerson>> _fetch(String query, int page) {
    final repo = ref.read(noFlyRepositoryProvider);
    return query.isEmpty
        ? repo.list(activeOnly: true, page: page)
        : repo.search(query, page: page);
  }

  Paged<NoFlyPerson> _wrap(PageDto<NoFlyPerson> p) =>
      Paged<NoFlyPerson>(items: p.items, page: p.page, total: p.total);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || state.isLoading) return;
    final next = await _fetch(ref.read(noFlyQueryProvider), current.page + 1);
    final known = current.items.map((p) => p.memberId).toSet();
    state = AsyncData(
      current.copyWith(
        items: <NoFlyPerson>[
          ...current.items,
          ...next.items.where((p) => !known.contains(p.memberId)),
        ],
        page: next.page,
        total: next.total,
      ),
    );
  }
}

/// 某会员的禁飞状态与设置 / 取消。
@riverpod
class NoFlyStatusController extends _$NoFlyStatusController {
  @override
  Future<NoFlyStatus> build(String memberId) =>
      ref.read(noFlyRepositoryProvider).status(memberId);

  Future<void> save({
    required String requestId,
    required String effectiveFrom,
    required String note,
  }) async {
    state = AsyncData(
      await ref
          .read(noFlyRepositoryProvider)
          .save(
            memberId,
            requestId: requestId,
            revision: state.requireValue.rule?.revision ?? 0,
            effectiveFrom: effectiveFrom,
            note: note,
          ),
    );
  }

  Future<void> revoke(String requestId) async {
    state = AsyncData(
      await ref
          .read(noFlyRepositoryProvider)
          .revoke(
            memberId,
            requestId: requestId,
            revision: state.requireValue.rule?.revision ?? 0,
          ),
    );
  }
}
