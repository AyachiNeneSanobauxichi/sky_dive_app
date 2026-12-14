import "package:freezed_annotation/freezed_annotation.dart";

part "participation.freezed.dart";

/// 游客现场状态（BB `visitor_participation.state`）。到场 ≠ 已缴 ≠ 可排航班。
abstract final class ParticipationState {
  static const String arrived = "ARRIVED";
  static const String ready = "READY";
  static const String assigned = "ASSIGNED";
  static const String completed = "COMPLETED";
  static const String withdrawn = "WITHDRAWN";
}

/// 一位游客当天的现场登记记录。
@freezed
abstract class Participation with _$Participation {
  const Participation._();

  const factory Participation({
    required String participationId,
    required String bookingId,

    /// 营业日 `yyyy-MM-dd`。
    required String businessDate,
    required String customerName,

    /// 预约（申报）体重；称重确认后与 [confirmedWeightKg] 一致。
    double? weight,
    required DateTime arrivedAt,
    required bool paid,
    DateTime? paymentConfirmedAt,
    required String state,
    required int revision,
    DateTime? admittedAt,
    required bool documentsConfirmed,
    required int cameraRequired,
    double? confirmedWeightKg,
    DateTime? weightConfirmedAt,
  }) = _Participation;

  bool get isWithdrawn => state == ParticipationState.withdrawn;

  /// 可修正资料：到场或已入池（已分配航班须先移出）。
  bool get profileEditable =>
      state == ParticipationState.arrived || state == ParticipationState.ready;

  /// 现场称重已确认且与当前预约体重一致。
  bool weightConfirmedAs(double? entered) {
    final confirmed = confirmedWeightKg;
    if (entered == null || confirmed == null || weightConfirmedAt == null) {
      return false;
    }
    return (entered - confirmed).abs() < _epsilon && weight == confirmed;
  }
}

const double _epsilon = 0.000001;

/// 现场确认的三份文书（键与 BB `terms.documents` 一致）。
enum CheckinDocument { privacy, terms, pledge }

/// 某语言当前发布的登记条款。
@freezed
abstract class CheckinTerms with _$CheckinTerms {
  const factory CheckinTerms({
    required String locale,
    required String version,
    required Map<String, String> documents,
    required int revision,
  }) = _CheckinTerms;
}

/// 礼品券结算核验（按下单时间判断有效期，不展示券码）。
@freezed
abstract class GiftSettlement with _$GiftSettlement {
  const factory GiftSettlement({
    required bool valid,

    /// `DELETED` / `OUTSIDE_ORDER_VALIDITY` / 其他（停用）。
    String? reason,
    required DateTime orderAt,
    required double faceAmount,
    required double deductedAmount,
    required double grossAmount,
    required double payableAmount,
  }) = _GiftSettlement;
}

/// 扫码内容分类（对齐 CC `identifyService`）。
sealed class ScanCode {
  const ScanCode();

  /// `independent:` / `student:` / `member:` / `funjump:` / `school:` 前缀或纯数字 → 会员；
  /// UUID（可带 `customer:` 前缀）→ 游客预约；其他 → 无法识别（null）。
  static ScanCode? parse(String raw) {
    final text = raw.trim();
    final colon = text.indexOf(":");
    final prefix = colon < 0 ? text : text.substring(0, colon);
    final memberPrefix = _memberPrefixes.contains(prefix);
    final code = (memberPrefix || prefix == "customer") && colon >= 0
        ? text.substring(colon + 1)
        : text;
    final numeric = code.isNotEmpty && RegExp(r"^\d+$").hasMatch(code);
    final uuid = _uuid.hasMatch(code);
    if (!uuid && !numeric) return null;
    if (memberPrefix || numeric) return MemberCode(code);
    return VisitorCode(code);
  }

  static const Set<String> _memberPrefixes = <String>{
    "independent",
    "student",
    "member",
    "funjump",
    "school",
  };
  static final RegExp _uuid = RegExp(
    r"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$",
  );
}

/// 游客预约码（预约 id）。找不到时再按会员码试一次（CC 同款）。
final class VisitorCode extends ScanCode {
  const VisitorCode(this.code);
  final String code;
}

/// 会员码。
final class MemberCode extends ScanCode {
  const MemberCode(this.code);
  final String code;
}

/// 会员扫码动作结果：`ADMITTED` / `CHECK_REQUIRED` / `WITHDRAWN`。
abstract final class MemberScanAction {
  static const String admitted = "ADMITTED";
  static const String checkRequired = "CHECK_REQUIRED";
  static const String withdrawn = "WITHDRAWN";
}

/// 登记规则（对齐 CC / BB 校验）。
abstract final class RegistrationRules {
  static const double minWeight = 1;
  static const double maxWeight = 500;

  /// 超过此体重提示工作人员核对。
  static const double warnWeight = 90;

  /// 单份上传文件上限 5 MiB。
  static const int maxFileBytes = 5 * 1024 * 1024;

  /// 证件照最长边（像素）与压缩质量。
  static const double identityMaxPixels = 2560;
  static const int identityQuality = 85;

  /// 文件种类（BB `kind`）。
  static const String kindIdentity = "IDENTITY";
  static const String kindSignature = "SIGNATURE";
  static const String kindRegistration = "REGISTRATION";

  /// 解析实测体重：1–500，最多一位小数；不合法返回 null。
  static double? parseWeight(String text) {
    final value = double.tryParse(text.trim().replaceAll(",", "."));
    if (value == null || !value.isFinite) return null;
    if (value < minWeight || value > maxWeight) return null;
    if ((value * 10 - (value * 10).roundToDouble()).abs() > _epsilon) {
      return null;
    }
    return value;
  }

  /// 条款语言码。
  static String termsLocale(String languageCode) => switch (languageCode) {
    "zh" => "zh-cn",
    "ja" => "ja",
    _ => "en",
  };
}
