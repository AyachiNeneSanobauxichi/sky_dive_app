import "dart:typed_data";

import "package:crypto/crypto.dart";
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/members/data/dto/index.dart";
import "package:sky_dive/features/members/data/members_remote_data_source.dart";
import "package:sky_dive/features/members/domain/index.dart";

/// 会员仓库：DTO → 实体，网络异常 → [Failure]。
class MembersRepository {
  const MembersRepository(this._source);

  final MembersRemoteDataSource _source;

  /// 会员列表页大小（与 CC 一致按服务端默认 50）。
  static const int listPageSize = 50;

  Future<PageDto<MemberSummary>> members({
    required MemberType type,
    required String query,
    required int page,
  }) => _guard(
    () async => PageDto<MemberSummary>.fromJson(
      await _source.members(
        type: type.code,
        query: query,
        page: page,
        size: listPageSize,
      ),
      (e) => MemberSummaryDto.fromJson(e).toEntity(),
    ),
  );

  Future<MemberSettlement> settlement(String memberId) => _guard(
    () async => MemberSettlementDto.fromJson(
      await _source.settlement(memberId),
    ).toEntity(),
  );

  /// 申请历史（新 → 旧，服务端排序）。
  Future<List<MemberApplication>> applications(String memberId) => _guard(
    () => readAllPages(
      (page) =>
          _source.applications(memberId, page: page, size: defaultPageSize),
      (e) => MemberApplicationDto.fromJson(e).toEntity(),
    ),
  );

  Future<MemberApplicationDetail> application(
    String memberId,
    String applicationId,
  ) => _guard(
    () async => MemberApplicationDetailDto.fromJson(
      await _source.application(memberId, applicationId),
    ).toEntity(),
  );

  /// 附件字节；核对大小与摘要，防止拿到截断或被替换的文件。
  Future<Uint8List> file(
    String memberId,
    String applicationId,
    MemberFile file,
  ) => _guard(() async {
    final bytes = Uint8List.fromList(
      await _source.file(memberId, applicationId, file.fileId),
    );
    if (bytes.length != file.byteSize ||
        sha256.convert(bytes).toString() != file.sha256) {
      throw const Failure.unknown();
    }
    return bytes;
  });

  Future<List<MemberReviewEvent>> reviews(
    String memberId,
    String applicationId,
  ) => _guard(
    () => readAllPages(
      (page) => _source.reviews(
        memberId,
        applicationId,
        page: page,
        size: defaultPageSize,
      ),
      (e) => MemberReviewEventDto.fromJson(e).toEntity(),
    ),
  );

  Future<void> review(
    String memberId,
    String applicationId, {
    required String requestId,
    required MemberSettlement settlement,
    required String module,
    required String decision,
    required String reason,
  }) => _guard(
    () => _source.review(memberId, applicationId, <String, dynamic>{
      "requestId": requestId,
      "applicationRevision": settlement.applicationRevision,
      "operationsRevision": settlement.operationsRevision,
      "module": module,
      "decision": decision,
      "reason": reason,
    }),
  );

  Future<List<MemberPaymentEvent>> payments(String memberId) => _guard(
    () => readAllPages(
      (page) =>
          _source.settlements(memberId, page: page, size: defaultPageSize),
      (e) => MemberPaymentEventDto.fromJson(e).toEntity(),
    ),
  );

  Future<void> settle(
    String memberId, {
    required String requestId,
    required MemberSettlement settlement,
    required MemberPaymentDraft draft,
  }) => _guard(
    () => _source.settle(memberId, <String, dynamic>{
      "requestId": requestId,
      "applicationRevision": settlement.applicationRevision,
      "operationsRevision": settlement.operationsRevision,
      "facilityPaid": draft.facility,
      "insurancePaid": draft.insurance,
      "coursePaid": draft.course,
      "note": draft.note,
    }),
  );

  Future<MemberEligibility> eligibility(String memberId) => _guard(
    () async => MemberEligibilityDto.fromJson(
      await _source.eligibility(memberId),
    ).toEntity(),
  );

  /// 当天健康确认：冻结确认时看到的版本，服务端据此拒绝过期确认。
  Future<void> recordHealth(
    MemberEligibility eligibility, {
    required String requestId,
    required bool healthy,
  }) => _guard(
    () => _source.health(eligibility.memberId, <String, dynamic>{
      "requestId": requestId,
      "businessDate": eligibility.businessDate,
      "applicationRevision": eligibility.applicationRevision,
      "operationsRevision": eligibility.operationsRevision,
      "revision": eligibility.health?.revision ?? 0,
      "healthy": healthy,
    }),
  );

  /// 扫码后健康确认通过时放行入池。
  Future<void> admit(
    MemberEligibility eligibility, {
    required String requestId,
  }) => _guard(
    () => _source.admit(eligibility.memberId, <String, dynamic>{
      "requestId": requestId,
      "applicationRevision": eligibility.applicationRevision,
      "operationsRevision": eligibility.operationsRevision,
      "healthRevision": eligibility.health!.revision,
    }),
  );

  Future<List<SchoolEvaluation>> evaluations(String memberId) => _guard(
    () => readAllPages(
      (page) =>
          _source.evaluations(memberId, page: page, size: defaultPageSize),
      (e) => SchoolEvaluationDto.fromJson(e).toEntity(),
    ),
  );

  Future<SchoolEvaluation> evaluation(String memberId, String id) => _guard(
    () async => SchoolEvaluationDto.fromJson(
      await _source.evaluation(memberId, id),
    ).toEntity(),
  );

  Future<List<SchoolEvaluationCandidate>> candidates(String memberId) => _guard(
    () => readAllPages(
      (page) => _source.candidates(memberId, page: page, size: defaultPageSize),
      (e) => SchoolEvaluationCandidateDto.fromJson(e).toEntity(),
    ),
  );

  Future<void> evaluate(
    String memberId, {
    required String requestId,
    required SchoolEvaluationCandidate flight,
    required SchoolEvaluationDraft draft,
  }) => _guard(
    () => _source.evaluate(memberId, <String, dynamic>{
      "requestId": requestId,
      "flightId": flight.flightId,
      "flightRevision": flight.revision,
      "subject": draft.subject,
      "result": draft.result,
      "lessonMinutes": draft.minutes,
      "comments": draft.comments,
    }),
  );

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
