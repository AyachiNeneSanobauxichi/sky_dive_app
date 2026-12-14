/// 带版本的变更请求（BB `Mutation`）：删除 / 取消、解散、重开、爽约等共用。
///
/// - [requestId]：幂等请求号，同一次操作的重试复用；
/// - [revision]：乐观锁版本，过期时服务端返回冲突；
/// - [physical] / [deletionFlag]：删除方式（物理删除 / flag4 取消 / flag5 删除），
///   非删除类操作保持默认值。
class MutationDto {
  const MutationDto({
    required this.requestId,
    required this.revision,
    this.physical = false,
    this.deletionFlag,
  });

  final String requestId;
  final int revision;
  final bool physical;
  final int? deletionFlag;

  Map<String, dynamic> toJson() => <String, dynamic>{
    "requestId": requestId,
    "revision": revision,
    "physical": physical,
    "deletionFlag": deletionFlag,
  };
}
