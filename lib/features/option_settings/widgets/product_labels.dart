import "package:sky_dive/l10n/app_localizations.dart";

/// 商品编号 → 业务名称（对齐 CC `ProductCatalogLabels`）。
///
/// 商品由「页面 + 商品项目 + 价格方案」三个编号定位，界面只显示业务名称；
/// 同一个编号在不同页面含义不同（如项目 1 在游客页是「手持摄像」，其他页是「设施使用」）。
abstract final class ProductLabels {
  static String page(AppLocalizations l10n, int page) => switch (page) {
    1 => l10n.productPageCustomer,
    2 => l10n.productPageFunJump,
    3 => l10n.productPageSchool,
    _ => l10n.productUnrecognized,
  };

  static String item(AppLocalizations l10n, int page, int code) =>
      switch (code) {
        0 => l10n.productPrepayment,
        1 => page == 1 ? l10n.productHandheldJump : l10n.productFacility,
        2 => page == 1 ? l10n.productPhotographer : l10n.productInsurance,
        3 => page == 3 ? l10n.productCourse : l10n.productOther,
        _ => l10n.productOther,
      };

  /// 游客页按日类型；其他页「设施使用」按期限，其余按方案编号。
  static String variant(AppLocalizations l10n, int page, int code, int value) {
    if (value < 1 || value > _variantCount) return l10n.productUnrecognized;
    final labels = page == 1
        ? <String>[
            l10n.productWeekday,
            l10n.productHoliday,
            l10n.productSpecialFirst,
            l10n.productSpecialSecond,
            l10n.productSpecialThird,
          ]
        : code == 1
        ? <String>[
            l10n.productFacilityWeek,
            l10n.productFacilityMonth,
            l10n.productFacilityYear,
            l10n.productFacilityTwoYears,
            l10n.productFacilityLifetime,
          ]
        : <String>[
            l10n.productTierFirst,
            l10n.productTierSecond,
            l10n.productTierThird,
            l10n.productTierFourth,
            l10n.productTierFifth,
          ];
    return labels[value - 1];
  }
}

const int _variantCount = 5;
