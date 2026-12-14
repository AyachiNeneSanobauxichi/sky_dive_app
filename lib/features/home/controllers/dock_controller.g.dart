// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 当前账号的底栏布局。未登录时为 null。
///
/// 按账号分别保存在本机（换账号登录各用各的底栏，与 CC 一致）；
/// 每次会话变化（登录、刷新到新权限）都会用最新权限重新过滤一遍。
///
/// keepAlive：路由守卫同步读它来决定登录后落地在哪一格。

@ProviderFor(DockController)
final dockControllerProvider = DockControllerProvider._();

/// 当前账号的底栏布局。未登录时为 null。
///
/// 按账号分别保存在本机（换账号登录各用各的底栏，与 CC 一致）；
/// 每次会话变化（登录、刷新到新权限）都会用最新权限重新过滤一遍。
///
/// keepAlive：路由守卫同步读它来决定登录后落地在哪一格。
final class DockControllerProvider
    extends $AsyncNotifierProvider<DockController, DockLayout?> {
  /// 当前账号的底栏布局。未登录时为 null。
  ///
  /// 按账号分别保存在本机（换账号登录各用各的底栏，与 CC 一致）；
  /// 每次会话变化（登录、刷新到新权限）都会用最新权限重新过滤一遍。
  ///
  /// keepAlive：路由守卫同步读它来决定登录后落地在哪一格。
  DockControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockControllerHash();

  @$internal
  @override
  DockController create() => DockController();
}

String _$dockControllerHash() => r'4959cc3fbf8dc63714e926f2b1d5fce25f4892cf';

/// 当前账号的底栏布局。未登录时为 null。
///
/// 按账号分别保存在本机（换账号登录各用各的底栏，与 CC 一致）；
/// 每次会话变化（登录、刷新到新权限）都会用最新权限重新过滤一遍。
///
/// keepAlive：路由守卫同步读它来决定登录后落地在哪一格。

abstract class _$DockController extends $AsyncNotifier<DockLayout?> {
  FutureOr<DockLayout?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DockLayout?>, DockLayout?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DockLayout?>, DockLayout?>,
              AsyncValue<DockLayout?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
