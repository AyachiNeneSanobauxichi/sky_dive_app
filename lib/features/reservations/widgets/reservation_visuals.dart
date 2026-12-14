import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 价格日类型 → 文案。
String pricingLabel(PricingDayType type, AppLocalizations l10n) =>
    switch (type) {
      PricingDayType.automatic => l10n.pricingAutomatic,
      PricingDayType.weekday => l10n.pricingWeekday,
      PricingDayType.holiday => l10n.pricingHoliday,
      PricingDayType.specialFirst => l10n.pricingSpecialFirst,
      PricingDayType.specialSecond => l10n.pricingSpecialSecond,
      PricingDayType.specialThird => l10n.pricingSpecialThird,
    };

String pricingCodeLabel(int code, AppLocalizations l10n) {
  final type = PricingDayType.fromCode(code);
  return type == null ? missing : pricingLabel(type, l10n);
}

/// 预约状态码 → 文案（对齐 CC：9 爽约、1 已预约、2 已完成、其余已取消）。
String bookingStatusLabel(int status, AppLocalizations l10n) =>
    switch (status) {
      BookingStatus.noShow => l10n.statusNoShow,
      BookingStatus.reserved => l10n.statusReserved,
      BookingStatus.completed => l10n.statusCompleted,
      _ => l10n.statusCancelled,
    };

/// 押金状态 1–4；越界按两端夹紧（对齐 CC）。
String depositLabel(int? status, AppLocalizations l10n) {
  if (status == null) return l10n.commonPending;
  final labels = <String>[
    l10n.depositUnpaid,
    l10n.depositPaid,
    l10n.depositRefunding,
    l10n.depositRefunded,
  ];
  return labels[(status - 1).clamp(0, labels.length - 1)];
}

/// 紧急联系人关系 1–4。
List<String> relationshipLabels(AppLocalizations l10n) => <String>[
  l10n.relationshipFriend,
  l10n.relationshipFamily,
  l10n.relationshipColleague,
  l10n.relationshipOther,
];

String? relationshipLabel(int? code, AppLocalizations l10n) {
  if (code == null) return null;
  final labels = relationshipLabels(l10n);
  return labels[(code - 1).clamp(0, labels.length - 1)];
}

/// 课程：有摄像预约 = 外部摄影，否则手持摄影（对齐 CC 卡片）。
String courseLabel(int cameras, AppLocalizations l10n) =>
    cameras > 0 ? l10n.courseCamera : l10n.courseTandem;

String transportLabel(int code, AppLocalizations l10n) =>
    code == 1 ? l10n.transportCar : l10n.transportPublic;

/// 字节数 → 人类可读（1024 进制，最多一位小数）。
String formatBytes(int bytes) {
  const units = <String>["B", "KB", "MB", "GB", "TB"];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= _kilo && unit < units.length - 1) {
    value /= _kilo;
    unit++;
  }
  final text = unit == 0 || value >= _wholeThreshold
      ? value.round().toString()
      : value.toStringAsFixed(1);
  return "$text ${units[unit]}";
}

const double _kilo = 1024;
const double _wholeThreshold = 100;

/// 缺省值占位。
const String missing = "—";
