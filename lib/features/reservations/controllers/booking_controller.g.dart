// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。

@ProviderFor(BookingController)
final bookingControllerProvider = BookingControllerFamily._();

/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。
final class BookingControllerProvider
    extends $AsyncNotifierProvider<BookingController, BookingView> {
  /// 顾客详情（对齐 CC `RemoteBookingDetailView`）。
  BookingControllerProvider._({
    required BookingControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'bookingControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingControllerHash();

  @override
  String toString() {
    return r'bookingControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BookingController create() => BookingController();

  @override
  bool operator ==(Object other) {
    return other is BookingControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingControllerHash() => r'9f92fca3032e72bd2bf7760be98a190798f87a77';

/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。

final class BookingControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BookingController,
          AsyncValue<BookingView>,
          BookingView,
          FutureOr<BookingView>,
          String
        > {
  BookingControllerFamily._()
    : super(
        retry: null,
        name: r'bookingControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 顾客详情（对齐 CC `RemoteBookingDetailView`）。

  BookingControllerProvider call(String bookingId) =>
      BookingControllerProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'bookingControllerProvider';
}

/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。

abstract class _$BookingController extends $AsyncNotifier<BookingView> {
  late final _$args = ref.$arg as String;
  String get bookingId => _$args;

  FutureOr<BookingView> build(String bookingId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BookingView>, BookingView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BookingView>, BookingView>,
              AsyncValue<BookingView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 修改预约时可选的航线：今天起 7 天（对齐 CC）。

@ProviderFor(slotChoices)
final slotChoicesProvider = SlotChoicesProvider._();

/// 修改预约时可选的航线：今天起 7 天（对齐 CC）。

final class SlotChoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Slot>>,
          List<Slot>,
          FutureOr<List<Slot>>
        >
    with $FutureModifier<List<Slot>>, $FutureProvider<List<Slot>> {
  /// 修改预约时可选的航线：今天起 7 天（对齐 CC）。
  SlotChoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'slotChoicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$slotChoicesHash();

  @$internal
  @override
  $FutureProviderElement<List<Slot>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Slot>> create(Ref ref) {
    return slotChoices(ref);
  }
}

String _$slotChoicesHash() => r'c83996272be5d5744b431f1c8ac00a15c643a24d';

/// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）。

@ProviderFor(OverdueController)
final overdueControllerProvider = OverdueControllerProvider._();

/// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）。
final class OverdueControllerProvider
    extends $AsyncNotifierProvider<OverdueController, List<OverdueBooking>> {
  /// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）。
  OverdueControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overdueControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overdueControllerHash();

  @$internal
  @override
  OverdueController create() => OverdueController();
}

String _$overdueControllerHash() => r'45d6c27322f46d055837331cafbbd7788fa018ec';

/// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）。

abstract class _$OverdueController
    extends $AsyncNotifier<List<OverdueBooking>> {
  FutureOr<List<OverdueBooking>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<OverdueBooking>>, List<OverdueBooking>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<OverdueBooking>>,
                List<OverdueBooking>
              >,
              AsyncValue<List<OverdueBooking>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
