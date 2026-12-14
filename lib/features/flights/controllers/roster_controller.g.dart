// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
/// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
/// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。

@ProviderFor(RosterController)
final rosterControllerProvider = RosterControllerFamily._();

/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
/// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
/// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。
final class RosterControllerProvider
    extends $AsyncNotifierProvider<RosterController, RosterView> {
  /// 航班名单（对齐 CC `RemoteFlightRosterView`）。
  ///
  /// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
  /// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
  /// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。
  RosterControllerProvider._({
    required RosterControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'rosterControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rosterControllerHash();

  @override
  String toString() {
    return r'rosterControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RosterController create() => RosterController();

  @override
  bool operator ==(Object other) {
    return other is RosterControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rosterControllerHash() => r'1e6ec556d4fddb882b1ccc119d5601723f668ce2';

/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
/// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
/// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。

final class RosterControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RosterController,
          AsyncValue<RosterView>,
          RosterView,
          FutureOr<RosterView>,
          String
        > {
  RosterControllerFamily._()
    : super(
        retry: null,
        name: r'rosterControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 航班名单（对齐 CC `RemoteFlightRosterView`）。
  ///
  /// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
  /// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
  /// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。

  RosterControllerProvider call(String flightId) =>
      RosterControllerProvider._(argument: flightId, from: this);

  @override
  String toString() => r'rosterControllerProvider';
}

/// 航班名单（对齐 CC `RemoteFlightRosterView`）。
///
/// 每个写操作都用服务端返回的整份名单替换本地状态——名单的人数、载重、
/// 起飞条件都由服务端裁决，客户端不自己推算。写失败时重新拉一次再抛错，
/// 保证界面显示的是服务端的真实状态（对齐 CC `markExecution` 的失败处理）。

abstract class _$RosterController extends $AsyncNotifier<RosterView> {
  late final _$args = ref.$arg as String;
  String get flightId => _$args;

  FutureOr<RosterView> build(String flightId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<RosterView>, RosterView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RosterView>, RosterView>,
              AsyncValue<RosterView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。

@ProviderFor(flightPool)
final flightPoolProvider = FlightPoolFamily._();

/// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。

final class FlightPoolProvider
    extends
        $FunctionalProvider<
          AsyncValue<FlightPool>,
          FlightPool,
          FutureOr<FlightPool>
        >
    with $FutureModifier<FlightPool>, $FutureProvider<FlightPool> {
  /// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。
  FlightPoolProvider._({
    required FlightPoolFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'flightPoolProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$flightPoolHash();

  @override
  String toString() {
    return r'flightPoolProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<FlightPool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<FlightPool> create(Ref ref) {
    final argument = this.argument as String;
    return flightPool(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FlightPoolProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$flightPoolHash() => r'b0b4329e945a6168d1186e9985320e5953ee1b8a';

/// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。

final class FlightPoolFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<FlightPool>, String> {
  FlightPoolFamily._()
    : super(
        retry: null,
        name: r'flightPoolProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 准备池（加人页）：当天可上航班的顾客 / 会员 + 员工。

  FlightPoolProvider call(String flightId) =>
      FlightPoolProvider._(argument: flightId, from: this);

  @override
  String toString() => r'flightPoolProvider';
}
