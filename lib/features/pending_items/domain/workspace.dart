import "package:freezed_annotation/freezed_annotation.dart";

part "workspace.freezed.dart";

/// 可选的同事（依赖接收人）。
@freezed
abstract class WorkspacePerson with _$WorkspacePerson {
  const factory WorkspacePerson({required String id, required String name}) =
      _WorkspacePerson;
}

/// 个人未处理事项（只有自己可见）。
@freezed
abstract class WorkspaceMemo with _$WorkspaceMemo {
  const factory WorkspaceMemo({
    required String id,
    required String title,
    required String content,
    required int revision,
    DateTime? updatedAt,
  }) = _WorkspaceMemo;
}

@freezed
abstract class WorkspaceRecipient with _$WorkspaceRecipient {
  const factory WorkspaceRecipient({
    required String id,
    required String name,
    required bool completed,
  }) = _WorkspaceRecipient;
}

/// 依赖：发布人把事项交给一个或多个同事，各接收人分别标记完成。
@freezed
abstract class WorkspaceDependency with _$WorkspaceDependency {
  const factory WorkspaceDependency({
    required String id,
    required String senderId,
    required String senderName,
    required String title,
    required String content,
    required int revision,
    required List<WorkspaceRecipient> recipients,
    DateTime? updatedAt,
  }) = _WorkspaceDependency;
}

/// 通知。带航班的通知点开进入该航班名单，列表只显示正文第一行。
@freezed
abstract class WorkspaceNotice with _$WorkspaceNotice {
  const WorkspaceNotice._();

  const factory WorkspaceNotice({
    required String id,
    required String title,
    required String content,
    required bool read,
    DateTime? createdAt,
    String? flightId,
  }) = _WorkspaceNotice;

  String get summary => flightId == null ? content : content.split("\n").first;
}

/// 待人工审核的申请：伞具（equipmentId）或人员（memberId + 报名类型）。
@freezed
abstract class WorkspaceApplication with _$WorkspaceApplication {
  const WorkspaceApplication._();

  const factory WorkspaceApplication({
    required String id,
    required String name,
    required String domain,
    String? memberId,
    String? registrationType,
    String? equipmentId,
    DateTime? updatedAt,
  }) = _WorkspaceApplication;

  bool get isEquipment => domain == PendingRules.equipmentDomain;

  /// 筛选键：equipment / funjump / school。
  String get scope =>
      isEquipment ? PendingRules.equipmentDomain : (registrationType ?? "");
}

@freezed
abstract class Workspace with _$Workspace {
  const factory Workspace({
    required List<WorkspaceMemo> memos,
    required List<WorkspaceDependency> dependencies,
    required List<WorkspaceNotice> notices,
    required Set<String> pins,
    required List<WorkspaceApplication> applications,
  }) = _Workspace;
}

/// 个人事项 / 依赖的编辑稿。新建时 [id] 由客户端生成。
@freezed
abstract class PendingDraft with _$PendingDraft {
  const PendingDraft._();

  const factory PendingDraft({
    required String id,
    required bool dependency,
    @Default("") String title,
    @Default("") String content,
    @Default(0) int revision,
    @Default(<String>{}) Set<String> recipients,
  }) = _PendingDraft;

  bool get valid =>
      title.trim().isNotEmpty &&
      title.length <= PendingRules.maxTitleLength &&
      content.length <= PendingRules.maxContentLength &&
      (!dependency || recipients.isNotEmpty);
}

/// 联系邮箱的一封邮件（官网咨询或外部邮件）。
@freezed
abstract class ContactMail with _$ContactMail {
  const ContactMail._();

  const factory ContactMail({
    required String id,
    required String mailboxId,
    required String sender,
    required String subject,
    required String content,
    required String domain,
    required bool read,
    required bool handled,
    required int revision,
    DateTime? receivedAt,
    required bool externalSendEnabled,
    String? customerName,
    String? locale,
  }) = _ContactMail;

  bool get fromWebsite => domain == PendingRules.websiteDomain;

  /// `.invalid` 发件人是本地测试数据，可在未启用真实发送时记录回复。
  bool get canReply =>
      sender.endsWith(PendingRules.testSenderSuffix) || externalSendEnabled;
}

/// 回复回执。只有 SENT 代表邮件服务已接收（仍不代表送达）。
@freezed
abstract class MailReply with _$MailReply {
  const MailReply._();

  const factory MailReply({required String id, required String status}) =
      _MailReply;

  /// 仍在处理或结果未知时禁止再次发送，避免重复回复。
  bool get blocksResend => PendingRules.unsettledReplies.contains(status);
}

/// 收件同步任务。
typedef InboxSyncJob = ({String id, String status, String? errorMessage});

abstract final class PendingRules {
  static const int maxTitleLength = 200;
  static const int maxContentLength = 10000;
  static const int maxReplyLength = 20000;

  static const String equipmentDomain = "equipment";
  static const String funjump = "funjump";
  static const String school = "school";
  static const String websiteDomain = "WEBSITE";
  static const String mailDomain = "MAIL";
  static const String testSenderSuffix = ".invalid";

  /// 删除（只移除自己列表里的展示）时的种类。
  static const String kindNotice = "NOTICE";
  static const String kindMemo = "MEMO";
  static const String kindDependency = "DEPENDENCY";
  static const String kindApplication = "APPLICATION";
  static const String kindMail = "MAIL";

  static const String replySent = "SENT";
  static const String replyTest = "TEST_RECORDED";
  static const String replyFailed = "FAILED";
  static const Set<String> unsettledReplies = <String>{
    "PREPARING",
    "DRAFT",
    "SENDING",
    "UNKNOWN",
  };

  static const String jobPending = "PENDING";
  static const String jobRunning = "RUNNING";
  static const String jobCompleted = "COMPLETED";
}
