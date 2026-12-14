// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_avatar_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
/// 「我的」、航班名单、账号管理共用。

@ProviderFor(staffAvatar)
final staffAvatarProvider = StaffAvatarFamily._();

/// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
/// 「我的」、航班名单、账号管理共用。

final class StaffAvatarProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
  /// 「我的」、航班名单、账号管理共用。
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

String _$staffAvatarHash() => r'c88fd6b81266c9dbe7a4bf3fb08f3f14773ee77c';

/// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
/// 「我的」、航班名单、账号管理共用。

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

  /// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
  /// 「我的」、航班名单、账号管理共用。

  StaffAvatarProvider call(String url) =>
      StaffAvatarProvider._(argument: url, from: this);

  @override
  String toString() => r'staffAvatarProvider';
}
