import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 待办接口：工作区（`management/workspace*`）与联系邮箱（`management/contact-inbox*`）。
class PendingRepository {
  const PendingRepository(this._client);

  final DioClient _client;

  static const String _ws = "management/workspace";
  static const String _inbox = "management/contact-inbox";

  /// 工作区：个人事项、依赖、置顶来自主接口；通知与申请各自分页读齐。
  Future<Workspace> workspace() => _guard(() async {
    final j = await _client.get<Map<String, dynamic>>(
      _ws,
      query: <String, dynamic>{"includeApplications": false},
    );
    final notices = await readAllPages<WorkspaceNotice>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_ws/notices/page",
        query: <String, dynamic>{"page": page, "size": defaultPageSize},
      ),
      _notice,
    );
    final applications = await readAllPages<WorkspaceApplication>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_ws/applications/page",
        query: <String, dynamic>{"page": page, "size": defaultPageSize},
      ),
      _application,
    );
    return Workspace(
      memos: _list(j["memos"], _memo),
      dependencies: _list(j["dependencies"], _dependency),
      notices: notices,
      pins: (j["pins"] as List<dynamic>? ?? const <dynamic>[])
          .cast<String>()
          .toSet(),
      applications: applications,
    );
  });

  Future<List<WorkspacePerson>> recipients() => _guard(
    () async => _list(
      await _client.get<List<dynamic>>("$_ws/recipients"),
      (j) => WorkspacePerson(
        id: j["id"] as String,
        name: j["name"] as String? ?? "",
      ),
    ),
  );

  /// 只移除本人列表中的展示，不影响原记录。
  Future<void> dismiss(String kind, String id) =>
      _guard(() => _client.delete<dynamic>("$_ws/pending/$kind/$id"));

  Future<void> markNotice(String id, {required bool read}) =>
      _guard(() => _flag("$_ws/notices/$id/read", read));

  Future<void> pin(String id, {required bool pinned}) =>
      _guard(() => _flag("$_ws/pins/$id", pinned));

  Future<void> complete(String id, {required bool done}) =>
      _guard(() => _flag("$_ws/dependencies/$id/completion", done));

  Future<void> save(PendingDraft d) => _guard(
    () => _client.put<dynamic>(
      d.dependency ? "$_ws/dependencies/${d.id}" : "$_ws/memos/${d.id}",
      data: <String, dynamic>{
        "title": d.title,
        "content": d.content,
        if (d.dependency) "recipientIds": d.recipients.toList(),
        "revision": d.revision,
      },
    ),
  );

  /// 广播通知（管理员）。同一 [id] 重试幂等。
  Future<void> publishNotice(String id, String title, String content) => _guard(
    () => _client.put<dynamic>(
      "$_ws/notices/$id",
      data: <String, dynamic>{
        "title": title,
        "content": content,
        "revision": 0,
      },
    ),
  );

  // —— 联系邮箱 ——

  Future<List<ContactMail>> inbox() => _guard(
    () => readAllPages<ContactMail>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_inbox/page",
        query: <String, dynamic>{"page": page, "size": defaultPageSize},
      ),
      _mail,
    ),
  );

  Future<ContactMail> mail(String id) => _guard(
    () async => _mail(await _client.get<Map<String, dynamic>>("$_inbox/$id")),
  );

  /// 申请一次收件同步（同一 [requestId] 幂等），返回任务。
  Future<InboxSyncJob> requestSync(String requestId) => _guard(
    () async => _job(
      await _client.post<Map<String, dynamic>>(
        "$_inbox/sync-jobs",
        data: <String, dynamic>{"requestId": requestId},
      ),
    ),
  );

  Future<InboxSyncJob> syncJob(String id) => _guard(
    () async =>
        _job(await _client.get<Map<String, dynamic>>("$_inbox/sync-jobs/$id")),
  );

  Future<void> markMail(String id, {required bool read}) =>
      _guard(() => _flag("$_inbox/$id/read", read));

  Future<void> setHandled(ContactMail m, {required bool handled}) => _guard(
    () => _client.put<dynamic>(
      "$_inbox/${m.id}/handled",
      data: <String, dynamic>{"value": handled, "revision": m.revision},
    ),
  );

  /// 转为个人未处理事项。
  Future<void> toMemo(String id) =>
      _guard(() => _client.post<dynamic>("$_inbox/$id/memo"));

  Future<MailReply> reply(String id, String requestId, String body) => _guard(
    () async => _reply(
      await _client.post<Map<String, dynamic>>(
        "$_inbox/$id/reply",
        data: <String, dynamic>{"requestId": requestId, "body": body},
      ),
    ),
  );

  Future<List<MailReply>> replies(String id) => _guard(
    () async =>
        _list(await _client.get<List<dynamic>>("$_inbox/$id/replies"), _reply),
  );

  Future<void> _flag(String path, bool value) =>
      _client.put<dynamic>(path, data: <String, dynamic>{"value": value});

  List<T> _list<T>(Object? raw, T Function(Map<String, dynamic>) item) =>
      (raw as List<dynamic>? ?? const <dynamic>[])
          .cast<Map<String, dynamic>>()
          .map(item)
          .toList();

  WorkspaceMemo _memo(Map<String, dynamic> j) => WorkspaceMemo(
    id: j["id"] as String,
    title: j["title"] as String? ?? "",
    content: j["content"] as String? ?? "",
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    updatedAt: BusinessTime.parse(j["updatedAt"] as String?),
  );

  WorkspaceDependency _dependency(Map<String, dynamic> j) =>
      WorkspaceDependency(
        id: j["id"] as String,
        senderId: j["senderId"] as String,
        senderName: j["senderName"] as String? ?? "",
        title: j["title"] as String? ?? "",
        content: j["content"] as String? ?? "",
        revision: (j["revision"] as num?)?.toInt() ?? 0,
        recipients: _list(
          j["recipients"],
          (r) => WorkspaceRecipient(
            id: r["id"] as String,
            name: r["name"] as String? ?? "",
            completed: r["completed"] as bool? ?? false,
          ),
        ),
        updatedAt: BusinessTime.parse(j["updatedAt"] as String?),
      );

  WorkspaceNotice _notice(Map<String, dynamic> j) => WorkspaceNotice(
    id: j["id"] as String,
    title: j["title"] as String? ?? "",
    content: j["content"] as String? ?? "",
    read: j["read"] as bool? ?? false,
    createdAt: BusinessTime.parse(j["createdAt"] as String?),
    flightId: j["flightId"] as String?,
  );

  WorkspaceApplication _application(Map<String, dynamic> j) {
    final member = j["member"] as Map<String, dynamic>?;
    return WorkspaceApplication(
      id: j["id"] as String,
      name: j["name"] as String? ?? "",
      domain: j["domain"] as String? ?? "",
      memberId: member?["memberId"] as String?,
      registrationType: (member?["registrationType"] as String?)?.toLowerCase(),
      equipmentId: j["equipmentId"] as String?,
      updatedAt: BusinessTime.parse(j["updatedAt"] as String?),
    );
  }

  ContactMail _mail(Map<String, dynamic> j) => ContactMail(
    id: j["id"] as String,
    mailboxId: j["mailboxId"] as String? ?? "",
    sender: j["sender"] as String? ?? "",
    subject: j["subject"] as String? ?? "",
    content: j["content"] as String? ?? "",
    domain: j["domain"] as String? ?? "",
    read: j["read"] as bool? ?? false,
    handled: j["handled"] as bool? ?? false,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    receivedAt: BusinessTime.parse(j["receivedAt"] as String?),
    externalSendEnabled: j["externalSendEnabled"] as bool? ?? false,
    customerName: j["customerName"] as String?,
    locale: j["locale"] as String?,
  );

  MailReply _reply(Map<String, dynamic> j) =>
      MailReply(id: j["id"] as String, status: j["status"] as String? ?? "");

  InboxSyncJob _job(Map<String, dynamic> j) => (
    id: j["id"] as String,
    status: j["status"] as String? ?? "",
    errorMessage: j["errorMessage"] as String?,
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
