// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 应用路由器（v3）：登录态 + 底栏布局驱动重定向。
///
/// 两个来源任一变化都要重算 redirect：登录态决定"能不能进业务"，
/// 底栏布局决定"进来落在哪一格、哪些分支根可达"（员工改了底栏、
/// 会话刷新后权限变了，都会改变它）。
///
/// keepAlive 必需：autoDispose 会在无监听者时重建 GoRouter，导致导航栈丢失。

@ProviderFor(router)
final routerProvider = RouterProvider._();

/// 应用路由器（v3）：登录态 + 底栏布局驱动重定向。
///
/// 两个来源任一变化都要重算 redirect：登录态决定"能不能进业务"，
/// 底栏布局决定"进来落在哪一格、哪些分支根可达"（员工改了底栏、
/// 会话刷新后权限变了，都会改变它）。
///
/// keepAlive 必需：autoDispose 会在无监听者时重建 GoRouter，导致导航栈丢失。

final class RouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// 应用路由器（v3）：登录态 + 底栏布局驱动重定向。
  ///
  /// 两个来源任一变化都要重算 redirect：登录态决定"能不能进业务"，
  /// 底栏布局决定"进来落在哪一格、哪些分支根可达"（员工改了底栏、
  /// 会话刷新后权限变了，都会改变它）。
  ///
  /// keepAlive 必需：autoDispose 会在无监听者时重建 GoRouter，导致导航栈丢失。
  RouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'routerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$routerHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return router(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$routerHash() => r'cd94457ae15ca9ae59ebea965247076f36b537f9';
