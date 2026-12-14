import "package:flutter/widgets.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/features/accounts/index.dart";
import "package:sky_dive/features/attendance/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/communication/index.dart";
import "package:sky_dive/features/equipment/index.dart";
import "package:sky_dive/features/flights/index.dart";
import "package:sky_dive/features/gift_cards/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/features/members/index.dart";
import "package:sky_dive/features/no_fly/index.dart";
import "package:sky_dive/features/option_settings/index.dart";
import "package:sky_dive/features/overview/index.dart";
import "package:sky_dive/features/pending_items/index.dart";
import "package:sky_dive/features/profile/index.dart";
import "package:sky_dive/features/registration/index.dart";
import "package:sky_dive/features/reservations/index.dart";
import "package:sky_dive/features/statistics/index.dart";
import "package:sky_dive/features/website/index.dart";

/// 模块 → 页面。
///
/// 放在路由层而不是 home：home 若直接引用各业务 feature 的页面，
/// 而业务页面（如「我的」）又要引用 home 的底栏布局，就成了循环依赖。
/// 路由层本来就要认识所有页面，由它来分派最自然。
///
/// 还没迁移的模块先给 [ModulePendingView]；迁移一个就在这里换掉一行。
Widget moduleScreen(AppModule module) => switch (module) {
  AppModule.overview => const OverviewScreen(),
  AppModule.reservations => const ReservationsScreen(),
  AppModule.flights => const FlightsScreen(),
  AppModule.registration => const RegistrationScannerScreen(),
  AppModule.mainParachutes => const MainParachutesScreen(),
  AppModule.parachutePacks => const GearListScreen(),
  AppModule.statistics => const StatisticsScreen(),
  AppModule.noFly => const NoFlyScreen(),
  AppModule.attendance => const AttendanceScreen(),
  AppModule.pendingItems => const PendingItemsScreen(),
  AppModule.communication => const CommunicationScreen(),
  AppModule.notifications => const WebsiteScreen(),
  AppModule.optionSettings => const OptionSettingsScreen(),
  AppModule.giftCards => const GiftCardsScreen(),
  AppModule.profile => const ProfileScreen(),
  _ => ModulePendingView(module: module),
};

/// 模块自己的子页面（相对路由）。同一份同时挂在底栏分支根与「其他业务」下，
/// 页面内用 `context.childLocation` 相对跳转，所以不必关心自己从哪里进来。
List<RouteBase> moduleChildRoutes(AppModule module) => switch (module) {
  AppModule.reservations => _reservationRoutes,
  AppModule.flights => _flightRoutes,
  AppModule.registration => <RouteBase>[
    _participationRoute(),
    GoRoute(
      path: RoutePath.memberListPath,
      builder: (context, state) => MemberListScreen(
        type: MemberType.fromCode(state.pathParameters[RouteParam.memberType]),
      ),
      routes: <RouteBase>[_memberRoute(RoutePath.memberPath)],
    ),
    _memberRoute(RoutePath.memberScanPath),
  ],
  AppModule.mainParachutes => <RouteBase>[
    GoRoute(
      path: RoutePath.packingPath,
      builder: (context, state) =>
          PackingScreen(equipmentId: _equipmentId(state)),
    ),
  ],
  AppModule.parachutePacks => <RouteBase>[
    GoRoute(
      path: RoutePath.gearNewPath,
      builder: (context, state) => const GearEditorScreen(),
    ),
    GoRoute(
      path: RoutePath.gearPath,
      builder: (context, state) =>
          GearEditorScreen(equipmentId: _equipmentId(state)),
    ),
  ],
  AppModule.statistics => <RouteBase>[
    GoRoute(
      path: RoutePath.statsComparisonSegment,
      builder: (context, state) => const FinanceComparisonScreen(),
    ),
    GoRoute(
      path: RoutePath.statsUnifySegment,
      builder: (context, state) => const SyncPreviewScreen(),
    ),
  ],
  AppModule.pendingItems => <RouteBase>[
    _flightRosterRoute(RoutePath.noticeFlightPath),
    _memberRoute(RoutePath.memberScanPath),
    GoRoute(
      path: RoutePath.gearPath,
      builder: (context, state) =>
          GearEditorScreen(equipmentId: _equipmentId(state)),
    ),
    GoRoute(
      path: RoutePath.mailPath,
      builder: (context, state) =>
          MailDetailScreen(mailId: state.pathParameters[RouteParam.mailId]!),
    ),
  ],
  AppModule.optionSettings => <RouteBase>[
    GoRoute(
      path: RoutePath.dropZonesSegment,
      builder: (context, state) =>
          const ManagedOptionsScreen(kind: OptionKind.locations),
    ),
    GoRoute(
      path: RoutePath.aircraftSegment,
      builder: (context, state) =>
          const ManagedOptionsScreen(kind: OptionKind.aircraft),
    ),
    GoRoute(
      path: RoutePath.productsSegment,
      builder: (context, state) => const ProductsScreen(),
    ),
    GoRoute(
      path: RoutePath.documentsSegment,
      builder: (context, state) => const DocumentsScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.documentPath,
          builder: (context, state) => DocumentEditorScreen(
            locale:
                DocumentLocale.fromCode(
                  state.pathParameters[RouteParam.documentLocale],
                ) ??
                DocumentLocale.english,
          ),
        ),
      ],
    ),
    GoRoute(
      path: RoutePath.identitiesSegment,
      builder: (context, state) => const IdentitiesScreen(),
    ),
    GoRoute(
      path: RoutePath.accountsSegment,
      builder: (context, state) => const AccountsScreen(),
    ),
  ],
  AppModule.notifications => <RouteBase>[
    GoRoute(
      path: RoutePath.homeNoticesSegment,
      builder: (context, state) => const HomeNoticesScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.homeNoticePath,
          builder: (context, state) => NoticeEditorScreen(
            noticeId: _intParam(state, RouteParam.noticeId),
          ),
        ),
      ],
    ),
    GoRoute(
      path: RoutePath.websiteEventsSegment,
      builder: (context, state) => const EventsScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.websiteEventPath,
          builder: (context, state) =>
              EventEditorScreen(eventId: _intParam(state, RouteParam.eventId)),
        ),
      ],
    ),
    GoRoute(
      path: RoutePath.maintenanceSegment,
      builder: (context, state) => const MaintenanceScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.maintenanceNewSegment,
          builder: (context, state) => const MaintenanceEditorScreen(),
        ),
        GoRoute(
          path: RoutePath.maintenancePath,
          builder: (context, state) => MaintenanceEditorScreen(
            maintenanceId: state.pathParameters[RouteParam.maintenanceId],
          ),
        ),
      ],
    ),
  ],
  AppModule.giftCards => <RouteBase>[
    GoRoute(
      path: RoutePath.giftNewSegment,
      builder: (context, state) => const GiftCardEditorScreen(),
    ),
    GoRoute(
      path: RoutePath.giftCardPath,
      builder: (context, state) => GiftCardEditorScreen(
        cardId: state.pathParameters[RouteParam.giftCardId],
      ),
    ),
  ],
  _ => const <RouteBase>[],
};

/// 航班：新建 / 名单（下挂修改与准备池）。`new` 必须排在 `:flightId` 前面。
final List<RouteBase> _flightRoutes = <RouteBase>[
  GoRoute(
    path: RoutePath.flightNewSegment,
    builder: (context, state) => const FlightEditorScreen(),
  ),
  _flightRosterRoute(RoutePath.flightSegment),
];

/// 航班名单（下挂修改、准备池、顾客素材）。航班模块与待办的通知各挂一份。
GoRoute _flightRosterRoute(String path) => GoRoute(
  path: path,
  builder: (context, state) =>
      FlightRosterScreen(flightId: state.pathParameters[RouteParam.flightId]!),
  routes: <RouteBase>[
    GoRoute(
      path: RoutePath.flightEditSegment,
      builder: (context, state) => FlightEditorScreen(
        flightId: state.pathParameters[RouteParam.flightId],
      ),
    ),
    GoRoute(
      path: RoutePath.flightPoolSegment,
      builder: (context, state) => FlightPoolScreen(
        flightId: state.pathParameters[RouteParam.flightId]!,
      ),
    ),
    // 已完成航班的顾客素材上传（预约模块的页面）。
    GoRoute(
      path: RoutePath.flightMediaPath,
      builder: (context, state) => BookingMediaScreen(
        bookingId: state.pathParameters[RouteParam.bookingId]!,
      ),
    ),
  ],
);

/// 预约：航线新建 / 名单（下挂修改、删除确认、顾客详情）、顾客搜索直达详情、未到场。
/// `slots/new` 必须排在 `slots/:loadId` 前面。
final List<RouteBase> _reservationRoutes = <RouteBase>[
  GoRoute(
    path: RoutePath.slotNewPath,
    builder: (context, state) => const SlotEditorScreen(),
  ),
  GoRoute(
    path: RoutePath.slotPath,
    builder: (context, state) => SlotRosterScreen(loadId: _loadId(state)),
    routes: <RouteBase>[
      GoRoute(
        path: RoutePath.slotEditSegment,
        builder: (context, state) => SlotEditorScreen(loadId: _loadId(state)),
      ),
      GoRoute(
        path: RoutePath.slotDeleteSegment,
        builder: (context, state) => SlotDeleteScreen(
          loadId: _loadId(state),
          mode: _deletionMode(state),
        ),
      ),
      _bookingRoute(),
    ],
  ),
  _bookingRoute(),
  GoRoute(
    path: RoutePath.overdueSegment,
    builder: (context, state) => const OverdueScreen(),
    routes: <RouteBase>[_bookingRoute()],
  ),
];

/// 顾客详情（下挂修改与素材）。从航线名单、搜索结果、未到场三处进入，各挂一份。
GoRoute _bookingRoute() => GoRoute(
  path: RoutePath.bookingPath,
  builder: (context, state) =>
      BookingDetailScreen(bookingId: _bookingId(state)),
  routes: <RouteBase>[
    GoRoute(
      path: RoutePath.bookingEditSegment,
      builder: (context, state) =>
          BookingEditorScreen(bookingId: _bookingId(state)),
    ),
    GoRoute(
      path: RoutePath.bookingMediaSegment,
      builder: (context, state) =>
          BookingMediaScreen(bookingId: _bookingId(state)),
    ),
    // 手动登记后进入现场登记详情（登记模块的页面）。
    _participationRoute(),
  ],
);

/// 现场登记详情（下挂资料修正、登记确认 → 支付）。扫码页与顾客详情的手动登记两处进入。
GoRoute _participationRoute() => GoRoute(
  path: RoutePath.participationPath,
  builder: (context, state) =>
      ParticipationDetailScreen(participationId: _participationId(state)),
  routes: <RouteBase>[
    GoRoute(
      path: RoutePath.participationEditSegment,
      builder: (context, state) =>
          ProfileEditorScreen(participationId: _participationId(state)),
    ),
    GoRoute(
      path: RoutePath.consentSegment,
      builder: (context, state) =>
          ConsentScreen(participationId: _participationId(state)),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.paymentSegment,
          builder: (context, state) =>
              PaymentScreen(participationId: _participationId(state)),
        ),
      ],
    ),
  ],
);

/// 会员详情（下挂资格、禁飞、缴费、申请详情、学习评价）。会员列表与扫码直达各挂一份。
/// 学习评价的 `new` 必须排在 `:evaluationId` 前面。
GoRoute _memberRoute(String path) => GoRoute(
  path: path,
  builder: (context, state) => MemberDetailScreen(memberId: _memberId(state)),
  routes: <RouteBase>[
    GoRoute(
      path: RoutePath.eligibilitySegment,
      builder: (context, state) => MemberEligibilityScreen(
        memberId: _memberId(state),
        admit: state.uri.queryParameters[RouteQuery.admit] == "true",
      ),
    ),
    GoRoute(
      path: RoutePath.noFlySegment,
      builder: (context, state) => _MemberNoFly(memberId: _memberId(state)),
    ),
    GoRoute(
      path: RoutePath.memberPaymentSegment,
      builder: (context, state) =>
          MemberPaymentScreen(memberId: _memberId(state)),
    ),
    GoRoute(
      path: RoutePath.applicationPath,
      builder: (context, state) => MemberApplicationScreen(
        memberId: _memberId(state),
        applicationId: state.pathParameters[RouteParam.applicationId]!,
      ),
    ),
    GoRoute(
      path: RoutePath.evaluationsSegment,
      builder: (context, state) =>
          SchoolEvaluationsScreen(memberId: _memberId(state)),
      routes: <RouteBase>[
        GoRoute(
          path: RoutePath.evaluationNewSegment,
          builder: (context, state) =>
              SchoolEvaluationEditorScreen(memberId: _memberId(state)),
        ),
        GoRoute(
          path: RoutePath.evaluationPath,
          builder: (context, state) => SchoolEvaluationScreen(
            memberId: _memberId(state),
            evaluationId: state.pathParameters[RouteParam.evaluationId]!,
          ),
        ),
      ],
    ),
  ],
);

/// 会员详情进入的禁飞：姓名与设施使用号取自会员资格接口（BB 没有按 id 查会员）。
class _MemberNoFly extends ConsumerWidget {
  const _MemberNoFly({required this.memberId});

  final String memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eligibility = ref
        .watch(memberEligibilityControllerProvider(memberId))
        .value;
    return NoFlyMemberScreen(
      person: NoFlyPerson(
        memberId: memberId,
        loginNo: eligibility?.loginNo ?? "",
        name: eligibility?.name ?? "",
      ),
    );
  }
}

/// 整数路径参数；非数字按 0 处理（页面显示找不到）。
int _intParam(GoRouterState state, String name) =>
    int.tryParse(state.pathParameters[name] ?? "") ?? 0;

String _memberId(GoRouterState state) =>
    state.pathParameters[RouteParam.memberId]!;

String _participationId(GoRouterState state) =>
    state.pathParameters[RouteParam.participationId]!;

String _equipmentId(GoRouterState state) =>
    state.pathParameters[RouteParam.equipmentId]!;

String _bookingId(GoRouterState state) =>
    state.pathParameters[RouteParam.bookingId]!;

/// 非数字的航线号按 0 处理：页面会显示"航线不存在"。
int _loadId(GoRouterState state) =>
    int.tryParse(state.pathParameters[RouteParam.loadId] ?? "") ?? 0;

/// 删除方式从查询参数读；缺失或不认识时退回最保守的「取消」。
DeletionMode _deletionMode(GoRouterState state) =>
    DeletionMode.values
        .asNameMap()[state.uri.queryParameters[RouteQuery.mode]] ??
    DeletionMode.cancel;
