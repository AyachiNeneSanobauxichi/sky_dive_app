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

  /// 「我的」下的子页面：挂在 profile 分支里，保留底栏与该分支的独立返回栈。
  static const profileModule = "profileModule";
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
  /// `/profile/modules/:module`、`/profile/dock`、`/profile/edit`、`/profile/password`。
  static const profileModuleSegment = "modules/:${RouteParam.module}";
  static const dockSettingsSegment = "dock";
  static const profileEditSegment = "edit";
  static const profilePasswordSegment = "password";
}

/// 路径参数名。和路径常量一样集中定义，避免声明方与解析方各写一个字符串写错。
abstract final class RouteParam {
  /// 「其他业务」里打开的模块（值为 [AppModule.pathSegment]）。
  static const module = "module";
}
