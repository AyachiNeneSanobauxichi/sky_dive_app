import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/communication/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 业务交流接口（`management/communication/*`）与私有附件（`management/workspace-files/*`）。
class CommunicationRepository {
  const CommunicationRepository(this._client);

  final DioClient _client;

  static const String _base = "management/communication";
  static const String _files = "management/workspace-files";

  /// 某群的全部消息，按时间正序。
  Future<List<ChatMessage>> messages(String group) => _guard(() async {
    final rows = await readAllPages<ChatMessage>(
      (page) => _client.get<Map<String, dynamic>>(
        "$_base/messages/page",
        query: <String, dynamic>{
          "group": group,
          "page": page,
          "size": defaultPageSize,
        },
      ),
      _message,
    );
    return rows..sort(
      (a, b) =>
          (a.createdAt ?? DateTime(0)).compareTo(b.createdAt ?? DateTime(0)),
    );
  });

  Future<List<ChatPerson>> people(String group) => _guard(() async {
    final rows = await _client.get<List<dynamic>>(
      "$_base/people",
      query: <String, dynamic>{"group": group},
    );
    return rows
        .cast<Map<String, dynamic>>()
        .map(
          (j) => ChatPerson(
            id: j["id"] as String,
            name: j["name"] as String? ?? "",
          ),
        )
        .toList();
  });

  /// 发送。消息 id 即请求号：同一草稿重试不会重复发。
  Future<void> send(String group, ChatDraft draft) => _guard(
    () => _client.put<dynamic>(
      "$_base/messages/${draft.requestId}",
      data: <String, dynamic>{
        "group": group,
        "content": draft.content,
        "fileIds": draft.files.map((f) => f.id).toList(),
        "mentionIds": draft.mentions.toList(),
      },
    ),
  );

  Future<void> recall(ChatMessage m) => _guard(
    () => _client.delete<dynamic>(
      "$_base/messages/${m.id}?revision=${m.revision}",
    ),
  );

  Future<ChatFile> upload(Uint8List bytes, String name, String type) =>
      _guard(() async {
        final j = await _client.postBytes<Map<String, dynamic>>(
          "$_files/${newRequestId()}",
          bytes,
          query: <String, dynamic>{
            "module": ChatRules.module,
            "name": name,
            "type": type,
          },
        );
        return _file(j);
      });

  Future<Uint8List> download(String id) => _guard(
    () async =>
        Uint8List.fromList(await _client.getBytes("$_files/$id/content")),
  );

  ChatFile _file(Map<String, dynamic> j) => ChatFile(
    id: j["id"] as String,
    name: j["name"] as String? ?? "",
    contentType: j["contentType"] as String? ?? ChatRules.fallbackType,
    byteSize: (j["byteSize"] as num?)?.toInt() ?? 0,
  );

  ChatMessage _message(Map<String, dynamic> j) => ChatMessage(
    id: j["id"] as String,
    senderId: j["senderId"] as String,
    senderName: j["senderName"] as String? ?? "",
    group: j["group"] as String? ?? "",
    content: j["content"] as String? ?? "",
    recalled: j["recalled"] as bool? ?? false,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    createdAt: BusinessTime.parse(j["createdAt"] as String?),
    files: (j["files"] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>()
        .map(_file)
        .toList(),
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
