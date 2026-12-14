import "package:freezed_annotation/freezed_annotation.dart";

part "booking.freezed.dart";

/// 预约状态码（BB `bookingStatus`）。
abstract final class BookingStatus {
  static const int reserved = 1;
  static const int completed = 2;
  static const int noShow = 9;
}

/// 航线名单的分区：顾客区 / 待联系区。
enum BookingSection {
  customers("CUSTOMERS"),
  unconfirmed("UNCONFIRMED");

  const BookingSection(this.code);

  final String code;

  static BookingSection fromCode(String code) =>
      code == unconfirmed.code ? unconfirmed : customers;

  BookingSection get other => this == customers ? unconfirmed : customers;
}

/// 一条顾客预约摘要（列表、航线名单、搜索结果共用）。
@freezed
abstract class BookingSummary with _$BookingSummary {
  const BookingSummary._();

  const factory BookingSummary({
    required String bookingId,
    required int loadId,
    required String planeNo,
    required String customerName,
    String? birthday,
    String? email,
    String? phone,
    double? weight,
    required int bookingStatus,
    required int changeCount,
    required int cameraCount,
    required String groupId,
    String? groupName,
    required BookingSection section,
    required int revision,
    required DateTime startAt,
    required DateTime endAt,
  }) = _BookingSummary;

  /// 只有"已预约"的顾客能在顾客区 / 待联系区之间移动、能被修改。
  bool get isReserved => bookingStatus == BookingStatus.reserved;
}

/// 预约人填写的资料（编辑时整体提交）。
@freezed
abstract class ReserverInfo with _$ReserverInfo {
  const factory ReserverInfo({
    /// 1 双人伞（含手持摄影），2 双人伞（不含手持摄影）。
    required int course,
    required int cameraNumber,
    required String userName,
    String? userNameKana,
    String? phone,
    String? email,

    /// 1 男 / 2 女。
    int? gender,

    /// `yyyy-MM-dd`。
    String? birthDate,
    double? height,
    double? weight,
    String? bloodType,
    String? postalCode,
    String? address,
    String? emergencyContactName,
    String? emergencyContactPhone,

    /// 1 朋友 / 2 亲人 / 3 同事 / 4 其他。
    int? emergencyContactRelationship,
    String? emergencyContactAddress,

    /// 1 私家车 / 2 公共交通。
    int? transport,

    /// 备注（BB 字段名沿用 `otherDisease`）。
    String? otherDisease,
  }) = _ReserverInfo;
}

/// 顾客详情（BB `management/bookings/{id}`）。
@freezed
abstract class BookingDetails with _$BookingDetails {
  const factory BookingDetails({
    required BookingSummary booking,
    required ReserverInfo info,
    int? billingAmount,
    int? depositAmount,

    /// 1 未支付 / 2 已支付 / 3 退款中 / 4 已退款。
    int? depositStatus,
    required bool cancelDisabled,
  }) = _BookingDetails;
}

/// 人员备注（独立版本号，与预约本身的版本互不影响）。
@freezed
abstract class BookingRemarks with _$BookingRemarks {
  const factory BookingRemarks({
    required String content,
    required int revision,
  }) = _BookingRemarks;
}

/// 超过预约时间仍未签到的顾客。
@freezed
abstract class OverdueBooking with _$OverdueBooking {
  const factory OverdueBooking({
    required String bookingId,
    required String customerName,
    String? phone,
    required String planeNo,
    required int revision,
    required DateTime startAt,
  }) = _OverdueBooking;
}

/// 删除 / 取消航线前的服务端预览：会波及哪些顾客，以及提交删除要带的令牌。
@freezed
abstract class SlotDeletionPreview with _$SlotDeletionPreview {
  const factory SlotDeletionPreview({
    required int loadId,
    required int revision,
    required List<String> customerNames,
    required String token,

    /// `PHYSICAL` 表示物理删除。
    required bool physical,

    /// 0 = 物理删除；4 / 5 = 取消 / 删除标记。
    required int status,
  }) = _SlotDeletionPreview;
}

/// 编辑规则（对齐 CC `RemoteBookingEditor`）。
abstract final class BookingRules {
  static const int maxCameraNumber = 10;
  static const int maxChangeCount = 32767;
  static const int maxRemarksLength = 10000;

  /// 修改预约时可选的航线范围：今天起 7 天。
  static const int slotChoiceDays = 7;
}
