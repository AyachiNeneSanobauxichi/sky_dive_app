import "package:sky_dive/features/auth/index.dart";

/// 默认导航布局角色（对齐 CC `StaffLayoutRole`）。
///
/// 它**只**决定"第一次登录时底栏放哪几个模块"，不是权限——权限永远来自服务端
/// 下发的 `modulePermissions`。员工自定义过底栏后，这里就不再起作用。
enum StaffLayoutRole {
  viewer,
  instructorEmployee,
  office,
  frontDesk,
  engineer,
  administrator,
  superAdministrator;

  /// 由账号身份推出布局角色：超级管理员 > 管理员 > 按身份优先顺序取第一个；
  /// 没有任何可识别身份时用通用模板。
  static StaffLayoutRole of(StaffAccount account) {
    if (account.isSuperAdministrator) return superAdministrator;
    if (account.identities.contains(StaffIdentity.administrator)) {
      return administrator;
    }
    for (final code in StaffIdentity.priority) {
      if (account.identities.contains(code)) return _fromIdentity(code);
    }
    return viewer;
  }

  static StaffLayoutRole _fromIdentity(String code) => switch (code) {
    StaffIdentity.office => office,
    StaffIdentity.frontDesk => frontDesk,
    StaffIdentity.rigger || StaffIdentity.packer => engineer,
    StaffIdentity.administrator => administrator,
    StaffIdentity.superAdministrator => superAdministrator,
    _ => instructorEmployee,
  };

  /// 该角色的默认底栏（「我的」由调用方固定追加在最后，这里列出也会被去重）。
  ///
  /// 顺序即员工一天的动线：前台先看预约再看航班，伞具工程师先打卡再看伞，
  /// 管理员先看概要再处理待办。
  List<AppModule> get defaultDock => switch (this) {
    viewer => const <AppModule>[AppModule.flights, AppModule.registration],
    instructorEmployee => const <AppModule>[
      AppModule.flights,
      AppModule.attendance,
      AppModule.communication,
    ],
    office => const <AppModule>[
      AppModule.reservations,
      AppModule.flights,
      AppModule.pendingItems,
      AppModule.communication,
    ],
    frontDesk => const <AppModule>[
      AppModule.reservations,
      AppModule.flights,
      AppModule.registration,
      AppModule.communication,
    ],
    engineer => const <AppModule>[
      AppModule.attendance,
      AppModule.mainParachutes,
      AppModule.parachutePacks,
      AppModule.pendingItems,
    ],
    administrator || superAdministrator => const <AppModule>[
      AppModule.overview,
      AppModule.pendingItems,
      AppModule.communication,
    ],
  };
}
