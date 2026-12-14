/// BB 的分页包装 `{items, page, size, total}`。
class PageDto<T> {
  const PageDto({
    required this.items,
    required this.page,
    required this.size,
    required this.total,
  });

  factory PageDto.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) item,
  ) => PageDto<T>(
    items: (json["items"] as List<dynamic>? ?? const <dynamic>[])
        .map((e) => item(e as Map<String, dynamic>))
        .toList(growable: false),
    page: (json["page"] as num?)?.toInt() ?? 0,
    size: (json["size"] as num?)?.toInt() ?? 0,
    total: (json["total"] as num?)?.toInt() ?? 0,
  );

  final List<T> items;
  final int page;
  final int size;
  final int total;
}

/// 逐页读到底（从第 0 页起），直到读满 `total` 或某页为空。
///
/// 上限 [maxPages] 防止服务端分页异常（total 一直大于已读数）时死循环。
Future<List<T>> readAllPages<T>(
  Future<Map<String, dynamic>> Function(int page) fetch,
  T Function(Map<String, dynamic>) item, {
  int maxPages = 1000,
}) async {
  final all = <T>[];
  for (var page = 0; page < maxPages; page++) {
    final result = PageDto<T>.fromJson(await fetch(page), item);
    all.addAll(result.items);
    if (result.items.isEmpty || all.length >= result.total) break;
  }
  return all;
}

/// BB 列表接口的默认页大小。
const int defaultPageSize = 100;
