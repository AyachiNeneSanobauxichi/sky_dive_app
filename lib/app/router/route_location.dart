import "package:flutter/widgets.dart";
import "package:go_router/go_router.dart";

/// 相对当前页面的跳转位置。
///
/// 模块页面既可能是底栏分支根（`/flights`），也可能是从「其他业务」压栈打开的
/// （`/profile/modules/flights`）。同一套页面要在两处都能往下走，
/// 所以子页面位置一律从"当前页面所在路由的完整位置"拼出来，而不是写死绝对路径。
extension RouteLocation on BuildContext {
  /// 当前页面路由的位置后接 [segments]，如 `/flights` + `abc` → `/flights/abc`。
  String childLocation(List<String> segments) {
    final base = GoRouterState.of(this).matchedLocation;
    final trimmed = base.endsWith("/")
        ? base.substring(0, base.length - 1)
        : base;
    return <String>[trimmed, ...segments.map(Uri.encodeComponent)].join("/");
  }
}
