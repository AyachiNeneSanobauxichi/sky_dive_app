import "package:flutter/widgets.dart";
import "package:sky_dive/features/auth/index.dart";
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
  AppModule.profile => const ProfileScreen(),
  _ => ModulePendingView(module: module),
};
