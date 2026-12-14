import "dart:convert";
import "dart:io";

import "package:crypto/crypto.dart";
import "package:path_provider/path_provider.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 素材草稿的本机存储（对齐 CC `ServiceMediaFiles`）。
///
/// 选文件时先把原文件**复制**进 App 私有目录并算好 SHA-256：
/// - 上传可以断点续传——离开页面、App 被杀后，按同一个草稿 id 从服务端已收字节处继续；
/// - 不依赖系统选择器给的临时路径（iOS 上随时会被清理）。
///
/// 目录按"账号 / 预约"隔离：`<support>/MediaDrafts/<账号摘要>/<bookingId>/`，
/// 每个草稿一对文件：`<id>.data`（内容）与 `<id>.json`（元数据）。
class MediaDraftStore {
  const MediaDraftStore({required this.accountId});

  /// 当前登录账号：换账号后看不到别人的草稿。
  final String accountId;

  Future<Directory> _directory(String bookingId) async {
    final support = await getApplicationSupportDirectory();
    final scope = sha256.convert(utf8.encode(accountId)).toString();
    final dir = Directory("${support.path}/$_root/$scope/$bookingId");
    if (!dir.existsSync()) await dir.create(recursive: true);
    return dir;
  }

  Future<List<MediaDraft>> drafts(String bookingId) async {
    final dir = await _directory(bookingId);
    final drafts = <MediaDraft>[];
    await for (final entity in dir.list()) {
      if (entity is! File || !entity.path.endsWith(_metaSuffix)) continue;
      try {
        final json =
            jsonDecode(await entity.readAsString()) as Map<String, dynamic>;
        drafts.add(
          MediaDraft(
            id: json["id"] as String,
            name: json["name"] as String,
            contentType: json["contentType"] as String,
            byteSize: (json["byteSize"] as num).toInt(),
            sha256: json["sha256"] as String,
          ),
        );
      } on Object {
        // 元数据损坏（写到一半被杀）：丢弃这份草稿，用户重选即可。
        await entity.delete();
      }
    }
    drafts.sort((a, b) => a.id.compareTo(b.id));
    return drafts;
  }

  /// 把 [source] 复制为一份草稿。类型靠文件头判断（JPEG / PNG / MP4 / MOV），
  /// 不信任扩展名；超过 [maximumBytes]、类型不支持或草稿已满抛 [MediaDraftException]。
  Future<MediaDraft> stage(
    String bookingId,
    File source, {
    required String name,
    required int maximumBytes,
  }) async {
    final size = await source.length();
    if (size <= 0 || size > maximumBytes) {
      throw const MediaDraftException(MediaDraftError.tooLarge);
    }
    final existing = await drafts(bookingId);
    if (existing.length >= MediaRules.maxDrafts) {
      throw const MediaDraftException(MediaDraftError.tooMany);
    }

    final dir = await _directory(bookingId);
    final id = newRequestId();
    final data = File("${dir.path}/$id$_dataSuffix");
    await source.copy(data.path);
    try {
      final header = await _header(data);
      final contentType = _contentType(header);
      if (contentType == null) {
        throw const MediaDraftException(MediaDraftError.unsupported);
      }
      final digest = await sha256.bind(data.openRead()).first;
      final draft = MediaDraft(
        id: id,
        name: name,
        contentType: contentType,
        byteSize: size,
        sha256: digest.toString(),
      );
      // 元数据最后写：有 .json 才算一份完整草稿。
      await File("${dir.path}/$id$_metaSuffix").writeAsString(
        jsonEncode(<String, dynamic>{
          "id": draft.id,
          "name": draft.name,
          "contentType": draft.contentType,
          "byteSize": draft.byteSize,
          "sha256": draft.sha256,
        }),
        flush: true,
      );
      return draft;
    } on Object {
      if (data.existsSync()) await data.delete();
      rethrow;
    }
  }

  /// 读草稿从 [offset] 起最多 [count] 字节（一个上传分片）。
  Future<List<int>> chunk(
    String bookingId,
    MediaDraft draft, {
    required int offset,
    required int count,
  }) async {
    final dir = await _directory(bookingId);
    final file = await File("${dir.path}/${draft.id}$_dataSuffix").open();
    try {
      await file.setPosition(offset);
      final length = count < draft.byteSize - offset
          ? count
          : draft.byteSize - offset;
      return await file.read(length);
    } finally {
      await file.close();
    }
  }

  Future<void> remove(String bookingId, String id) async {
    final dir = await _directory(bookingId);
    for (final suffix in <String>[_dataSuffix, _metaSuffix]) {
      final file = File("${dir.path}/$id$suffix");
      if (file.existsSync()) await file.delete();
    }
  }

  static Future<List<int>> _header(File file) async {
    final raf = await file.open();
    try {
      return await raf.read(_headerBytes);
    } finally {
      await raf.close();
    }
  }

  /// 文件头 → MIME。MP4 / MOV 看 `ftyp` 盒子里的品牌码。
  static String? _contentType(List<int> h) {
    bool startsWith(List<int> magic) =>
        h.length >= magic.length &&
        Iterable<int>.generate(magic.length).every((i) => h[i] == magic[i]);
    if (startsWith(_png)) return "image/png";
    if (startsWith(_jpeg)) return "image/jpeg";
    if (h.length >= _ftypEnd + _brandLength &&
        ascii.decode(h.sublist(_ftypStart, _ftypEnd), allowInvalid: true) ==
            "ftyp") {
      final brand = ascii.decode(
        h.sublist(_ftypEnd, _ftypEnd + _brandLength),
        allowInvalid: true,
      );
      if (brand == _quickTimeBrand) return "video/quicktime";
      if (_mp4Brands.contains(brand)) return "video/mp4";
    }
    return null;
  }

  static const String _root = "MediaDrafts";
  static const String _dataSuffix = ".data";
  static const String _metaSuffix = ".json";
  static const int _headerBytes = 32;
  static const int _ftypStart = 4;
  static const int _ftypEnd = 8;
  static const int _brandLength = 4;
  static const List<int> _png = <int>[137, 80, 78, 71, 13, 10, 26, 10];
  static const List<int> _jpeg = <int>[255, 216, 255];
  static const String _quickTimeBrand = "qt  ";
  static const Set<String> _mp4Brands = <String>{
    "isom", "iso2", "iso3", "iso4", "iso5", "iso6", "iso8", "iso9", //
    "mp41", "mp42", "avc1", "dash", "M4V ", "MSNV",
  };
}

/// 可选的素材文件扩展名（选择器过滤用；真实类型仍以文件头为准）。
const List<String> mediaFileExtensions = <String>[
  "jpg",
  "jpeg",
  "png",
  "mp4",
  "mov",
];
