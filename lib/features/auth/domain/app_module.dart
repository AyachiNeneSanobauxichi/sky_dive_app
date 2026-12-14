/// 业务模块。
///
/// 它同时是三样东西的同一份真源，所以集中定义在这里：
/// 1. **权限契约**：`code` 就是 BB `management/rules` 下发的模块码，也是账号
///    `modulePermissions` 的键；登录时客户端核对服务端下发的每个模块都在这里，
///    不认识就拒绝进入（见 `StaffSession.isCompatible`）——绕过这道校验等于把
///    "新模块的权限"静默吞掉。
/// 2. **导航**：每个模块对应一个页面（底栏 tab 或"其他业务"入口）。
/// 3. **底栏定制**：员工保存的底栏顺序就是模块码列表。
///
/// 枚举顺序 = "其他业务"列表的展示顺序，与 CC 的 `AppTab.allCases` 一致。
enum AppModule {
  overview("overview"),
  reservations("reservations"),
  flights("flights"),
  registration("registration"),
  pendingItems("pendingItems"),
  attendance("attendance"),
  mainParachutes("mainParachutes"),
  parachutePacks("parachutePacks"),
  communication("communication"),
  statistics("statistics"),
  noFly("noFly"),
  notifications("notifications"),
  optionSettings("optionSettings"),

  /// 账号与赋权：只作为「选项设置」的子页，**永远不**出现在底栏或"其他业务"里。
  accounts("accounts"),

  /// 我的：底栏固定最后一位，不可移出。
  profile("profile"),
  giftCards("giftCards");

  const AppModule(this.code);

  /// BB 模块码。
  final String code;

  /// 按模块码查找；不认识返回 null（契约校验靠它判断"出现了客户端不认识的模块"）。
  static AppModule? fromCode(String code) {
    for (final module in values) {
      if (module.code == code) return module;
    }
    return null;
  }

  /// 路由路径段（kebab-case）。与模块码分开：模块码是后端契约，路径是前端 URL，
  /// 两者改动节奏不同，不能互相牵连。
  String get pathSegment => switch (this) {
    AppModule.overview => "overview",
    AppModule.reservations => "reservations",
    AppModule.flights => "flights",
    AppModule.registration => "registration",
    AppModule.pendingItems => "pending-items",
    AppModule.attendance => "attendance",
    AppModule.mainParachutes => "main-parachutes",
    AppModule.parachutePacks => "parachute-packs",
    AppModule.communication => "communication",
    AppModule.statistics => "statistics",
    AppModule.noFly => "no-fly",
    AppModule.notifications => "notifications",
    AppModule.optionSettings => "option-settings",
    AppModule.accounts => "accounts",
    AppModule.profile => "profile",
    AppModule.giftCards => "gift-cards",
  };

  /// 能作为导航目的地（底栏 / 其他业务）的模块。账号管理只是选项设置的子页。
  static List<AppModule> get navigable =>
      values.where((m) => m != AppModule.accounts).toList(growable: false);
}
