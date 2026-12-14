/// 员工身份码（BB `staffIdentities[].code`）。
///
/// 身份的显示名以服务端 `management/rules` 下发的三语 `labels` 为准（管理员可在
/// 后台改名、增加身份）；这里只保留客户端需要**按码做判断**的那几个常量，
/// 以及默认导航用的优先顺序。
abstract final class StaffIdentity {
  static const String employee = "employee";
  static const String publicChannel = "public";
  static const String benefit = "benefit";
  static const String tandemInstructor = "tandemInstructor";
  static const String photographer = "photographer";
  static const String affInstructor = "affInstructor";
  static const String coach = "coach";
  static const String office = "office";
  static const String frontDesk = "frontDesk";
  static const String rigger = "rigger";
  static const String pilot = "pilot";
  static const String driver = "driver";
  static const String packer = "packer";
  static const String administrator = "administrator";
  static const String other = "other";
  static const String superAdministrator = "superAdministrator";

  /// 职业身份的优先顺序（与 CC `StaffIdentity.allCases` 一致）。
  ///
  /// 一个账号可以挂多个身份，默认底栏取**排在最前**的那个身份对应的布局——
  /// 所以这个顺序是业务决定，不是随手排的，改它就改了所有多身份员工的默认首页。
  static const List<String> priority = <String>[
    pilot,
    benefit,
    tandemInstructor,
    photographer,
    affInstructor,
    coach,
    packer,
    rigger,
    driver,
    other,
    office,
    frontDesk,
    administrator,
    superAdministrator,
  ];
}
