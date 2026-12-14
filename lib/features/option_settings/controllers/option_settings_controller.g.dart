// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'option_settings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(optionSettingsRepository)
final optionSettingsRepositoryProvider = OptionSettingsRepositoryProvider._();

final class OptionSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          OptionSettingsRepository,
          OptionSettingsRepository,
          OptionSettingsRepository
        >
    with $Provider<OptionSettingsRepository> {
  OptionSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'optionSettingsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$optionSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<OptionSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OptionSettingsRepository create(Ref ref) {
    return optionSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OptionSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OptionSettingsRepository>(value),
    );
  }
}

String _$optionSettingsRepositoryHash() =>
    r'7d22963ace3c070b514d02976fa0f478cb278cdc';

/// 跳伞地点 / 机型列表。

@ProviderFor(ManagedOptions)
final managedOptionsProvider = ManagedOptionsFamily._();

/// 跳伞地点 / 机型列表。
final class ManagedOptionsProvider
    extends $AsyncNotifierProvider<ManagedOptions, List<ManagedOption>> {
  /// 跳伞地点 / 机型列表。
  ManagedOptionsProvider._({
    required ManagedOptionsFamily super.from,
    required OptionKind super.argument,
  }) : super(
         retry: null,
         name: r'managedOptionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$managedOptionsHash();

  @override
  String toString() {
    return r'managedOptionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ManagedOptions create() => ManagedOptions();

  @override
  bool operator ==(Object other) {
    return other is ManagedOptionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$managedOptionsHash() => r'4667e924bdcca209f443e04351313257c4c14dc9';

/// 跳伞地点 / 机型列表。

final class ManagedOptionsFamily extends $Family
    with
        $ClassFamilyOverride<
          ManagedOptions,
          AsyncValue<List<ManagedOption>>,
          List<ManagedOption>,
          FutureOr<List<ManagedOption>>,
          OptionKind
        > {
  ManagedOptionsFamily._()
    : super(
        retry: null,
        name: r'managedOptionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 跳伞地点 / 机型列表。

  ManagedOptionsProvider call(OptionKind kind) =>
      ManagedOptionsProvider._(argument: kind, from: this);

  @override
  String toString() => r'managedOptionsProvider';
}

/// 跳伞地点 / 机型列表。

abstract class _$ManagedOptions extends $AsyncNotifier<List<ManagedOption>> {
  late final _$args = ref.$arg as OptionKind;
  OptionKind get kind => _$args;

  FutureOr<List<ManagedOption>> build(OptionKind kind);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ManagedOption>>, List<ManagedOption>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ManagedOption>>, List<ManagedOption>>,
              AsyncValue<List<ManagedOption>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。

@ProviderFor(optionPhoto)
final optionPhotoProvider = OptionPhotoFamily._();

/// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。

final class OptionPhotoProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。
  OptionPhotoProvider._({
    required OptionPhotoFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'optionPhotoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$optionPhotoHash();

  @override
  String toString() {
    return r'optionPhotoProvider'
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
    return optionPhoto(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OptionPhotoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$optionPhotoHash() => r'84adde406e5ec534b2bd80bafdae4782e85197f0';

/// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。

final class OptionPhotoFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List>, String> {
  OptionPhotoFamily._()
    : super(
        retry: null,
        name: r'optionPhotoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 地点照片（地址带版本参数，换照片即换地址，可放心缓存）。

  OptionPhotoProvider call(String url) =>
      OptionPhotoProvider._(argument: url, from: this);

  @override
  String toString() => r'optionPhotoProvider';
}

@ProviderFor(ManagedProducts)
final managedProductsProvider = ManagedProductsProvider._();

final class ManagedProductsProvider
    extends $AsyncNotifierProvider<ManagedProducts, List<ManagedProduct>> {
  ManagedProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'managedProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$managedProductsHash();

  @$internal
  @override
  ManagedProducts create() => ManagedProducts();
}

String _$managedProductsHash() => r'aa79168e53a115ce0d6855809798a538ae93a93f';

abstract class _$ManagedProducts extends $AsyncNotifier<List<ManagedProduct>> {
  FutureOr<List<ManagedProduct>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ManagedProduct>>, List<ManagedProduct>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ManagedProduct>>,
                List<ManagedProduct>
              >,
              AsyncValue<List<ManagedProduct>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。

@ProviderFor(DocumentPublications)
final documentPublicationsProvider = DocumentPublicationsFamily._();

/// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。
final class DocumentPublicationsProvider
    extends $AsyncNotifierProvider<DocumentPublications, DocumentPublication> {
  /// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。
  DocumentPublicationsProvider._({
    required DocumentPublicationsFamily super.from,
    required DocumentLocale super.argument,
  }) : super(
         retry: null,
         name: r'documentPublicationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$documentPublicationsHash();

  @override
  String toString() {
    return r'documentPublicationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DocumentPublications create() => DocumentPublications();

  @override
  bool operator ==(Object other) {
    return other is DocumentPublicationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$documentPublicationsHash() =>
    r'78d508d0d067089fcf2fd9dc3516118c129d514d';

/// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。

final class DocumentPublicationsFamily extends $Family
    with
        $ClassFamilyOverride<
          DocumentPublications,
          AsyncValue<DocumentPublication>,
          DocumentPublication,
          FutureOr<DocumentPublication>,
          DocumentLocale
        > {
  DocumentPublicationsFamily._()
    : super(
        retry: null,
        name: r'documentPublicationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。

  DocumentPublicationsProvider call(DocumentLocale locale) =>
      DocumentPublicationsProvider._(argument: locale, from: this);

  @override
  String toString() => r'documentPublicationsProvider';
}

/// 某语言当前发布的现场文书；发布成功后直接换成服务端返回的新版本。

abstract class _$DocumentPublications
    extends $AsyncNotifier<DocumentPublication> {
  late final _$args = ref.$arg as DocumentLocale;
  DocumentLocale get locale => _$args;

  FutureOr<DocumentPublication> build(DocumentLocale locale);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<DocumentPublication>, DocumentPublication>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DocumentPublication>, DocumentPublication>,
              AsyncValue<DocumentPublication>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 身份设置：身份列表就是会话规则里的 `staffIdentities`，改完刷新会话即可。

@ProviderFor(IdentitySettings)
final identitySettingsProvider = IdentitySettingsProvider._();

/// 身份设置：身份列表就是会话规则里的 `staffIdentities`，改完刷新会话即可。
final class IdentitySettingsProvider
    extends $NotifierProvider<IdentitySettings, void> {
  /// 身份设置：身份列表就是会话规则里的 `staffIdentities`，改完刷新会话即可。
  IdentitySettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'identitySettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$identitySettingsHash();

  @$internal
  @override
  IdentitySettings create() => IdentitySettings();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$identitySettingsHash() => r'f3ff850670a1e9add132601b97adc963313ab01a';

/// 身份设置：身份列表就是会话规则里的 `staffIdentities`，改完刷新会话即可。

abstract class _$IdentitySettings extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
