// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservations_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reservationsRepository)
final reservationsRepositoryProvider = ReservationsRepositoryProvider._();

final class ReservationsRepositoryProvider
    extends
        $FunctionalProvider<
          ReservationsRepository,
          ReservationsRepository,
          ReservationsRepository
        >
    with $Provider<ReservationsRepository> {
  ReservationsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reservationsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reservationsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReservationsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReservationsRepository create(Ref ref) {
    return reservationsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReservationsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReservationsRepository>(value),
    );
  }
}

String _$reservationsRepositoryHash() =>
    r'3e98028fed212a0f34ef6acd669c5f23a7059a7b';

@ProviderFor(ReservationFilterController)
final reservationFilterControllerProvider =
    ReservationFilterControllerProvider._();

final class ReservationFilterControllerProvider
    extends $NotifierProvider<ReservationFilterController, ReservationFilter> {
  ReservationFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reservationFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reservationFilterControllerHash();

  @$internal
  @override
  ReservationFilterController create() => ReservationFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReservationFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReservationFilter>(value),
    );
  }
}

String _$reservationFilterControllerHash() =>
    r'c00531bff482f63a050577b62d9f48d94ca29c61';

abstract class _$ReservationFilterController
    extends $Notifier<ReservationFilter> {
  ReservationFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ReservationFilter, ReservationFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReservationFilter, ReservationFilter>,
              ReservationFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 预约看板数据。日期 / 搜索词 / 地点 / 统计口径变化时重取；开放 / 关闭是本地过滤。

@ProviderFor(ReservationBoardController)
final reservationBoardControllerProvider =
    ReservationBoardControllerProvider._();

/// 预约看板数据。日期 / 搜索词 / 地点 / 统计口径变化时重取；开放 / 关闭是本地过滤。
final class ReservationBoardControllerProvider
    extends
        $AsyncNotifierProvider<ReservationBoardController, ReservationBoard> {
  /// 预约看板数据。日期 / 搜索词 / 地点 / 统计口径变化时重取；开放 / 关闭是本地过滤。
  ReservationBoardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reservationBoardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reservationBoardControllerHash();

  @$internal
  @override
  ReservationBoardController create() => ReservationBoardController();
}

String _$reservationBoardControllerHash() =>
    r'4114e1ba29fb63ece178929079ce8972769bd5fa';

/// 预约看板数据。日期 / 搜索词 / 地点 / 统计口径变化时重取；开放 / 关闭是本地过滤。

abstract class _$ReservationBoardController
    extends $AsyncNotifier<ReservationBoard> {
  FutureOr<ReservationBoard> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ReservationBoard>, ReservationBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReservationBoard>, ReservationBoard>,
              AsyncValue<ReservationBoard>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 按 loadId 在看板里找航线（编辑页 / 名单页用）。

@ProviderFor(slotByLoadId)
final slotByLoadIdProvider = SlotByLoadIdFamily._();

/// 按 loadId 在看板里找航线（编辑页 / 名单页用）。

final class SlotByLoadIdProvider
    extends $FunctionalProvider<Slot?, Slot?, Slot?>
    with $Provider<Slot?> {
  /// 按 loadId 在看板里找航线（编辑页 / 名单页用）。
  SlotByLoadIdProvider._({
    required SlotByLoadIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'slotByLoadIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$slotByLoadIdHash();

  @override
  String toString() {
    return r'slotByLoadIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Slot?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Slot? create(Ref ref) {
    final argument = this.argument as int;
    return slotByLoadId(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Slot? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Slot?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SlotByLoadIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$slotByLoadIdHash() => r'86b935a5237fa2771922f78e59c7a6ce94751e4d';

/// 按 loadId 在看板里找航线（编辑页 / 名单页用）。

final class SlotByLoadIdFamily extends $Family
    with $FunctionalFamilyOverride<Slot?, int> {
  SlotByLoadIdFamily._()
    : super(
        retry: null,
        name: r'slotByLoadIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 按 loadId 在看板里找航线（编辑页 / 名单页用）。

  SlotByLoadIdProvider call(int loadId) =>
      SlotByLoadIdProvider._(argument: loadId, from: this);

  @override
  String toString() => r'slotByLoadIdProvider';
}
