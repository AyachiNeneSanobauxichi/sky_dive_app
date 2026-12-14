// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(accountsRepository)
final accountsRepositoryProvider = AccountsRepositoryProvider._();

final class AccountsRepositoryProvider
    extends
        $FunctionalProvider<
          AccountsRepository,
          AccountsRepository,
          AccountsRepository
        >
    with $Provider<AccountsRepository> {
  AccountsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountsRepository create(Ref ref) {
    return accountsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountsRepository>(value),
    );
  }
}

String _$accountsRepositoryHash() =>
    r'3bc6248d9c31f148e060e435618ab10532bdb283';

@ProviderFor(ManagedAccounts)
final managedAccountsProvider = ManagedAccountsProvider._();

final class ManagedAccountsProvider
    extends $AsyncNotifierProvider<ManagedAccounts, List<ManagedAccount>> {
  ManagedAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'managedAccountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$managedAccountsHash();

  @$internal
  @override
  ManagedAccounts create() => ManagedAccounts();
}

String _$managedAccountsHash() => r'c799d54e3cc70a2c61ec9c25a4fcf622306dc1a0';

abstract class _$ManagedAccounts extends $AsyncNotifier<List<ManagedAccount>> {
  FutureOr<List<ManagedAccount>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ManagedAccount>>, List<ManagedAccount>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ManagedAccount>>,
                List<ManagedAccount>
              >,
              AsyncValue<List<ManagedAccount>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 员工头像（地址带版本参数，换头像即换地址）。

@ProviderFor(staffAvatar)
final staffAvatarProvider = StaffAvatarFamily._();

/// 员工头像（地址带版本参数，换头像即换地址）。

final class StaffAvatarProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 员工头像（地址带版本参数，换头像即换地址）。
  StaffAvatarProvider._({
    required StaffAvatarFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'staffAvatarProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$staffAvatarHash();

  @override
  String toString() {
    return r'staffAvatarProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List> create(Ref ref) {
    final argument = this.argument as String;
    return staffAvatar(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is StaffAvatarProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$staffAvatarHash() => r'563662ad13ce57cd6cd8f7da8120ae5df11710da';

/// 员工头像（地址带版本参数，换头像即换地址）。

final class StaffAvatarFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List>, String> {
  StaffAvatarFamily._()
    : super(
        retry: null,
        name: r'staffAvatarProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 员工头像（地址带版本参数，换头像即换地址）。

  StaffAvatarProvider call(String url) =>
      StaffAvatarProvider._(argument: url, from: this);

  @override
  String toString() => r'staffAvatarProvider';
}
