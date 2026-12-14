import "package:go_router/go_router.dart";
import "package:sky_dive/app/router/module_screens.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/app/splash_screen.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/features/profile/index.dart";

/// 业务外壳的分支：每个可导航模块一个，顺序即 [AppModule.navigable]。
///
/// 为什么给**所有**模块都注册分支、而不是只注册底栏上那几个：底栏是员工可改的，
/// 路由表却是启动时定死的。全量注册后，改底栏只是换"显示哪几个分支"，
/// 不必重建路由器（重建会丢掉所有分支的返回栈）。没被访问过的分支不会构建，
/// 不在底栏上的分支根由守卫挡住（见 `route_guard.dart`）。
final List<AppModule> shellModules = AppModule.navigable;

/// 应用路由表：所有页面在此声明式注册。
final List<RouteBase> appRoutes = <RouteBase>[
  GoRoute(
    name: RouteName.splash,
    path: RoutePath.splash,
    builder: (context, state) => const SplashScreen(),
  ),
  GoRoute(
    name: RouteName.login,
    path: RoutePath.login,
    builder: (context, state) => const LoginScreen(),
  ),
  // 首次登录强制改密：顶层路由，改完之前看不到任何业务（也就没有底栏）。
  GoRoute(
    name: RouteName.passwordChange,
    path: RoutePath.passwordChange,
    builder: (context, state) => const PasswordChangeScreen(mandatory: true),
  ),
  // 业务外壳：StatefulShellRoute 默认构造 + 自绘容器 [HomeBranchStack]，
  // 每个模块一个独立 Navigator（返回栈互不干扰）、访问过的分支常驻挂载
  // （滚动位置与筛选条件不丢），切换时交叉淡入。
  StatefulShellRoute(
    builder: (context, state, navigationShell) => HomeShell(
      navigationShell: navigationShell,
      branchModules: shellModules,
    ),
    navigatorContainerBuilder: (context, navigationShell, children) =>
        HomeBranchStack(
          currentIndex: navigationShell.currentIndex,
          children: children,
        ),
    branches: <StatefulShellBranch>[
      for (final module in shellModules)
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              name: RouteName.module(module),
              path: RoutePath.module(module),
              builder: (context, state) =>
                  ModuleGate(module: module, child: moduleScreen(module)),
              routes: module == AppModule.profile
                  ? _profileRoutes
                  : moduleChildRoutes(module),
            ),
          ],
        ),
    ],
  ),
];

/// 「我的」下的子页面。挂在 profile 分支里：底栏保持可见，返回回到「我的」。
///
/// 「其他业务」里的每个模块各一条静态路由，并挂上该模块自己的子页面——
/// 和底栏分支下挂的是同一份（[moduleChildRoutes]），两处进入的体验一致。
final List<RouteBase> _profileRoutes = <RouteBase>[
  for (final module in shellModules)
    if (module != AppModule.profile)
      GoRoute(
        name: RouteName.profileModule(module),
        path: RoutePath.profileModuleSegment(module),
        builder: (context, state) =>
            ModulePage(module: module, child: moduleScreen(module)),
        routes: moduleChildRoutes(module),
      ),
  GoRoute(
    name: RouteName.dockSettings,
    path: RoutePath.dockSettingsSegment,
    builder: (context, state) => const DockSettingsScreen(),
  ),
  GoRoute(
    name: RouteName.profileEdit,
    path: RoutePath.profileEditSegment,
    builder: (context, state) => const ProfileEditScreen(),
  ),
  GoRoute(
    name: RouteName.profilePassword,
    path: RoutePath.profilePasswordSegment,
    builder: (context, state) => const PasswordChangeScreen(),
  ),
];

/// 路径段 → 可导航模块；认不出返回 null。
AppModule? moduleFromPathSegment(String? segment) {
  for (final module in shellModules) {
    if (module.pathSegment == segment) return module;
  }
  return null;
}
