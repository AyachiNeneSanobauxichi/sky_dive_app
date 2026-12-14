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

  // —— 预约模块的子路由（相对段，挂在 `/reservations` 与 `/profile/modules/reservations` 下）——

  /// 新建航线：`…/slots/new`；航线名单：`…/slots/:loadId`（下挂 `edit` / `delete`）。
  static const slotsSegment = "slots";
  static const slotNewPath = "$slotsSegment/new";
  static const slotPath = "$slotsSegment/:${RouteParam.loadId}";
  static const slotEditSegment = "edit";

  /// 航线删除确认：`…/slots/:loadId/delete?mode=cancel|delete|physical`。
  static const slotDeleteSegment = "delete";

  /// 顾客详情：`…/bookings/:bookingId`（下挂 `edit` / `media`）。
  /// 在航线名单、搜索结果、未到场列表下都可进入。
  static const bookingsSegment = "bookings";
  static const bookingPath = "$bookingsSegment/:${RouteParam.bookingId}";
  static const bookingEditSegment = "edit";
  static const bookingMediaSegment = "media";

  /// 未到场顾客：`…/overdue`。
  static const overdueSegment = "overdue";

  /// 航班名单里的顾客素材：`…/:flightId/media/:bookingId`。
  static const flightMediaPath = "media/:${RouteParam.bookingId}";
  static const flightMediaSegment = "media";

  // —— 登记模块的子路由（挂在 `/registration` 等处，以及顾客详情的手动登记下）——

  /// 现场登记详情：`…/participations/:participationId`
  /// （下挂 `edit` 资料修正、`consent` 登记确认，确认页下挂 `payment` 支付）。
  static const participationsSegment = "participations";
  static const participationPath =
      "$participationsSegment/:${RouteParam.participationId}";
  static const participationEditSegment = "edit";
  static const consentSegment = "consent";
  static const paymentSegment = "payment";

  // —— 装备模块的子路由 ——

  /// 叠伞提交：`/main-parachutes/packing/:equipmentId`。
  static const packingSegment = "packing";
  static const packingPath = "$packingSegment/:${RouteParam.equipmentId}";

  /// 伞具：`/parachute-packs/gear/new`、`/parachute-packs/gear/:equipmentId`。
  /// `new` 必须排在 `:equipmentId` 前面。
  static const gearSegment = "gear";
  static const gearNewSegment = "new";
  static const gearNewPath = "$gearSegment/$gearNewSegment";
  static const gearPath = "$gearSegment/:${RouteParam.equipmentId}";

  /// 礼品券：`/gift-cards/new`、`/gift-cards/:giftCardId`。`new` 必须排在前面。
  static const giftNewSegment = "new";
  static const giftCardPath = ":${RouteParam.giftCardId}";

  /// 待办：通知关联航班 `…/notice-flight/:flightId`（下挂与航班模块相同的名单子页）、
  /// 邮件详情 `…/mail/:mailId`；申请复用 `member/:memberId` 与 `gear/:equipmentId`。
  static const noticeFlightSegment = "notice-flight";
  static const noticeFlightPath =
      "$noticeFlightSegment/:${RouteParam.flightId}";
  static const mailSegment = "mail";
  static const mailPath = "$mailSegment/:${RouteParam.mailId}";

  /// 网页管理：`home-notices/:noticeId`、`events/:eventId`、
  /// `maintenance/new`、`maintenance/:maintenanceId`（`new` 排在前面）。
  static const homeNoticesSegment = "home-notices";
  static const homeNoticePath = ":${RouteParam.noticeId}";
  static const websiteEventsSegment = "events";
  static const websiteEventPath = ":${RouteParam.eventId}";
  static const maintenanceSegment = "maintenance";
  static const maintenanceNewSegment = "new";
  static const maintenancePath = ":${RouteParam.maintenanceId}";

  /// 选项设置：`drop-zones`、`aircraft`、`products`、`documents/:documentLocale`、
  /// `identities`、`accounts`（各编辑页以全屏对话框打开，不占路由）。
  static const dropZonesSegment = "drop-zones";
  static const aircraftSegment = "aircraft";
  static const productsSegment = "products";
  static const documentsSegment = "documents";
  static const documentPath = ":${RouteParam.documentLocale}";
  static const identitiesSegment = "identities";
  static const accountsSegment = "accounts";

  // —— 会员（挂在登记模块下）——

  /// 会员查询：`…/members/:memberType`（funjump / school），下挂会员详情 `:memberId`。
  static const membersSegment = "members";
  static const memberListPath = "$membersSegment/:${RouteParam.memberType}";
  static const memberPath = ":${RouteParam.memberId}";

  /// 扫码直达：`…/member/:memberId`（下挂与列表进入时相同的子页）。
  static const memberSegment = "member";
  static const memberScanPath = "$memberSegment/:${RouteParam.memberId}";

  /// 会员详情下的子页：资格与当天健康、禁飞、前台缴费、申请详情、学习评价（新增 / 详情）。
  static const eligibilitySegment = "eligibility";
  static const noFlySegment = "no-fly";
  static const memberPaymentSegment = "payment";
  static const applicationsSegment = "applications";
  static const applicationPath =
      "$applicationsSegment/:${RouteParam.applicationId}";
  static const evaluationsSegment = "evaluations";
  static const evaluationNewSegment = "new";
  static const evaluationPath = ":${RouteParam.evaluationId}";

  // —— 统计模块的子路由 ——

  /// 收支对比：`/statistics/comparison`；统一预览：`/statistics/unify`。
  static const statsComparisonSegment = "comparison";
  static const statsUnifySegment = "unify";
}

/// 路径参数名。和路径常量一样集中定义，避免声明方与解析方各写一个字符串写错。
abstract final class RouteParam {
  static const flightId = "flightId";
  static const loadId = "loadId";
  static const bookingId = "bookingId";
  static const participationId = "participationId";
  static const equipmentId = "equipmentId";
  static const giftCardId = "giftCardId";
  static const mailId = "mailId";
  static const noticeId = "noticeId";
  static const eventId = "eventId";
  static const maintenanceId = "maintenanceId";
  static const documentLocale = "documentLocale";
  static const memberType = "memberType";
  static const memberId = "memberId";
  static const applicationId = "applicationId";
  static const evaluationId = "evaluationId";
}

/// 查询参数名。
abstract final class RouteQuery {
  /// 删除方式（`DeletionMode.name`）。
  static const mode = "mode";

  /// 资格页：扫码进入且需放行（`CHECK_REQUIRED`）时为 `true`，健康确认良好后自动入池。
  static const admit = "admit";
}
