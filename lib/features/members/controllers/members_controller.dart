import "dart:typed_data";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/members/data/index.dart";
import "package:sky_dive/features/members/domain/index.dart";

part "members_controller.freezed.dart";
part "members_controller.g.dart";

@riverpod
MembersRepository membersRepository(Ref ref) =>
    MembersRepository(MembersRemoteDataSource(ref.watch(dioClientProvider)));

/// 会员列表的搜索词（提交后生效），按会员类型分开保存。
@riverpod
class MemberQuery extends _$MemberQuery {
  @override
  String build(MemberType type) => "";

  void submit(String query) => state = query.trim();
}

/// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。
@riverpod
class MemberList extends _$MemberList {
  @override
  Future<Paged<MemberSummary>> build(MemberType type) async {
    final query = ref.watch(memberQueryProvider(type));
    final page = await ref
        .read(membersRepositoryProvider)
        .members(type: type, query: query, page: 0);
    return Paged<MemberSummary>(
      items: page.items,
      page: page.page,
      total: page.total,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || state.isLoading) return;
    final next = await ref
        .read(membersRepositoryProvider)
        .members(
          type: type,
          query: ref.read(memberQueryProvider(type)),
          page: current.page + 1,
        );
    final known = current.items.map((m) => m.memberId).toSet();
    state = AsyncData(
      current.copyWith(
        items: <MemberSummary>[
          ...current.items,
          ...next.items.where((m) => !known.contains(m.memberId)),
        ],
        page: next.page,
        total: next.total,
      ),
    );
  }
}

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
/// 会员详情也用它取姓名与会员号。
@riverpod
class MemberEligibilityController extends _$MemberEligibilityController {
  @override
  Future<MemberEligibility> build(String memberId) =>
      ref.read(membersRepositoryProvider).eligibility(memberId);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// 记录当天健康；[admitRequestId] 非空（扫码进入且需放行）且确认良好时，
  /// 重新核对资格，可入池则放行。
  Future<void> recordHealth({
    required MemberEligibility seen,
    required bool healthy,
    required String requestId,
    String? admitRequestId,
  }) async {
    final repo = ref.read(membersRepositoryProvider);
    await repo.recordHealth(seen, requestId: requestId, healthy: healthy);
    if (admitRequestId != null && healthy) {
      final checked = await repo.eligibility(memberId);
      if (checked.eligibleForPool && checked.health != null) {
        await repo.admit(checked, requestId: admitRequestId);
      }
    }
    await refresh();
  }
}

/// 会员详情：权益预览 + 申请历史。
@freezed
abstract class MemberOverview with _$MemberOverview {
  const factory MemberOverview({
    required MemberSettlement settlement,
    required List<MemberApplication> applications,
  }) = _MemberOverview;
}

@riverpod
class MemberOverviewController extends _$MemberOverviewController {
  @override
  Future<MemberOverview> build(String memberId) async {
    final repo = ref.read(membersRepositoryProvider);
    final (settlement, applications) = await (
      repo.settlement(memberId),
      repo.applications(memberId),
    ).wait;
    return MemberOverview(settlement: settlement, applications: applications);
  }

  Future<void> refresh() async {
    ref.invalidate(memberEligibilityControllerProvider(memberId));
    ref.invalidateSelf();
    await future;
  }
}

/// 申请详情 + 当前结算预览（判断能否审核）+ 审核记录。
@freezed
abstract class MemberApplicationView with _$MemberApplicationView {
  const MemberApplicationView._();

  const factory MemberApplicationView({
    required MemberApplicationDetail detail,
    required MemberSettlement settlement,
    required List<MemberReviewEvent> reviews,
  }) = _MemberApplicationView;

  /// 只有当前版本（且不是历史回执）可以审核；历史版本只读。
  bool get current =>
      !detail.legacyReceipt &&
      detail.revision == settlement.applicationRevision;
}

@riverpod
class MemberApplicationController extends _$MemberApplicationController {
  @override
  Future<MemberApplicationView> build(
    String memberId,
    String applicationId,
  ) async {
    final repo = ref.read(membersRepositoryProvider);
    final (detail, settlement, reviews) = await (
      repo.application(memberId, applicationId),
      repo.settlement(memberId),
      repo.reviews(memberId, applicationId),
    ).wait;
    return MemberApplicationView(
      detail: detail,
      settlement: settlement,
      reviews: reviews,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> review({
    required String requestId,
    required String module,
    required String decision,
    required String reason,
  }) async {
    await ref
        .read(membersRepositoryProvider)
        .review(
          memberId,
          applicationId,
          requestId: requestId,
          settlement: state.requireValue.settlement,
          module: module,
          decision: decision,
          reason: reason,
        );
    ref.invalidate(memberOverviewControllerProvider(memberId));
    ref.invalidate(memberEligibilityControllerProvider(memberId));
    await refresh();
  }
}

/// 申请附件字节（已核对大小与摘要）。
@riverpod
Future<Uint8List> memberFile(
  Ref ref,
  String memberId,
  String applicationId,
  MemberFile file,
) => ref.watch(membersRepositoryProvider).file(memberId, applicationId, file);

/// 前台缴费：结算预览 + 缴费事实记录。
@freezed
abstract class MemberPaymentView with _$MemberPaymentView {
  const factory MemberPaymentView({
    required MemberSettlement settlement,
    required List<MemberPaymentEvent> events,
  }) = _MemberPaymentView;
}

@riverpod
class MemberPaymentController extends _$MemberPaymentController {
  @override
  Future<MemberPaymentView> build(String memberId) async {
    final repo = ref.read(membersRepositoryProvider);
    final (settlement, events) = await (
      repo.settlement(memberId),
      repo.payments(memberId),
    ).wait;
    return MemberPaymentView(settlement: settlement, events: events);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> settle(MemberPaymentDraft draft, String requestId) async {
    await ref
        .read(membersRepositoryProvider)
        .settle(
          memberId,
          requestId: requestId,
          settlement: state.requireValue.settlement,
          draft: draft,
        );
    ref.invalidate(memberOverviewControllerProvider(memberId));
    ref.invalidate(memberEligibilityControllerProvider(memberId));
    await refresh();
  }
}

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。
@riverpod
class SchoolEvaluationsController extends _$SchoolEvaluationsController {
  @override
  Future<List<SchoolEvaluation>> build(String memberId) =>
      ref.read(membersRepositoryProvider).evaluations(memberId);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> add({
    required String requestId,
    required SchoolEvaluationCandidate flight,
    required SchoolEvaluationDraft draft,
  }) async {
    await ref
        .read(membersRepositoryProvider)
        .evaluate(memberId, requestId: requestId, flight: flight, draft: draft);
    ref.invalidate(schoolEvaluationCandidatesProvider(memberId));
    ref.invalidateSelf();
  }
}

@riverpod
Future<SchoolEvaluation> schoolEvaluation(
  Ref ref,
  String memberId,
  String evaluationId,
) => ref.watch(membersRepositoryProvider).evaluation(memberId, evaluationId);

/// 本人可评价的已完成航班。
@riverpod
Future<List<SchoolEvaluationCandidate>> schoolEvaluationCandidates(
  Ref ref,
  String memberId,
) => ref.watch(membersRepositoryProvider).candidates(memberId);
