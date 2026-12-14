import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/app/router/routes.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/index.dart";

/// 路由守卫：依据登录态与底栏布局集中处理重定向。
///
/// - 登录态未定（冷启动恢复中）→ 停在 splash。
/// - 未登录 → 只能待在登录页。
/// - 须先改密 → 只能待在强制改密页。
/// - 已登录：
///   - 底栏布局还没算出来 → splash（不然不知道落地在哪一格）；
///   - 在 splash / 登录 / 改密页 → 落地到底栏第一格；
///   - 打开了**不在底栏上**的分支根（深链接、底栏刚被改）→ 回落地格——
///     底栏之外的模块只能从「我的 · 其他业务」压栈进入；
///   - 「其他业务」打开了无权限 / 认不出的模块 → 回「我的」。
String? guardRedirect({
  required AsyncValue<AuthState> auth,
  required AsyncValue<DockLayout?> dock,
  required GoRouterState state,
}) {
  final path = state.uri.path;
  final onSplash = path == RoutePath.splash;

  if (auth.isLoading && !auth.hasValue) {
    return onSplash ? null : RoutePath.splash;
  }

  switch (auth.value) {
    case null || Unauthenticated():
      return path == RoutePath.login ? null : RoutePath.login;
    case PasswordChangeRequired():
      return path == RoutePath.passwordChange ? null : RoutePath.passwordChange;
    case Authenticated(:final session):
      final layout = dock.value;
      if (layout == null) return onSplash ? null : RoutePath.splash;
      final landing = RoutePath.module(layout.landing);

      if (onSplash ||
          path == RoutePath.login ||
          path == RoutePath.passwordChange) {
        return landing;
      }

      final segments = state.uri.pathSegments;
      final root = moduleFromPathSegment(
        segments.isEmpty ? null : segments.first,
      );
      if (root == null || !layout.modules.contains(root)) return landing;

      // `/profile/modules/<模块>/…`：「其他业务」打开的模块要有权限。
      // 认不出的段（拼错的深链接）同样回「我的」，不落到路由错误页。
      final opensModule =
          root == AppModule.profile &&
          segments.length > 2 &&
          segments[1] == RoutePath.profileModulesPrefix;
      if (opensModule) {
        final module = moduleFromPathSegment(segments[2]);
        if (module == null ||
            module == AppModule.profile ||
            !session.canOpen(module)) {
          return RoutePath.module(AppModule.profile);
        }
      }
      return null;
  }
}
