import "package:freezed_annotation/freezed_annotation.dart";

part "chat.freezed.dart";

/// 私有业务附件（需鉴权下载）。
@freezed
abstract class ChatFile with _$ChatFile {
  const ChatFile._();

  const factory ChatFile({
    required String id,
    required String name,
    required String contentType,
    required int byteSize,
  }) = _ChatFile;

  bool get isImage => contentType.startsWith("image/");
  bool get isVideo => contentType.startsWith("video/");
  bool get isPdf => contentType == "application/pdf";
}

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required String senderId,
    required String senderName,
    required String group,
    required String content,
    required bool recalled,
    required int revision,
    DateTime? createdAt,
    required List<ChatFile> files,
  }) = _ChatMessage;
}

@freezed
abstract class ChatPerson with _$ChatPerson {
  const factory ChatPerson({required String id, required String name}) =
      _ChatPerson;
}

/// 待发送的一条消息。内容、附件或 @ 任一变化都要换新 [requestId]。
@freezed
abstract class ChatDraft with _$ChatDraft {
  const ChatDraft._();

  const factory ChatDraft({
    required String requestId,
    @Default("") String content,
    @Default(<ChatFile>[]) List<ChatFile> files,
    @Default(<String>{}) Set<String> mentions,
  }) = _ChatDraft;

  bool get canSend =>
      content.length <= ChatRules.maxContentLength &&
      (content.trim().isNotEmpty || files.isNotEmpty);
}

abstract final class ChatRules {
  static const String publicGroup = "public";
  static const int maxContentLength = 2000;
  static const int maxFiles = 10;
  static const int maxFileBytes = 25 * 1024 * 1024;
  static const String module = "communication";
  static const String fallbackType = "application/octet-stream";
}
