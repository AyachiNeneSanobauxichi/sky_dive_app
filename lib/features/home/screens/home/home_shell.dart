import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/controllers/index.dart";
import "package:sky_dive/features/home/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 业务外壳：天空背景 + 模块分支容器 + 按员工底栏布局动态生成的底部导航条。
///
/// ## 分支与底栏是两套下标
/// 路由为**每个可导航模块**都注册了一个分支（[branchModules]），底栏只显示其中
/// 最多 5 个（[DockController]）。这样员工改底栏不需要重建路由表；
/// 这里负责两套下标之间的换算。
///
/// ## 回到前台时刷新会话
/// 权限是服务端在管理端随时可改的；员工把 app 挂在后台一下午，回来时
/// 应该看到的是**现在**的权限（对齐 CC 的 scenePhase 刷新）。
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({
    super.key,
    required this.navigationShell,
    required this.branchModules,
  });

  final StatefulNavigationShell navigationShell;

  /// 分支下标 → 模块。必须与路由表注册分支的顺序一致。
  final List<AppModule> branchModules;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell>
    with WidgetsBindingObserver {
  /// 上次回前台刷新的时间。频繁切 app（复制粘贴一个号码）不必每次都打接口。
  DateTime? _lastResumeRefresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    final now = DateTime.now();
    final last = _lastResumeRefresh;
    if (last != null && now.difference(last) < _resumeRefreshInterval) return;
    _lastResumeRefresh = now;
    _refreshSession();
  }

  Future<void> _refreshSession() async {
    try {
      await ref.read(authControllerProvider.notifier).refreshSession();
    } on Object catch (error) {
      // 刷新失败不打断当前操作：旧权限继续可用，只提示一句；
      // 真正的会话失效走拦截器事件，会直接回登录页。
      if (!mounted) return;
      SkyToast.warning(
        context,
        localizedFailureMessage(error, AppLocalizations.of(context)),
      );
    }
  }

  /// 点底栏第 [dockIndex] 格。重复点当前格 `initialLocation: true`，
  /// 把该分支返回栈弹回根页——移动端"回到顶层"的通用手势。
  void _onSelected(List<AppModule> dock, int dockIndex) {
    final branch = widget.branchModules.indexOf(dock[dockIndex]);
    if (branch < 0) return;
    widget.navigationShell.goBranch(
      branch,
      initialLocation: branch == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dock = ref.watch(dockControllerProvider).value;
    final current = widget.branchModules[widget.navigationShell.currentIndex];

    return Scaffold(
      // 内容延伸到导航条底下，毛玻璃条才有东西可"透"。
      extendBody: true,
      body: SkyBackground(
        intensity: _backgroundIntensity,
        child: widget.navigationShell,
      ),
      // 底栏布局加载前（只有登录后的一两帧）不画条子，免得先闪一个空条。
      bottomNavigationBar: dock == null
          ? null
          : HomeBottomNavBar(
              modules: dock.modules,
              // 当前分支不在底栏上（守卫正在把人送回落地页的那一帧）时高亮「我的」，
              // 它固定在最后、永远存在。
              currentIndex: dock.modules.contains(current)
                  ? dock.modules.indexOf(current)
                  : dock.modules.length - 1,
              onSelected: (i) => _onSelected(dock.modules, i),
            ),
    );
  }
}

/// 业务外壳的天空氛围光强度：都是信息页，满强度的云会和内容抢注意力。
const double _backgroundIntensity = 0.55;

/// 回前台刷新会话的最短间隔。
const Duration _resumeRefreshInterval = Duration(minutes: 1);
