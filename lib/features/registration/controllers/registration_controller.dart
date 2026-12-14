import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/registration/data/index.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/shared/utils/index.dart";

part "registration_controller.freezed.dart";
part "registration_controller.g.dart";

@riverpod
RegistrationRepository registrationRepository(Ref ref) =>
    RegistrationRepository(
      RegistrationRemoteDataSource(ref.watch(dioClientProvider)),
    );

/// 一位游客的现场记录 + 其预约资料。
@freezed
abstract class RegistrationRecord with _$RegistrationRecord {
  const factory RegistrationRecord({
    required Participation participation,
    required BookingDetails booking,
  }) = _RegistrationRecord;
}

/// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
/// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
///
/// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。
@riverpod
class RegistrationController extends _$RegistrationController {
  @override
  Future<RegistrationRecord> build(String participationId) async {
    final participation = await _repo.participation(participationId);
    final booking = await _repo.booking(participation.bookingId);
    return RegistrationRecord(participation: participation, booking: booking);
  }

  RegistrationRepository get _repo => ref.read(registrationRepositoryProvider);
  Participation get _current => state.requireValue.participation;

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> _apply(Participation next, {bool reloadBooking = false}) async {
    final booking = reloadBooking
        ? await _repo.booking(next.bookingId)
        : state.requireValue.booking;
    state = AsyncData(
      RegistrationRecord(participation: next, booking: booking),
    );
  }

  /// 已缴、书类已确认且仍在「到场」时放行入池（修正资料后的重签复用原付款）。
  Future<Participation> _admitIfReady(Participation p) async {
    if (p.paid &&
        p.documentsConfirmed &&
        p.state == ParticipationState.arrived) {
      return _repo.admit(p, requestId: newRequestId());
    }
    return p;
  }

  /// 退出后继续登记（同扫码接口）。
  Future<void> resume(String requestId) async {
    final next = await _repo.scan(
      requestId: requestId,
      bookingId: _current.bookingId,
    );
    await _apply(next);
  }

  /// 确认现场体重并覆盖预约体重；之后须重新确认文书与签名。
  Future<void> confirmWeight(double weightKg, String requestId) async {
    final next = await _repo.confirmWeight(
      _current,
      requestId: requestId,
      weightKg: weightKg,
    );
    await _apply(next, reloadBooking: true);
  }

  /// 现场资料修正（不改套餐 / 航线）。
  Future<void> correctProfile(ReserverInfo info, String requestId) async {
    final next = await _repo.correctProfile(
      _current,
      requestId: requestId,
      bookingRevision: state.requireValue.booking.booking.revision,
      info: info,
    );
    await _apply(next, reloadBooking: true);
  }

  /// 上传四份文件 → 确认书类 → 条件满足时放行。
  ///
  /// 文件 id 与 [requestId] 由确认页持有：内容不变的重试复用，避免服务端重复入库。
  Future<void> submitConsent({
    required List<ConsentFile> files,
    required ConsentFormDto Function(int revision) form,
  }) async {
    final bookingId = _current.bookingId;
    for (final file in files) {
      await _repo.uploadDocument(bookingId, file);
    }
    final confirmed = await _repo.confirmDocuments(
      _current.participationId,
      form(_current.revision),
    );
    await _apply(await _admitIfReady(confirmed));
  }

  /// 确认已缴 / 撤销付款（退款）。确认已缴后条件满足即放行。
  Future<void> setPaid(bool paid, String requestId) async {
    final next = await _repo.setPaid(
      _current,
      requestId: requestId,
      paid: paid,
    );
    await _apply(paid ? await _admitIfReady(next) : next);
  }
}

/// 当前语言发布的登记条款。
@riverpod
Future<CheckinTerms> checkinTerms(Ref ref, String locale) =>
    ref.watch(registrationRepositoryProvider).terms(locale);

/// 预约的礼品券结算（没有礼品券为 null）。
@riverpod
Future<GiftSettlement?> giftSettlement(Ref ref, String bookingId) =>
    ref.watch(registrationRepositoryProvider).giftCard(bookingId);
