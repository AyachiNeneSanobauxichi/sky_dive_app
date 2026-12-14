import "package:freezed_annotation/freezed_annotation.dart";

part "option_settings.freezed.dart";

/// 运营选项种类（BB `management/options/{kind}`）。
enum OptionKind {
  locations("locations"),
  aircraft("aircraft");

  const OptionKind(this.path);

  /// 接口路径段。
  final String path;

  /// 只有跳伞地点带简写与照片（照片会在官网地点选择中公开）。
  bool get isLocation => this == OptionKind.locations;
}

/// 跳伞地点 / 机型选项（对齐 BB `OperationalOptionService.Option`）。
@freezed
abstract class ManagedOption with _$ManagedOption {
  const factory ManagedOption({
    required String id,
    required String name,
    String? shortCode,
    @Default(true) bool enabled,
    @Default(0) int revision,

    /// 地点照片的相对地址（`/calendar/locations/{id}/photo?v=`）；没有照片为 null。
    String? photoUrl,
  }) = _ManagedOption;
}

/// 新建 / 修改选项提交的内容。
@freezed
abstract class OptionDraft with _$OptionDraft {
  const OptionDraft._();

  const factory OptionDraft({
    required String id,
    @Default("") String name,
    @Default("") String shortCode,
    @Default(true) bool enabled,
    @Default(0) int revision,

    /// 新选的照片（已压缩的 JPEG base64）；null 表示保留已保存的照片。
    String? photoBase64,
  }) = _OptionDraft;

  bool valid(OptionKind kind, {required bool isNew}) {
    final trimmed = name.trim();
    return trimmed.isNotEmpty &&
        name.length <= OptionRules.maxName &&
        shortCode.length <= OptionRules.maxShortCode &&
        // 新建地点必须带照片：官网地点选择要展示它。
        !(kind.isLocation && isNew && photoBase64 == null);
  }
}

/// 商品（BB `charge_item`）。
///
/// 由「页面 + 商品项目 + 价格方案」共同定位；修改现价不回写历史订单快照。
@freezed
abstract class ManagedProduct with _$ManagedProduct {
  const factory ManagedProduct({
    /// 0 表示新建。
    @Default(0) int id,
    @Default(0) int itemCode,
    @Default("") String itemName,

    /// 1 游客双人跳伞 / 2 FunJump / 3 School。
    @Default(1) int itemType,

    /// 1–5：游客页为日类型，其他页为方案 / 设施期限。
    @Default(1) int itemVariant,

    /// 未税价格（日元，最多两位小数）。
    @Default("0") String priceExclTax,

    /// 税率百分数（如 `10` 表示 10%，最多两位小数）。
    @Default("10") String taxPercent,
    @Default(0) double priceInclTax,
    @Default(0) int revision,
  }) = _ManagedProduct;
}

/// 商品校验与计算。价格按字符串校验位数，避免浮点误差让 BB 的 `@Digits` 拒收。
abstract final class ProductRules {
  static const int maxName = 200;
  static const double maxPrice = 9999999999.99;
  static const List<int> pages = <int>[1, 2, 3];
  static const List<int> variants = <int>[1, 2, 3, 4, 5];

  static final RegExp _twoDecimals = RegExp(r"^\d+(\.\d{1,2})?$");

  /// 各页面可选的商品项目（School 多一个「课程」）。
  static List<int> codes(int page) =>
      page == 3 ? const <int>[0, 1, 2, 3] : const <int>[0, 1, 2];

  static double? price(String raw) =>
      _twoDecimals.hasMatch(raw.trim()) ? double.parse(raw.trim()) : null;

  /// 税率（0–1，最多四位小数）；输入非法返回 null。
  static double? rate(String percent) {
    final value = price(percent);
    if (value == null || value > 100) return null;
    return double.parse((value / 100).toStringAsFixed(4));
  }

  /// 含税价（四舍五入到分），仅作预览，最终以保存结果为准。
  static double? taxIncluded(String price, String percent) {
    final p = ProductRules.price(price);
    final r = rate(percent);
    if (p == null || r == null) return null;
    return (p * (1 + r) * 100).roundToDouble() / 100;
  }

  static bool valid(ManagedProduct p) {
    final total = taxIncluded(p.priceExclTax, p.taxPercent);
    return p.itemName.trim().isNotEmpty &&
        p.itemName.length <= maxName &&
        pages.contains(p.itemType) &&
        p.itemCode >= 0 &&
        variants.contains(p.itemVariant) &&
        total != null &&
        total <= maxPrice;
  }
}

/// 现场文书的发布语言（键与 BB `locale` 一致）。
enum DocumentLocale {
  chinese("zh-cn"),
  english("en"),
  japanese("ja");

  const DocumentLocale(this.code);

  final String code;

  static DocumentLocale? fromCode(String? code) {
    for (final l in values) {
      if (l.code == code) return l;
    }
    return null;
  }
}

/// 某语言当前发布的三份文书（隐私政策 / 利用规约 / 誓约书）。
@freezed
abstract class DocumentPublication with _$DocumentPublication {
  const DocumentPublication._();

  const factory DocumentPublication({
    required String version,
    @Default("") String privacy,
    @Default("") String terms,
    @Default("") String pledge,
    @Default(0) int revision,
  }) = _DocumentPublication;

  bool get valid => <String>[
    privacy,
    terms,
    pledge,
  ].every((t) => t.trim().isNotEmpty && t.length <= DocumentRules.maxLength);
}

abstract final class DocumentRules {
  static const int maxLength = 100000;

  /// 版本号只展示前几位，足够区分。
  static const int versionPrefix = 12;
}

/// 身份显示名的编辑稿。
@freezed
abstract class IdentityDraft with _$IdentityDraft {
  const factory IdentityDraft({
    required String code,
    required Map<String, String> labels,
    @Default(0) int revision,
  }) = _IdentityDraft;
}

abstract final class OptionRules {
  static const int maxName = 100;
  static const int maxShortCode = 20;

  /// 照片：长边 512px、JPEG、≤300KB（与官网展示规格一致）。
  static const int photoPixels = 512;
  static const int photoQuality = 75;
  static const int maxPhotoBytes = 300000;

  /// 身份三语键。
  static const List<String> identityLanguages = <String>["zh-cn", "en", "ja"];
}
