import "dart:typed_data";

import "package:freezed_annotation/freezed_annotation.dart";

part "equipment.freezed.dart";

/// 主伞状态（主伞池）。
enum MainParachuteStatus {
  inUse("inUse"),
  needsPacking("needsPacking"),
  ready("ready");

  const MainParachuteStatus(this.code);
  final String code;

  static MainParachuteStatus? fromCode(String code) =>
      values.where((s) => s.code == code).firstOrNull;
}

/// 伞具文件的元数据（服务端存储，按槽位一份）。
@freezed
abstract class GearDocument with _$GearDocument {
  const factory GearDocument({
    required String id,
    required String name,
    required String type,
    int? byteSize,
    String? sha256,
  }) = _GearDocument;
}

/// 伞具资料槽位（键与 BB `documents` 一致）。
enum GearDocumentSlot {
  containerPhoto,
  mainCanopyDocument,
  reserveParachuteDocument,
  aadDocument,
  repackDocument,
}

/// 主伞池里的一个伞包。
@freezed
abstract class MainPoolItem with _$MainPoolItem {
  const factory MainPoolItem({
    required String id,
    required String brand,
    required double size,
    String? remarks,

    /// 备伞可用（不可用的伞包不能加入 / 叠伞）。
    required bool available,

    /// 已加入主伞池。
    required bool included,
    required String status,
    required int revision,
    required int packingToday,
    DateTime? lastPackedAt,
    String? lastPackedBy,
    String? rigName,
    GearDocument? containerPhoto,
  }) = _MainPoolItem;
}

/// 今日某人的叠伞数（叠伞员只看到本人，管理身份看到全部）。
@freezed
abstract class PackingCount with _$PackingCount {
  const factory PackingCount({
    required String accountId,
    required String name,
    required int count,
  }) = _PackingCount;
}

/// 伞具属性。会员官网登记的装备一律是个人伞，不能改成其他属性。
enum GearCategory {
  tandem("TANDEM"),
  student("STUDENT"),
  rental("RENTAL"),
  personal("PERSONAL");

  const GearCategory(this.code);
  final String code;

  static GearCategory? fromCode(String? code) =>
      values.where((c) => c.code == code).firstOrNull;
}

/// 会员 / 员工申报的伞具资料（BB `submitted`，snake_case）。
@freezed
abstract class GearSubmission with _$GearSubmission {
  const factory GearSubmission({
    String? rigName,
    required String mainCanopyBrand,
    required double mainCanopySize,
    String? mainCanopyDom,
    String? reserveParachuteBrand,
    double? reserveParachuteSize,
    String? reserveParachuteDom,
    String? aadBrand,
    String? aadDom,
    String? lastRepackDate,
    int? mainCanopyUseCount,
    int? reserveUseCount,
    int? reserveRepackCount,
    int? aadUseCount,
    String? aadMaintenanceDate,
    String? ownerName,
    @Default(<GearDocumentSlot, GearDocument>{})
    Map<GearDocumentSlot, GearDocument> documents,
  }) = _GearSubmission;
}

/// 工程师的最终结论（可用与否、Repack 日期）。
@freezed
abstract class GearAuthority with _$GearAuthority {
  const factory GearAuthority({
    required String eventId,
    required String action,
    required bool approved,
    String? confirmedRepackDate,
    required int repackDurationDays,
    String? repackValidUntil,
    required String note,
    required int revision,
    required String engineerName,
    required DateTime confirmedAt,
  }) = _GearAuthority;
}

/// 伞具工程视图。
@freezed
abstract class Gear with _$Gear {
  const Gear._();

  const factory Gear({
    required String equipmentId,
    String? memberId,
    required String memberName,
    String? loginNo,

    /// 申报内容指纹：写入时回传，服务端据此拒绝基于旧内容的修改。
    required String sourceHash,
    required GearSubmission submitted,
    GearAuthority? authority,
    required bool pendingReview,
    String? category,
    required bool expiryBlocksFlight,
  }) = _Gear;

  /// 会员自己的装备：属性固定为个人伞，所有者为会员。
  bool get personal => memberId != null;

  String? get displayName {
    final name = submitted.rigName?.trim();
    return name == null || name.isEmpty ? null : name;
  }
}

@freezed
abstract class GearHistory with _$GearHistory {
  const factory GearHistory({
    required GearAuthority authority,
    required String sourceHash,
    required GearSubmission submitted,
  }) = _GearHistory;
}

/// 本次新选的文件（保存时替换对应槽位）。
@freezed
abstract class GearAttachment with _$GearAttachment {
  const factory GearAttachment({
    required String id,
    required String name,
    required String type,
    required Uint8List bytes,
  }) = _GearAttachment;
}

/// 伞具表单（新增与详情共用，对齐 CC `ManagedGearForm`）。
@freezed
abstract class GearDraft with _$GearDraft {
  const GearDraft._();

  const factory GearDraft({
    @Default("") String rigName,
    @Default(GearCategory.rental) GearCategory category,
    @Default("") String mainCanopyBrand,
    double? mainCanopySize,
    String? mainCanopyDom,
    int? mainCanopyUseCount,
    @Default("") String reserveParachuteBrand,
    double? reserveParachuteSize,
    String? reserveParachuteDom,
    int? reserveUseCount,
    int? reserveRepackCount,
    @Default("") String aadBrand,
    String? aadDom,
    int? aadUseCount,
    String? aadMaintenanceDate,
    String? lastRepackDate,
    @Default("") String ownerName,
    bool? approved,
    @Default("") String note,
    @Default(<GearDocumentSlot, GearAttachment>{})
    Map<GearDocumentSlot, GearAttachment> documents,
    @Default(<GearDocumentSlot>{}) Set<GearDocumentSlot> removedSlots,
    String? sourceHash,
    @Default(0) int revision,
  }) = _GearDraft;

  /// 从现有伞具生成表单：待审核时用申报的 Repack 日期，否则用工程师确认的。
  factory GearDraft.fromGear(Gear gear) {
    final s = gear.submitted;
    final a = gear.authority;
    return GearDraft(
      rigName: s.rigName ?? "",
      category: gear.personal
          ? GearCategory.personal
          : GearCategory.fromCode(gear.category) ?? GearCategory.rental,
      mainCanopyBrand: s.mainCanopyBrand,
      mainCanopySize: s.mainCanopySize,
      mainCanopyDom: s.mainCanopyDom,
      mainCanopyUseCount: s.mainCanopyUseCount,
      reserveParachuteBrand: s.reserveParachuteBrand ?? "",
      reserveParachuteSize: s.reserveParachuteSize,
      reserveParachuteDom: s.reserveParachuteDom,
      reserveUseCount: s.reserveUseCount,
      reserveRepackCount: s.reserveRepackCount,
      aadBrand: s.aadBrand ?? "",
      aadDom: s.aadDom,
      aadUseCount: s.aadUseCount,
      aadMaintenanceDate: s.aadMaintenanceDate,
      lastRepackDate: gear.pendingReview
          ? s.lastRepackDate
          : a?.confirmedRepackDate ?? s.lastRepackDate,
      ownerName: gear.personal ? gear.memberName : s.ownerName ?? "",
      approved: gear.pendingReview ? null : a?.approved,
      note: a?.note ?? "",
      sourceHash: gear.sourceHash,
      revision: a?.revision ?? 0,
    );
  }

  /// 必填与范围校验（对齐 CC `valid(existing:)`）。
  bool validWith(Map<GearDocumentSlot, GearDocument> existing) {
    const photo = GearDocumentSlot.containerPhoto;
    final hasPhoto =
        documents.containsKey(photo) ||
        (existing.containsKey(photo) && !removedSlots.contains(photo));
    bool count(int? v) => v == null || (v >= 0 && v <= GearRules.maxCount);
    final size = mainCanopySize ?? 0;
    final reserve = reserveParachuteSize;
    return hasPhoto &&
        rigName.trim().isNotEmpty &&
        rigName.length <= GearRules.maxNameLength &&
        mainCanopyBrand.trim().isNotEmpty &&
        mainCanopyBrand.length <= GearRules.maxNameLength &&
        size >= GearRules.minArea &&
        size <= GearRules.maxArea &&
        mainCanopyDom != null &&
        mainCanopyUseCount != null &&
        <int?>[
          mainCanopyUseCount,
          reserveUseCount,
          reserveRepackCount,
          aadUseCount,
        ].every(count) &&
        (reserve == null ||
            (reserve >= GearRules.minArea && reserve <= GearRules.maxArea)) &&
        ownerName.trim().isNotEmpty &&
        ownerName.length <= GearRules.maxOwnerLength &&
        approved != null &&
        note.length <= GearRules.maxNoteLength;
  }
}

/// 伞具规则（对齐 CC / BB 校验）。
abstract final class GearRules {
  static const int maxNameLength = 100;
  static const int maxOwnerLength = 200;
  static const int maxNoteLength = 1000;
  static const double minArea = 0.1;
  static const double maxArea = 9999.9;
  static const int maxCount = 2147483647;

  /// 备伞 Repack 有效期（天）。
  static const int repackDays = 180;

  /// 单份文件上限 5 MB。
  static const int maxFileBytes = 5 * 1024 * 1024;

  /// 叠伞照片上限（上传前压成 JPEG）。
  static const int maxPackingPhotoBytes = 25 * 1024 * 1024;

  static const String pdf = "application/pdf";
  static const List<String> imageTypes = <String>[
    "image/png",
    "image/jpeg",
    "image/gif",
    "image/bmp",
    "image/webp",
    "image/heic",
    "image/heif",
    "image/avif",
  ];

  /// 按扩展名推断 MIME；不认识返回 null。
  static String? typeOf(String fileName) {
    final ext = fileName.split(".").last.toLowerCase();
    return switch (ext) {
      "png" => "image/png",
      "jpg" || "jpeg" => "image/jpeg",
      "gif" => "image/gif",
      "bmp" => "image/bmp",
      "webp" => "image/webp",
      "heic" => "image/heic",
      "heif" => "image/heif",
      "avif" => "image/avif",
      "pdf" => pdf,
      _ => null,
    };
  }

  /// 文件能否放进该槽：伞包照片只收图片，其他槽可图片或 PDF。
  static bool accepts(GearDocumentSlot slot, String type, int bytes) =>
      bytes > 0 &&
      bytes <= maxFileBytes &&
      (imageTypes.contains(type) ||
          (slot != GearDocumentSlot.containerPhoto && type == pdf));
}
