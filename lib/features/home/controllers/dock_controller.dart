import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/domain/index.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "dock_controller.g.dart";

/// 当前账号的底栏布局。未登录时为 null。
///
/// 按账号分别保存在本机（换账号登录各用各的底栏，与 CC 一致）；
/// 每次会话变化（登录、刷新到新权限）都会用最新权限重新过滤一遍。
///
/// keepAlive：路由守卫同步读它来决定登录后落地在哪一格。
@Riverpod(keepAlive: true)
class DockController extends _$DockController {
  @override
  Future<DockLayout?> build() async {
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    if (session == null) return null;
    final saved = await _readSaved(session.account.accountId);
    return DockLayout.resolve(session: session, saved: saved);
  }

  Future<List<AppModule>?> _readSaved(String accountId) async {
    try {
      final raw = await ref
          .read(secureStorageProvider)
          .readDockModules(accountId);
      if (raw == null) return null;
      return raw
          .split(",")
          .map(AppModule.fromCode)
          .whereType<AppModule>()
          .toList(growable: false);
    } on Object {
      // 读不出来就用角色默认，不让一次存储故障把底栏弄没。
      return null;
    }
  }

  StaffSession? get _session =>
      ref.read(authControllerProvider).value?.sessionOrNull;

  /// 设置底栏业务模块（顺序即展示顺序）。超出上限 / 没权限的会被 [DockLayout.resolve] 过滤掉。
  Future<void> setBusinessModules(List<AppModule> modules) async {
    final session = _session;
    if (session == null) return;
    final next = DockLayout.resolve(session: session, saved: modules);
    state = AsyncData(next);
    await ref
        .read(secureStorageProvider)
        .writeDockModules(
          session.account.accountId,
          next.businessModules.map((m) => m.code).join(","),
        );
  }

  Future<void> add(AppModule module) async {
    final current = state.value;
    if (current == null || current.isFull) return;
    await setBusinessModules(<AppModule>[...current.businessModules, module]);
  }

  Future<void> remove(AppModule module) async {
    final current = state.value;
    if (current == null) return;
    await setBusinessModules(
      current.businessModules.where((m) => m != module).toList(),
    );
  }

  /// 拖动排序。[newIndex] 沿用 `onReorderItem` 的语义：已扣除被拖项自身，可直接插入。
  Future<void> move(int oldIndex, int newIndex) async {
    final current = state.value;
    if (current == null) return;
    final list = current.businessModules.toList();
    list.insert(newIndex, list.removeAt(oldIndex));
    await setBusinessModules(list);
  }

  /// 恢复身份默认底栏：删掉本机保存的定制。
  Future<void> reset() async {
    final session = _session;
    if (session == null) return;
    state = AsyncData(DockLayout.resolve(session: session));
    await ref
        .read(secureStorageProvider)
        .deleteDockModules(session.account.accountId);
  }
}
