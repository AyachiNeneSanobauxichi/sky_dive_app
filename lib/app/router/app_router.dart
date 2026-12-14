import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/app/router/route_guard.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/app/router/routes.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

part "app_router.g.dart";

/// 应用路由器（v3）：登录态 + 底栏布局驱动重定向。
///
/// 两个来源任一变化都要重算 redirect：登录态决定"能不能进业务"，
/// 底栏布局决定"进来落在哪一格、哪些分支根可达"（员工改了底栏、
/// 会话刷新后权限变了，都会改变它）。
///
/// keepAlive 必需：autoDispose 会在无监听者时重建 GoRouter，导致导航栈丢失。
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  // ValueNotifier 作 refreshListenable：任一来源变化就自增，驱动 redirect 重跑。
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(authControllerProvider, (_, _) => refresh.value++)
    ..listen(dockControllerProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: RoutePath.splash,
    routes: appRoutes,
    refreshListenable: refresh,
    redirect: (context, state) => guardRedirect(
      auth: ref.read(authControllerProvider),
      dock: ref.read(dockControllerProvider),
      state: state,
    ),
    errorBuilder: (context, state) => const _RouteErrorScreen(),
  );
}

/// 未知路由的兜底页面。
class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(body: Center(child: Text(l10n.routeNotFound)));
  }
}
