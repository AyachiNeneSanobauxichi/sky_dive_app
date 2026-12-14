// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pendingRepository)
final pendingRepositoryProvider = PendingRepositoryProvider._();

final class PendingRepositoryProvider
    extends
        $FunctionalProvider<
          PendingRepository,
          PendingRepository,
          PendingRepository
        >
    with $Provider<PendingRepository> {
  PendingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingRepositoryHash();

  @$internal
  @override
  $ProviderElement<PendingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PendingRepository create(Ref ref) {
    return pendingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PendingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PendingRepository>(value),
    );
  }
}

String _$pendingRepositoryHash() => r'b2045ea0eaceef67faa7f91f2cc3719f754ae311';

/// 工作区（通知、申请、个人事项、依赖、置顶）。每次改动后整体重读。

@ProviderFor(WorkspaceController)
final workspaceControllerProvider = WorkspaceControllerProvider._();

/// 工作区（通知、申请、个人事项、依赖、置顶）。每次改动后整体重读。
final class WorkspaceControllerProvider
    extends $AsyncNotifierProvider<WorkspaceController, Workspace> {
  /// 工作区（通知、申请、个人事项、依赖、置顶）。每次改动后整体重读。
  WorkspaceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceControllerHash();

  @$internal
  @override
  WorkspaceController create() => WorkspaceController();
}

String _$workspaceControllerHash() =>
    r'1921a9d38107682da5e0c0a4a88b024243b6fa07';

/// 工作区（通知、申请、个人事项、依赖、置顶）。每次改动后整体重读。

abstract class _$WorkspaceController extends $AsyncNotifier<Workspace> {
  FutureOr<Workspace> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Workspace>, Workspace>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Workspace>, Workspace>,
              AsyncValue<Workspace>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 依赖可选的接收人。

@ProviderFor(workspaceRecipients)
final workspaceRecipientsProvider = WorkspaceRecipientsProvider._();

/// 依赖可选的接收人。

final class WorkspaceRecipientsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WorkspacePerson>>,
          List<WorkspacePerson>,
          FutureOr<List<WorkspacePerson>>
        >
    with
        $FutureModifier<List<WorkspacePerson>>,
        $FutureProvider<List<WorkspacePerson>> {
  /// 依赖可选的接收人。
  WorkspaceRecipientsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceRecipientsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceRecipientsHash();

  @$internal
  @override
  $FutureProviderElement<List<WorkspacePerson>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<WorkspacePerson>> create(Ref ref) {
    return workspaceRecipients(ref);
  }
}

String _$workspaceRecipientsHash() =>
    r'9ccc49b549d5d88b15403c3e1f9bcc1920534aee';

/// 联系邮箱（读服务端已收的邮件；同步由 [ContactInboxController.synchronize] 触发）。

@ProviderFor(ContactInboxController)
final contactInboxControllerProvider = ContactInboxControllerProvider._();

/// 联系邮箱（读服务端已收的邮件；同步由 [ContactInboxController.synchronize] 触发）。
final class ContactInboxControllerProvider
    extends $AsyncNotifierProvider<ContactInboxController, List<ContactMail>> {
  /// 联系邮箱（读服务端已收的邮件；同步由 [ContactInboxController.synchronize] 触发）。
  ContactInboxControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contactInboxControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contactInboxControllerHash();

  @$internal
  @override
  ContactInboxController create() => ContactInboxController();
}

String _$contactInboxControllerHash() =>
    r'92761ab9f2d71309998066b214dc54216ab221f2';

/// 联系邮箱（读服务端已收的邮件；同步由 [ContactInboxController.synchronize] 触发）。

abstract class _$ContactInboxController
    extends $AsyncNotifier<List<ContactMail>> {
  FutureOr<List<ContactMail>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ContactMail>>, List<ContactMail>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ContactMail>>, List<ContactMail>>,
              AsyncValue<List<ContactMail>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(mailReplies)
final mailRepliesProvider = MailRepliesFamily._();

final class MailRepliesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MailReply>>,
          List<MailReply>,
          FutureOr<List<MailReply>>
        >
    with $FutureModifier<List<MailReply>>, $FutureProvider<List<MailReply>> {
  MailRepliesProvider._({
    required MailRepliesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mailRepliesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mailRepliesHash();

  @override
  String toString() {
    return r'mailRepliesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<MailReply>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<MailReply>> create(Ref ref) {
    final argument = this.argument as String;
    return mailReplies(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MailRepliesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mailRepliesHash() => r'5aec13cc852dfe0764368ac033adfdd02d9dc493';

final class MailRepliesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<MailReply>>, String> {
  MailRepliesFamily._()
    : super(
        retry: null,
        name: r'mailRepliesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MailRepliesProvider call(String mailId) =>
      MailRepliesProvider._(argument: mailId, from: this);

  @override
  String toString() => r'mailRepliesProvider';
}

/// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。

@ProviderFor(contactMail)
final contactMailProvider = ContactMailFamily._();

/// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。

final class ContactMailProvider
    extends
        $FunctionalProvider<
          AsyncValue<ContactMail>,
          ContactMail,
          FutureOr<ContactMail>
        >
    with $FutureModifier<ContactMail>, $FutureProvider<ContactMail> {
  /// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。
  ContactMailProvider._({
    required ContactMailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'contactMailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$contactMailHash();

  @override
  String toString() {
    return r'contactMailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ContactMail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ContactMail> create(Ref ref) {
    final argument = this.argument as String;
    return contactMail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ContactMailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$contactMailHash() => r'45d76708b969fd31d87ff7fc6a738cbf7741e146';

/// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。

final class ContactMailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ContactMail>, String> {
  ContactMailFamily._()
    : super(
        retry: null,
        name: r'contactMailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。

  ContactMailProvider call(String id) =>
      ContactMailProvider._(argument: id, from: this);

  @override
  String toString() => r'contactMailProvider';
}
