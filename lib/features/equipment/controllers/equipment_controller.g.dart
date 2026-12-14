// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(equipmentRepository)
final equipmentRepositoryProvider = EquipmentRepositoryProvider._();

final class EquipmentRepositoryProvider
    extends
        $FunctionalProvider<
          EquipmentRepository,
          EquipmentRepository,
          EquipmentRepository
        >
    with $Provider<EquipmentRepository> {
  EquipmentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'equipmentRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$equipmentRepositoryHash();

  @$internal
  @override
  $ProviderElement<EquipmentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EquipmentRepository create(Ref ref) {
    return equipmentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EquipmentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EquipmentRepository>(value),
    );
  }
}

String _$equipmentRepositoryHash() =>
    r'2d583e88c338da9aec38cfc891bf198a310a93e6';

/// 主伞池（对齐 CC `ServiceMainParachutes`）。统计口径（修正模式）变化时自动重取。

@ProviderFor(MainPoolController)
final mainPoolControllerProvider = MainPoolControllerProvider._();

/// 主伞池（对齐 CC `ServiceMainParachutes`）。统计口径（修正模式）变化时自动重取。
final class MainPoolControllerProvider
    extends $AsyncNotifierProvider<MainPoolController, MainPoolState> {
  /// 主伞池（对齐 CC `ServiceMainParachutes`）。统计口径（修正模式）变化时自动重取。
  MainPoolControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mainPoolControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mainPoolControllerHash();

  @$internal
  @override
  MainPoolController create() => MainPoolController();
}

String _$mainPoolControllerHash() =>
    r'b1043fd9d31b7dc739a15a14cfdcc609e499ef93';

/// 主伞池（对齐 CC `ServiceMainParachutes`）。统计口径（修正模式）变化时自动重取。

abstract class _$MainPoolController extends $AsyncNotifier<MainPoolState> {
  FutureOr<MainPoolState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MainPoolState>, MainPoolState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MainPoolState>, MainPoolState>,
              AsyncValue<MainPoolState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(GearFilterController)
final gearFilterControllerProvider = GearFilterControllerProvider._();

final class GearFilterControllerProvider
    extends $NotifierProvider<GearFilterController, GearFilter> {
  GearFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gearFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gearFilterControllerHash();

  @$internal
  @override
  GearFilterController create() => GearFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GearFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GearFilter>(value),
    );
  }
}

String _$gearFilterControllerHash() =>
    r'be99ed261bfe0254202d5020fbe15085ddc6792b';

abstract class _$GearFilterController extends $Notifier<GearFilter> {
  GearFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<GearFilter, GearFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GearFilter, GearFilter>,
              GearFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）。

@ProviderFor(GearListController)
final gearListControllerProvider = GearListControllerProvider._();

/// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）。
final class GearListControllerProvider
    extends $AsyncNotifierProvider<GearListController, List<Gear>> {
  /// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）。
  GearListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gearListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gearListControllerHash();

  @$internal
  @override
  GearListController create() => GearListController();
}

String _$gearListControllerHash() =>
    r'cbb63d760ea8cd499f40bbe49531f6468ad21e79';

/// 伞具工程列表（对齐 CC `RemoteEquipmentEngineeringView`）。

abstract class _$GearListController extends $AsyncNotifier<List<Gear>> {
  FutureOr<List<Gear>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Gear>>, List<Gear>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Gear>>, List<Gear>>,
              AsyncValue<List<Gear>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(GearDetailController)
final gearDetailControllerProvider = GearDetailControllerFamily._();

final class GearDetailControllerProvider
    extends $AsyncNotifierProvider<GearDetailController, GearDetail> {
  GearDetailControllerProvider._({
    required GearDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'gearDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gearDetailControllerHash();

  @override
  String toString() {
    return r'gearDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  GearDetailController create() => GearDetailController();

  @override
  bool operator ==(Object other) {
    return other is GearDetailControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gearDetailControllerHash() =>
    r'c237db3ec1d114f566ac841b6a1956fab7df3ec6';

final class GearDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          GearDetailController,
          AsyncValue<GearDetail>,
          GearDetail,
          FutureOr<GearDetail>,
          String
        > {
  GearDetailControllerFamily._()
    : super(
        retry: null,
        name: r'gearDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GearDetailControllerProvider call(String equipmentId) =>
      GearDetailControllerProvider._(argument: equipmentId, from: this);

  @override
  String toString() => r'gearDetailControllerProvider';
}

abstract class _$GearDetailController extends $AsyncNotifier<GearDetail> {
  late final _$args = ref.$arg as String;
  String get equipmentId => _$args;

  FutureOr<GearDetail> build(String equipmentId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GearDetail>, GearDetail>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GearDetail>, GearDetail>,
              AsyncValue<GearDetail>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 伞具槽位文件（已核对大小与摘要）。

@ProviderFor(gearDocument)
final gearDocumentProvider = GearDocumentFamily._();

/// 伞具槽位文件（已核对大小与摘要）。

final class GearDocumentProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 伞具槽位文件（已核对大小与摘要）。
  GearDocumentProvider._({
    required GearDocumentFamily super.from,
    required (String, GearDocumentSlot, GearDocument) super.argument,
  }) : super(
         retry: null,
         name: r'gearDocumentProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gearDocumentHash();

  @override
  String toString() {
    return r'gearDocumentProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List> create(Ref ref) {
    final argument = this.argument as (String, GearDocumentSlot, GearDocument);
    return gearDocument(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is GearDocumentProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gearDocumentHash() => r'88f6670d9b8104a5a19b739196faf252ee89ea48';

/// 伞具槽位文件（已核对大小与摘要）。

final class GearDocumentFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Uint8List>,
          (String, GearDocumentSlot, GearDocument)
        > {
  GearDocumentFamily._()
    : super(
        retry: null,
        name: r'gearDocumentProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 伞具槽位文件（已核对大小与摘要）。

  GearDocumentProvider call(
    String equipmentId,
    GearDocumentSlot slot,
    GearDocument meta,
  ) => GearDocumentProvider._(argument: (equipmentId, slot, meta), from: this);

  @override
  String toString() => r'gearDocumentProvider';
}
