// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operator_mode_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 本人的统计口径与管理模式。换账号自动重取；未登录为 null。
///
/// keepAlive：多个业务页的删除动作都要同步读它，每次进页面都等一个请求太慢。
/// 各业务页在下拉刷新时调 [refresh]（对齐 CC 每次 reload 先 `refreshStatisticsMode`），
/// 别处改了模式也能在下一次刷新时跟上。

@ProviderFor(OperatorModeController)
final operatorModeControllerProvider = OperatorModeControllerProvider._();

/// 本人的统计口径与管理模式。换账号自动重取；未登录为 null。
///
/// keepAlive：多个业务页的删除动作都要同步读它，每次进页面都等一个请求太慢。
/// 各业务页在下拉刷新时调 [refresh]（对齐 CC 每次 reload 先 `refreshStatisticsMode`），
/// 别处改了模式也能在下一次刷新时跟上。
final class OperatorModeControllerProvider
    extends $AsyncNotifierProvider<OperatorModeController, OperatorMode?> {
  /// 本人的统计口径与管理模式。换账号自动重取；未登录为 null。
  ///
  /// keepAlive：多个业务页的删除动作都要同步读它，每次进页面都等一个请求太慢。
  /// 各业务页在下拉刷新时调 [refresh]（对齐 CC 每次 reload 先 `refreshStatisticsMode`），
  /// 别处改了模式也能在下一次刷新时跟上。
  OperatorModeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'operatorModeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$operatorModeControllerHash();

  @$internal
  @override
  OperatorModeController create() => OperatorModeController();
}

String _$operatorModeControllerHash() =>
    r'b27a17d67e85ae18c8193bbad7ba4fd811cacbee';

/// 本人的统计口径与管理模式。换账号自动重取；未登录为 null。
///
/// keepAlive：多个业务页的删除动作都要同步读它，每次进页面都等一个请求太慢。
/// 各业务页在下拉刷新时调 [refresh]（对齐 CC 每次 reload 先 `refreshStatisticsMode`），
/// 别处改了模式也能在下一次刷新时跟上。

abstract class _$OperatorModeController extends $AsyncNotifier<OperatorMode?> {
  FutureOr<OperatorMode?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OperatorMode?>, OperatorMode?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OperatorMode?>, OperatorMode?>,
              AsyncValue<OperatorMode?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。

@ProviderFor(deletionOptions)
final deletionOptionsProvider = DeletionOptionsFamily._();

/// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。

final class DeletionOptionsProvider
    extends
        $FunctionalProvider<DeletionOptions, DeletionOptions, DeletionOptions>
    with $Provider<DeletionOptions> {
  /// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。
  DeletionOptionsProvider._({
    required DeletionOptionsFamily super.from,
    required ({DeletionScope scope, bool enabled}) super.argument,
  }) : super(
         retry: null,
         name: r'deletionOptionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deletionOptionsHash();

  @override
  String toString() {
    return r'deletionOptionsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<DeletionOptions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeletionOptions create(Ref ref) {
    final argument = this.argument as ({DeletionScope scope, bool enabled});
    return deletionOptions(
      ref,
      scope: argument.scope,
      enabled: argument.enabled,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeletionOptions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeletionOptions>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DeletionOptionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deletionOptionsHash() => r'35131c8aa453e87c633453b41f1052c06f36a2b3';

/// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。

final class DeletionOptionsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          DeletionOptions,
          ({DeletionScope scope, bool enabled})
        > {
  DeletionOptionsFamily._()
    : super(
        retry: null,
        name: r'deletionOptionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 某个范围上当前可用的删除方式。模式未加载或失败时不给任何删除。

  DeletionOptionsProvider call({
    required DeletionScope scope,
    required bool enabled,
  }) => DeletionOptionsProvider._(
    argument: (scope: scope, enabled: enabled),
    from: this,
  );

  @override
  String toString() => r'deletionOptionsProvider';
}
