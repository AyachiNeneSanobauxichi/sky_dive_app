import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/communication/data/index.dart";
import "package:sky_dive/features/communication/domain/index.dart";

part "communication_controller.g.dart";

@riverpod
CommunicationRepository communicationRepository(Ref ref) =>
    CommunicationRepository(ref.watch(dioClientProvider));

/// 当前工作交流群（默认公共频道）。
@riverpod
class ChatGroup extends _$ChatGroup {
  @override
  String build() => ChatRules.publicGroup;

  void set(String group) => state = group;
}

/// 某群消息。发送 / 撤回后整体重读。
@riverpod
class ChatMessages extends _$ChatMessages {
  @override
  Future<List<ChatMessage>> build(String group) =>
      ref.read(communicationRepositoryProvider).messages(group);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> send(ChatDraft draft) async {
    await ref.read(communicationRepositoryProvider).send(group, draft);
    await refresh();
  }

  Future<void> recall(ChatMessage m) async {
    await ref.read(communicationRepositoryProvider).recall(m);
    await refresh();
  }
}

/// 群内可 @ 的人。
@riverpod
Future<List<ChatPerson>> chatPeople(Ref ref, String group) =>
    ref.watch(communicationRepositoryProvider).people(group);
