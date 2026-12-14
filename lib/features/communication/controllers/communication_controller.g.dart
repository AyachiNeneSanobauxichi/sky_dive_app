// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'communication_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(communicationRepository)
final communicationRepositoryProvider = CommunicationRepositoryProvider._();

final class CommunicationRepositoryProvider
    extends
        $FunctionalProvider<
          CommunicationRepository,
          CommunicationRepository,
          CommunicationRepository
        >
    with $Provider<CommunicationRepository> {
  CommunicationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communicationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communicationRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommunicationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunicationRepository create(Ref ref) {
    return communicationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunicationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunicationRepository>(value),
    );
  }
}

String _$communicationRepositoryHash() =>
    r'b6b00f36b48d89dc4f18b65404a4ee5cbc90895c';

/// 当前工作交流群（默认公共频道）。

@ProviderFor(ChatGroup)
final chatGroupProvider = ChatGroupProvider._();

/// 当前工作交流群（默认公共频道）。
final class ChatGroupProvider extends $NotifierProvider<ChatGroup, String> {
  /// 当前工作交流群（默认公共频道）。
  ChatGroupProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatGroupProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatGroupHash();

  @$internal
  @override
  ChatGroup create() => ChatGroup();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$chatGroupHash() => r'b2cd89f46967316479800c959c90e525116243f8';

/// 当前工作交流群（默认公共频道）。

abstract class _$ChatGroup extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 某群消息。发送 / 撤回后整体重读。

@ProviderFor(ChatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

/// 某群消息。发送 / 撤回后整体重读。
final class ChatMessagesProvider
    extends $AsyncNotifierProvider<ChatMessages, List<ChatMessage>> {
  /// 某群消息。发送 / 撤回后整体重读。
  ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatMessages create() => ChatMessages();

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'f37958dfab7cdc979f2797dc0a6828358ef6c093';

/// 某群消息。发送 / 撤回后整体重读。

final class ChatMessagesFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatMessages,
          AsyncValue<List<ChatMessage>>,
          List<ChatMessage>,
          FutureOr<List<ChatMessage>>,
          String
        > {
  ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 某群消息。发送 / 撤回后整体重读。

  ChatMessagesProvider call(String group) =>
      ChatMessagesProvider._(argument: group, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

/// 某群消息。发送 / 撤回后整体重读。

abstract class _$ChatMessages extends $AsyncNotifier<List<ChatMessage>> {
  late final _$args = ref.$arg as String;
  String get group => _$args;

  FutureOr<List<ChatMessage>> build(String group);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ChatMessage>>, List<ChatMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ChatMessage>>, List<ChatMessage>>,
              AsyncValue<List<ChatMessage>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 群内可 @ 的人。

@ProviderFor(chatPeople)
final chatPeopleProvider = ChatPeopleFamily._();

/// 群内可 @ 的人。

final class ChatPeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ChatPerson>>,
          List<ChatPerson>,
          FutureOr<List<ChatPerson>>
        >
    with $FutureModifier<List<ChatPerson>>, $FutureProvider<List<ChatPerson>> {
  /// 群内可 @ 的人。
  ChatPeopleProvider._({
    required ChatPeopleFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatPeopleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatPeopleHash();

  @override
  String toString() {
    return r'chatPeopleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ChatPerson>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ChatPerson>> create(Ref ref) {
    final argument = this.argument as String;
    return chatPeople(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatPeopleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatPeopleHash() => r'677a5bb26ea25e7f0720f2133161715c93555820';

/// 群内可 @ 的人。

final class ChatPeopleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ChatPerson>>, String> {
  ChatPeopleFamily._()
    : super(
        retry: null,
        name: r'chatPeopleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 群内可 @ 的人。

  ChatPeopleProvider call(String group) =>
      ChatPeopleProvider._(argument: group, from: this);

  @override
  String toString() => r'chatPeopleProvider';
}
