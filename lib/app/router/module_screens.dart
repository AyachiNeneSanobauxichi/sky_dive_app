import "package:flutter/widgets.dart";
import "package:go_router/go_router.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/features/overview/index.dart";
import "package:sky_dive/features/profile/index.dart";

/// 模块 → 页面。
///
/// 放在路由层而不是 home：home 若直接引用各业务 feature 的页面，
/// 而业务页面（如「我的」）又要引用 home 的底栏布局，就成了循环依赖。
/// 路由层本来就要认识所有页面，由它来分派最自然。
///
/// 还没迁移的模块先给 [ModulePendingView]；迁移一个就在这里换掉一行。
Widget moduleScreen(AppModule module) => switch (module) {
  AppModule.overview => const OverviewScreen(),
  AppModule.flights => const FlightsScreen(),
  AppModule.profile => const ProfileScreen(),
  _ => ModulePendingView(module: module),
};

/// 模块自己的子页面（相对路由）。同一份同时挂在底栏分支根与「其他业务」下，
/// 页面内用 `context.childLocation` 相对跳转，所以不必关心自己从哪里进来。
List<RouteBase> moduleChildRoutes(AppModule module) => switch (module) {
  AppModule.flights => _flightRoutes,
  _ => const <RouteBase>[],
};

/// 航班：新建 / 名单（下挂修改与准备池）。`new` 必须排在 `:flightId` 前面。
final List<RouteBase> _flightRoutes = <RouteBase>[
  GoRoute(
    path: RoutePath.flightNewSegment,
    builder: (context, state) => const FlightEditorScreen(),
  ),
  GoRoute(
    path: RoutePath.flightSegment,
    builder: (context, state) => FlightRosterScreen(
      flightId: state.pathParameters[RouteParam.flightId]!,
    ),
    routes: <RouteBase>[
      GoRoute(
        path: RoutePath.flightEditSegment,
        builder: (context, state) => FlightEditorScreen(
          flightId: state.pathParameters[RouteParam.flightId],
        ),
      ),
      GoRoute(
        path: RoutePath.flightPoolSegment,
        builder: (context, state) => FlightPoolScreen(
          flightId: state.pathParameters[RouteParam.flightId]!,
        ),
      ),
    ],
  ),
];
