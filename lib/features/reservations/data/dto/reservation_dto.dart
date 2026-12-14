import "package:freezed_annotation/freezed_annotation.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "reservation_dto.freezed.dart";
part "reservation_dto.g.dart";

/// 时刻缺失时的兜底（理论上 BB 必返回）：取纪元，排序时沉底而不是崩溃。
DateTime _instant(String? iso) =>
    BusinessTime.parse(iso) ??
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

/// 预约航线（BB `SlotService.Slot`）。
@freezed
abstract class SlotDto with _$SlotDto {
  const SlotDto._();

  const factory SlotDto({
    required int loadId,
    @Default("") String planeNo,
    required String startAt,
    required String endAt,
    @Default(0) int capacity,
    @Default(0) int cameraCapacity,
    @Default(1) int status,
    @Default(1) int pricingDayType,
    required int revision,
    @Default(0) int bookedPeople,
    @Default(0) int bookedCamera,
    String? baseId,
    String? aircraftId,
    String? baseName,
    String? aircraftName,
  }) = _SlotDto;

  factory SlotDto.fromJson(Map<String, dynamic> json) =>
      _$SlotDtoFromJson(json);

  Slot toEntity() => Slot(
    loadId: loadId,
    planeNo: planeNo,
    startAt: _instant(startAt),
    endAt: _instant(endAt),
    capacity: capacity,
    cameraCapacity: cameraCapacity,
    status: status,
    pricingDayType: pricingDayType,
    revision: revision,
    bookedPeople: bookedPeople,
    bookedCamera: bookedCamera,
    baseId: baseId,
    aircraftId: aircraftId,
    baseName: baseName,
    aircraftName: aircraftName,
  );
}

/// 新建 / 修改航线请求体。
@freezed
abstract class SlotFormDto with _$SlotFormDto {
  const factory SlotFormDto({
    required String requestId,
    required String planeNo,
    required String startAt,
    required String endAt,
    required int capacity,
    required int cameraCapacity,
    required int status,
    required int pricingDayType,
    required int revision,
    String? baseId,
    String? aircraftId,
  }) = _SlotFormDto;

  factory SlotFormDto.fromJson(Map<String, dynamic> json) =>
      _$SlotFormDtoFromJson(json);

  factory SlotFormDto.fromDraft(SlotDraft draft, String requestId) =>
      SlotFormDto(
        requestId: requestId,
        planeNo: draft.planeNo,
        startAt: BusinessTime.toIso(draft.startAt),
        endAt: BusinessTime.toIso(draft.endAt),
        capacity: draft.capacity,
        cameraCapacity: draft.cameraCapacity,
        status: draft.open ? SlotRules.statusOpen : SlotRules.statusClosed,
        pricingDayType: draft.pricingDayType,
        revision: draft.revision,
        baseId: draft.baseId,
        aircraftId: draft.aircraftId,
      );
}

/// 删除航线请求体：带预览令牌，服务端据此确认"删的就是预览里那批人"。
@freezed
abstract class SlotDeleteDto with _$SlotDeleteDto {
  const factory SlotDeleteDto({
    required String requestId,
    required int revision,
    required String previewToken,
    required bool physical,
    int? deletionFlag,
  }) = _SlotDeleteDto;

  factory SlotDeleteDto.fromJson(Map<String, dynamic> json) =>
      _$SlotDeleteDtoFromJson(json);
}

/// 预约摘要（BB `BookingService.Summary`）。
@freezed
abstract class BookingSummaryDto with _$BookingSummaryDto {
  const BookingSummaryDto._();

  const factory BookingSummaryDto({
    required String bookingId,
    @Default(0) int loadId,
    @Default("") String planeNo,
    @Default("") String customerName,
    String? birthday,
    String? email,
    String? phone,
    double? weight,
    @Default(0) int bookingStatus,
    @Default(0) int changeCount,
    @Default(0) int cameraCount,
    @Default("") String groupId,
    String? groupName,
    @Default("CUSTOMERS") String section,
    required int revision,
    required String startAt,
    required String endAt,
  }) = _BookingSummaryDto;

  factory BookingSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$BookingSummaryDtoFromJson(json);

  BookingSummary toEntity() => BookingSummary(
    bookingId: bookingId,
    loadId: loadId,
    planeNo: planeNo,
    customerName: customerName,
    birthday: birthday,
    email: email,
    phone: phone,
    weight: weight,
    bookingStatus: bookingStatus,
    changeCount: changeCount,
    cameraCount: cameraCount,
    groupId: groupId,
    groupName: groupName,
    section: BookingSection.fromCode(section),
    revision: revision,
    startAt: _instant(startAt),
    endAt: _instant(endAt),
  );
}

/// 预约人资料（读写同形）。
@freezed
abstract class ReserverInfoDto with _$ReserverInfoDto {
  const ReserverInfoDto._();

  const factory ReserverInfoDto({
    @Default(1) int course,
    @Default(0) int cameraNumber,
    @Default("") String userName,
    String? userNameKana,
    String? phone,
    String? email,
    int? gender,
    String? birthDate,
    double? height,
    double? weight,
    String? bloodType,
    String? postalCode,
    String? address,
    String? emergencyContactName,
    String? emergencyContactPhone,
    int? emergencyContactRelationship,
    String? emergencyContactAddress,
    int? transport,
    String? otherDisease,
  }) = _ReserverInfoDto;

  factory ReserverInfoDto.fromJson(Map<String, dynamic> json) =>
      _$ReserverInfoDtoFromJson(json);

  factory ReserverInfoDto.fromEntity(ReserverInfo e) => ReserverInfoDto(
    course: e.course,
    cameraNumber: e.cameraNumber,
    userName: e.userName,
    userNameKana: e.userNameKana,
    phone: e.phone,
    email: e.email,
    gender: e.gender,
    birthDate: e.birthDate,
    height: e.height,
    weight: e.weight,
    bloodType: e.bloodType,
    postalCode: e.postalCode,
    address: e.address,
    emergencyContactName: e.emergencyContactName,
    emergencyContactPhone: e.emergencyContactPhone,
    emergencyContactRelationship: e.emergencyContactRelationship,
    emergencyContactAddress: e.emergencyContactAddress,
    transport: e.transport,
    otherDisease: e.otherDisease,
  );

  ReserverInfo toEntity() => ReserverInfo(
    course: course,
    cameraNumber: cameraNumber,
    userName: userName,
    userNameKana: userNameKana,
    phone: phone,
    email: email,
    gender: gender,
    birthDate: birthDate,
    height: height,
    weight: weight,
    bloodType: bloodType,
    postalCode: postalCode,
    address: address,
    emergencyContactName: emergencyContactName,
    emergencyContactPhone: emergencyContactPhone,
    emergencyContactRelationship: emergencyContactRelationship,
    emergencyContactAddress: emergencyContactAddress,
    transport: transport,
    otherDisease: otherDisease,
  );
}

/// 顾客详情。
@freezed
abstract class BookingDetailsDto with _$BookingDetailsDto {
  const BookingDetailsDto._();

  const factory BookingDetailsDto({
    required BookingSummaryDto booking,
    required ReserverInfoDto info,
    int? billingAmount,
    int? depositAmount,
    int? depositStatus,
    @Default(false) bool cancelDisabled,
  }) = _BookingDetailsDto;

  factory BookingDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$BookingDetailsDtoFromJson(json);

  BookingDetails toEntity() => BookingDetails(
    booking: booking.toEntity(),
    info: info.toEntity(),
    billingAmount: billingAmount,
    depositAmount: depositAmount,
    depositStatus: depositStatus,
    cancelDisabled: cancelDisabled,
  );
}

/// 修改预约请求体。[changeCount] 只有系统管理员提交（其他人不带该字段）。
@freezed
abstract class BookingEditDto with _$BookingEditDto {
  const factory BookingEditDto({
    required String requestId,
    required int revision,
    required int loadId,
    required ReserverInfoDto info,
    @JsonKey(includeIfNull: false) int? changeCount,
  }) = _BookingEditDto;

  factory BookingEditDto.fromJson(Map<String, dynamic> json) =>
      _$BookingEditDtoFromJson(json);
}

/// 超时未签到的顾客。
@freezed
abstract class OverdueBookingDto with _$OverdueBookingDto {
  const OverdueBookingDto._();

  const factory OverdueBookingDto({
    required String bookingId,
    @Default("") String customerName,
    String? phone,
    @Default("") String planeNo,
    required int revision,
    required String startAt,
  }) = _OverdueBookingDto;

  factory OverdueBookingDto.fromJson(Map<String, dynamic> json) =>
      _$OverdueBookingDtoFromJson(json);

  OverdueBooking toEntity() => OverdueBooking(
    bookingId: bookingId,
    customerName: customerName,
    phone: phone,
    planeNo: planeNo,
    revision: revision,
    startAt: _instant(startAt),
  );
}

/// 航线删除预览。
@freezed
abstract class SlotDeletionPreviewDto with _$SlotDeletionPreviewDto {
  const SlotDeletionPreviewDto._();

  const factory SlotDeletionPreviewDto({
    required SlotDto slot,
    @Default(<SlotDeletionMemberDto>[]) List<SlotDeletionMemberDto> members,
    required String token,
    @Default("") String mode,
    @Default(0) int status,
  }) = _SlotDeletionPreviewDto;

  factory SlotDeletionPreviewDto.fromJson(Map<String, dynamic> json) =>
      _$SlotDeletionPreviewDtoFromJson(json);

  SlotDeletionPreview toEntity() => SlotDeletionPreview(
    loadId: slot.loadId,
    revision: slot.revision,
    customerNames: members.map((m) => m.customerName).toList(),
    token: token,
    physical: mode == "PHYSICAL",
    status: status,
  );
}

@freezed
abstract class SlotDeletionMemberDto with _$SlotDeletionMemberDto {
  const factory SlotDeletionMemberDto({
    required String bookingId,
    @Default("") String customerName,
  }) = _SlotDeletionMemberDto;

  factory SlotDeletionMemberDto.fromJson(Map<String, dynamic> json) =>
      _$SlotDeletionMemberDtoFromJson(json);
}
