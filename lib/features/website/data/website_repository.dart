import "dart:typed_data";

import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 网页管理接口：首页公告（`management/website-notices`）、活动页（`management/website-events`）、
/// 页面维护（`management/page-maintenance`）。
class WebsiteRepository {
  const WebsiteRepository(this._client);

  final DioClient _client;

  static const String _notices = "management/website-notices";
  static const String _events = "management/website-events";
  static const String _maintenance = "management/page-maintenance";

  // —— 首页公告 ——

  /// 固定 5 个号位；服务端没有的号位补空。
  Future<List<HomeNotice>> notices() => _guard(() async {
    final rows = (await _client.get<List<dynamic>>(
      _notices,
    )).cast<Map<String, dynamic>>().map(_notice).toList();
    return <HomeNotice>[
      for (var id = 1; id <= WebsiteRules.noticeSlots; id++)
        rows.where((n) => n.id == id).firstOrNull ?? HomeNotice(id: id),
    ];
  });

  Future<void> saveNotice(HomeNotice n) => _guard(
    () => _client.put<dynamic>(
      "$_notices/${n.id}",
      data: <String, dynamic>{
        "date": n.date,
        "isVisible": n.visible,
        "linkURL": n.linkUrl,
        for (final l in WebsiteLanguage.values)
          l.key: <String, dynamic>{
            "category": n.text(l).category,
            "content": n.text(l).content,
            "linkText": n.text(l).linkText,
          },
        "revision": n.revision,
      },
    ),
  );

  Future<void> deleteNotice(HomeNotice n, DeletionMode mode) => _guard(
    () => _client.delete<dynamic>(
      _deletePath("$_notices/${n.id}", n.revision, mode),
    ),
  );

  // —— 活动页 ——

  Future<List<WebsiteEvent>> events() => _guard(() async {
    final rows = (await _client.get<List<dynamic>>(
      _events,
    )).cast<Map<String, dynamic>>().map(_event).toList();
    return <WebsiteEvent>[
      for (var id = 1; id <= WebsiteRules.eventSlots; id++)
        rows.where((e) => e.id == id).firstOrNull ?? WebsiteEvent(id: id),
    ];
  });

  Future<void> saveEvent(WebsiteEvent e) => _guard(
    () => _client.put<dynamic>(
      "$_events/${e.id}",
      data: <String, dynamic>{
        "isVisible": e.visible,
        for (final l in WebsiteLanguage.values)
          l.key: <String, dynamic>{
            "title": e.text(l).title,
            "posterId": e.text(l).posterId,
            "prices": <Map<String, dynamic>>[
              for (final p in e.text(l).prices)
                <String, dynamic>{
                  "id": p.id,
                  "category": p.category,
                  "item": p.item,
                  "price": p.price,
                  "note": p.note,
                },
            ],
            "terms": e.text(l).terms,
          },
        "revision": e.revision,
      },
    ),
  );

  /// 上传海报（JPEG），返回海报 id。
  Future<String> uploadPoster(Uint8List bytes) => _guard(() async {
    final j = await _client.postBytes<Map<String, dynamic>>(
      "$_events/posters/${newRequestId()}",
      bytes,
    );
    return j["id"] as String;
  });

  Future<Uint8List> poster(String id) => _guard(
    () async =>
        Uint8List.fromList(await _client.getBytes("$_events/posters/$id")),
  );

  // —— 页面维护 ——

  Future<List<PageMaintenance>> maintenance() => _guard(
    () async => (await _client.get<List<dynamic>>(
      _maintenance,
    )).cast<Map<String, dynamic>>().map(_period).toList(),
  );

  Future<void> saveMaintenance(PageMaintenance m) => _guard(
    () => _client.put<dynamic>(
      "$_maintenance/${m.id}",
      data: <String, dynamic>{
        "pageURL": m.pageUrl.trim(),
        "startsAt": BusinessTime.toIso(m.startsAt),
        "endsAt": BusinessTime.toIso(m.endsAt),
        "enabled": m.enabled,
        "revision": m.revision,
      },
    ),
  );

  Future<void> deleteMaintenance(PageMaintenance m, DeletionMode mode) =>
      _guard(
        () => _client.delete<dynamic>(
          _deletePath("$_maintenance/${m.id}", m.revision, mode),
        ),
      );

  /// BB 删除参数走查询串。
  String _deletePath(String path, int revision, DeletionMode mode) {
    final query = Uri(
      queryParameters: <String, String>{
        "revision": "$revision",
        "physical": "${mode.isPhysical}",
        if (mode.flag != null) "deletionFlag": "${mode.flag}",
      },
    ).query;
    return "$path?$query";
  }

  HomeNotice _notice(Map<String, dynamic> j) => HomeNotice(
    id: (j["id"] as num).toInt(),
    date: j["date"] as String? ?? "",
    visible: j["isVisible"] as bool? ?? false,
    linkUrl: j["linkURL"] as String? ?? "",
    texts: <WebsiteLanguage, NoticeText>{
      for (final l in WebsiteLanguage.values)
        l: _noticeText(j[l.key] as Map<String, dynamic>?),
    },
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    exists: true,
  );

  NoticeText _noticeText(Map<String, dynamic>? j) => NoticeText(
    category: j?["category"] as String? ?? "",
    content: j?["content"] as String? ?? "",
    linkText: j?["linkText"] as String? ?? "",
  );

  WebsiteEvent _event(Map<String, dynamic> j) => WebsiteEvent(
    id: (j["id"] as num).toInt(),
    visible: j["isVisible"] as bool? ?? false,
    texts: <WebsiteLanguage, EventText>{
      for (final l in WebsiteLanguage.values)
        l: _eventText(j[l.key] as Map<String, dynamic>?),
    },
    revision: (j["revision"] as num?)?.toInt() ?? 0,
    exists: true,
  );

  EventText _eventText(Map<String, dynamic>? j) => EventText(
    title: j?["title"] as String? ?? "",
    posterId: j?["posterId"] as String?,
    prices: (j?["prices"] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>()
        .map(
          (p) => EventPrice(
            id: p["id"] as String,
            category: p["category"] as String? ?? "",
            item: p["item"] as String? ?? "",
            price: p["price"] as String? ?? "",
            note: p["note"] as String? ?? "",
          ),
        )
        .toList(),
    terms: j?["terms"] as String? ?? "",
  );

  PageMaintenance _period(Map<String, dynamic> j) => PageMaintenance(
    id: j["id"] as String,
    pageUrl: j["pageURL"] as String? ?? "",
    pagePath: j["pagePath"] as String? ?? "",
    startsAt: BusinessTime.parse(j["startsAt"] as String?) ?? DateTime(0),
    endsAt: BusinessTime.parse(j["endsAt"] as String?) ?? DateTime(0),
    enabled: j["enabled"] as bool? ?? false,
    revision: (j["revision"] as num?)?.toInt() ?? 0,
  );

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AppException catch (e) {
      throw e.toFailure();
    } on Failure {
      rethrow;
    } on TypeError {
      throw const Failure.unknown();
    }
  }
}
