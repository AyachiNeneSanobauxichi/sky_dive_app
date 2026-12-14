// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slot_roster_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
///
/// 每次写成功都重读名单：分区与版本以服务端为准。

@ProviderFor(SlotRosterController)
final slotRosterControllerProvider = SlotRosterControllerFamily._();

/// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
///
/// 每次写成功都重读名单：分区与版本以服务端为准。
final class SlotRosterControllerProvider
    extends $AsyncNotifierProvider<SlotRosterController, List<BookingSummary>> {
  /// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
  ///
  /// 每次写成功都重读名单：分区与版本以服务端为准。
  SlotRosterControllerProvider._({
    required SlotRosterControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'slotRosterControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$slotRosterControllerHash();

  @override
  String toString() {
    return r'slotRosterControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SlotRosterController create() => SlotRosterController();

  @override
  bool operator ==(Object other) {
    return other is SlotRosterControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$slotRosterControllerHash() =>
    r'8b98bf14b43d4c6fa49b01fba654178b088f9037';

/// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
///
/// 每次写成功都重读名单：分区与版本以服务端为准。

final class SlotRosterControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          SlotRosterController,
          AsyncValue<List<BookingSummary>>,
          List<BookingSummary>,
          FutureOr<List<BookingSummary>>,
          int
        > {
  SlotRosterControllerFamily._()
    : super(
        retry: null,
        name: r'slotRosterControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
  ///
  /// 每次写成功都重读名单：分区与版本以服务端为准。

  SlotRosterControllerProvider call(int loadId) =>
      SlotRosterControllerProvider._(argument: loadId, from: this);

  @override
  String toString() => r'slotRosterControllerProvider';
}

/// 一条航线的顾客名单（顾客区 + 待联系区，对齐 CC `RemoteSlotRosterView`）。
///
/// 每次写成功都重读名单：分区与版本以服务端为准。

abstract class _$SlotRosterController
    extends $AsyncNotifier<List<BookingSummary>> {
  late final _$args = ref.$arg as int;
  int get loadId => _$args;

  FutureOr<List<BookingSummary>> build(int loadId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<BookingSummary>>, List<BookingSummary>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<BookingSummary>>,
                List<BookingSummary>
              >,
              AsyncValue<List<BookingSummary>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 航线删除预览（滑动删除后进入确认页）。

@ProviderFor(slotDeletionPreview)
final slotDeletionPreviewProvider = SlotDeletionPreviewFamily._();

/// 航线删除预览（滑动删除后进入确认页）。

final class SlotDeletionPreviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<SlotDeletionPreview>,
          SlotDeletionPreview,
          FutureOr<SlotDeletionPreview>
        >
    with
        $FutureModifier<SlotDeletionPreview>,
        $FutureProvider<SlotDeletionPreview> {
  /// 航线删除预览（滑动删除后进入确认页）。
  SlotDeletionPreviewProvider._({
    required SlotDeletionPreviewFamily super.from,
    required (int, DeletionMode) super.argument,
  }) : super(
         retry: null,
         name: r'slotDeletionPreviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$slotDeletionPreviewHash();

  @override
  String toString() {
    return r'slotDeletionPreviewProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<SlotDeletionPreview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SlotDeletionPreview> create(Ref ref) {
    final argument = this.argument as (int, DeletionMode);
    return slotDeletionPreview(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is SlotDeletionPreviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$slotDeletionPreviewHash() =>
    r'bcb579bfd91427ba9c9cf94a69d6b28bbbf84ea7';

/// 航线删除预览（滑动删除后进入确认页）。

final class SlotDeletionPreviewFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<SlotDeletionPreview>,
          (int, DeletionMode)
        > {
  SlotDeletionPreviewFamily._()
    : super(
        retry: null,
        name: r'slotDeletionPreviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 航线删除预览（滑动删除后进入确认页）。

  SlotDeletionPreviewProvider call(int loadId, DeletionMode mode) =>
      SlotDeletionPreviewProvider._(argument: (loadId, mode), from: this);

  @override
  String toString() => r'slotDeletionPreviewProvider';
}
