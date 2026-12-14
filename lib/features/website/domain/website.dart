import "package:freezed_annotation/freezed_annotation.dart";

part "website.freezed.dart";

/// 官网内容的三种语言（JSON 键：chinese / english / japanese）。
enum WebsiteLanguage {
  zh("chinese"),
  en("english"),
  ja("japanese");

  const WebsiteLanguage(this.key);

  final String key;

  /// 界面语言 → 默认编辑语言。
  static WebsiteLanguage of(String languageCode) => switch (languageCode) {
    "en" => en,
    "ja" => ja,
    _ => zh,
  };
}

@freezed
abstract class NoticeText with _$NoticeText {
  const factory NoticeText({
    @Default("") String category,
    @Default("") String content,
    @Default("") String linkText,
  }) = _NoticeText;
}

/// 官网首页公告（固定 1–5 号位）。[exists] 为 false 表示服务端尚无该号位。
@freezed
abstract class HomeNotice with _$HomeNotice {
  const HomeNotice._();

  const factory HomeNotice({
    required int id,
    @Default("") String date,
    @Default(false) bool visible,
    @Default("") String linkUrl,
    @Default(<WebsiteLanguage, NoticeText>{})
    Map<WebsiteLanguage, NoticeText> texts,
    @Default(0) int revision,
    @Default(false) bool exists,
  }) = _HomeNotice;

  NoticeText text(WebsiteLanguage l) => texts[l] ?? const NoticeText();

  /// 某语言实际显示：开启且该语言有内容。
  bool visibleIn(WebsiteLanguage l) =>
      visible && text(l).content.trim().isNotEmpty;
}

@freezed
abstract class EventPrice with _$EventPrice {
  const factory EventPrice({
    required String id,
    @Default("") String category,
    @Default("") String item,
    @Default("") String price,
    @Default("") String note,
  }) = _EventPrice;
}

@freezed
abstract class EventText with _$EventText {
  const factory EventText({
    @Default("") String title,
    String? posterId,
    @Default(<EventPrice>[]) List<EventPrice> prices,
    @Default("") String terms,
  }) = _EventText;
}

/// 官网活动页（固定 1–3 号位）。发布需三语标题与海报齐全。
@freezed
abstract class WebsiteEvent with _$WebsiteEvent {
  const WebsiteEvent._();

  const factory WebsiteEvent({
    required int id,
    @Default(false) bool visible,
    @Default(<WebsiteLanguage, EventText>{})
    Map<WebsiteLanguage, EventText> texts,
    @Default(0) int revision,
    @Default(false) bool exists,
  }) = _WebsiteEvent;

  EventText text(WebsiteLanguage l) => texts[l] ?? const EventText();

  bool get publishable => WebsiteLanguage.values.every(
    (l) => text(l).title.trim().isNotEmpty && text(l).posterId != null,
  );

  bool get valid => !visible || publishable;
}

/// 页面维护：时段内拦截某页面（相同路径的所有查询参数）。
@freezed
abstract class PageMaintenance with _$PageMaintenance {
  const PageMaintenance._();

  const factory PageMaintenance({
    required String id,
    required String pageUrl,
    @Default("") String pagePath,
    required DateTime startsAt,
    required DateTime endsAt,
    required bool enabled,
    @Default(0) int revision,
  }) = _PageMaintenance;

  bool get valid => pageUrl.trim().isNotEmpty && endsAt.isAfter(startsAt);
}

abstract final class WebsiteRules {
  static const int noticeSlots = 5;
  static const int eventSlots = 3;
  static const int maxPriceRows = 200;
  static const int maxPosterBytes = 8 * 1024 * 1024;
  static const int maxPosterPixels = 3200;
  static const int posterQuality = 90;
  static const int maxUrlLength = 2048;
  static const int maxDateLength = 32;
  static const int maxShortText = 200;
  static const int maxNoticeContent = 4000;
  static const int maxPriceItem = 500;
  static const int maxPrice = 100;
  static const int maxPriceNote = 2000;
  static const int maxTerms = 30000;
}
