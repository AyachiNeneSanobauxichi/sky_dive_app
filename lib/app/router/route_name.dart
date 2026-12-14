import "package:sky_dive/features/auth/domain/app_module.dart";

/// 路由名与路径常量：跳转只用这里的常量，禁止裸字符串。
///
/// - [RouteName]：`goNamed` / `pushNamed` 用的路由名。
/// - [RoutePath]：`GoRoute.path` 与深链接用的路径。
abstract final class RouteName {
  static const splash = "splash";
  static const login = "login";

  /// 首次登录强制改密（顶层路由，不在业务外壳里：改完之前不能进任何业务）。
  static const passwordChange = "passwordChange";

  /// 模块分支根。每个可导航模块一个，名字由模块派生，见 [RoutePath.module]。
  static String module(AppModule module) => "module.${module.code}";

  /// 「我的 · 其他业务」里压栈打开的模块。每个模块一条静态路由（见
  /// [RoutePath.profileModuleSegment]），名字同样由模块派生。
  static String profileModule(AppModule module) =>
      "profileModule.${module.code}";

  /// 「我的」下的子页面：挂在 profile 分支里，保留底栏与该分支的独立返回栈。
  static const dockSettings = "dockSettings";
  static const profileEdit = "profileEdit";
  static const profilePassword = "profilePassword";
}

abstract final class RoutePath {
  /// 启动占位页，作为 initialLocation：登录态 / 底栏布局未定时停留于此。
  static const splash = "/";

  static const login = "/login";

  static const passwordChange = "/password-change";

  /// 模块分支根路径（`/flights`、`/pending-items` …）。
  static String module(AppModule module) => "/${module.pathSegment}";

  /// 「我的」子路由的**相对**路径段。完整深链接：
  /// `/profile/modules/<模块>`、`/profile/dock`、`/profile/edit`、`/profile/password`。
  ///
  /// 模块用静态段而不是 `:module` 参数：模块自己的子页面（如航班名单）要同时挂在
  /// 底栏分支和「其他业务」两处，静态路由才能给每个模块挂各自的子路由。
  static String profileModuleSegment(AppModule module) =>
      "$profileModulesPrefix/${module.pathSegment}";
  static const profileModulesPrefix = "modules";
  static const dockSettingsSegment = "dock";
  static const profileEditSegment = "edit";
  static const profilePasswordSegment = "password";

  // —— 航班模块的子路由（相对段，挂在 `/flights` 与 `/profile/modules/flights` 下）——

  /// 新建航班：`…/new`。
  static const flightNewSegment = "new";

  /// 航班名单：`…/:flightId`。
  static const flightSegment = ":${RouteParam.flightId}";

  /// 修改航班：`…/:flightId/edit`。
  static const flightEditSegment = "edit";

  /// 准备池（往名单加人）：`…/:flightId/pool`。
  static const flightPoolSegment = "pool";
}

/// 路径参数名。和路径常量一样集中定义，避免声明方与解析方各写一个字符串写错。
abstract final class RouteParam {
  static const flightId = "flightId";
}
