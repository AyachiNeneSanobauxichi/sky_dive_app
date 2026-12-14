import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 顾客详情（对齐 CC `RemoteBookingDetailView`）。
///
/// 摘要卡可展开预约信息、可滑动取消 / 删除；课程、个人信息、紧急联系人只读；
/// 人员备注就地保存；已完成的顾客可进入素材交付；
/// 当天有效预约可「手动登记」（无二维码时），成功后进入登记详情。
class BookingDetailScreen extends ConsumerStatefulWidget {
  const BookingDetailScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  ConsumerState<BookingDetailScreen> createState() =>
      _BookingDetailScreenState();
}

class _BookingDetailScreenState extends ConsumerState<BookingDetailScreen> {
  final _remarks = TextEditingController();
  int? _remarksRevision;
  bool _savingRemarks = false;
  bool _deleting = false;
  bool _registering = false;

  /// 手动登记请求号：失败重试复用，成功后才换新的。
  String? _registrationRequestId;

  BookingController get _controller =>
      ref.read(bookingControllerProvider(widget.bookingId).notifier);

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  /// 服务端备注版本变化（首次加载 / 保存后 / 刷新）时同步到输入框。
  void _syncRemarks(BookingRemarks remarks) {
    if (_remarksRevision == remarks.revision) return;
    _remarksRevision = remarks.revision;
    _remarks.text = remarks.content;
  }

  Future<void> _saveRemarks() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _savingRemarks = true);
    try {
      await _controller.saveRemarks(_remarks.text);
      if (mounted) SkyToast.success(context, l10n.bookingRemarksSaved);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _savingRemarks = false);
    }
  }

  Future<void> _register() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _registering = true);
    try {
      _registrationRequestId ??= newRequestId();
      final participationId = await _controller.register(
        _registrationRequestId!,
      );
      _registrationRequestId = null;
      if (!mounted) return;
      HapticFeedback.lightImpact();
      context.push(
        context.childLocation(<String>[
          RoutePath.participationsSegment,
          participationId,
        ]),
      );
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _registering = false);
    }
  }

  Future<void> _delete(DeletionMode mode) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _deleting = true);
    try {
      await _controller.delete(mode);
      if (!mounted) return;
      SkyToast.success(context, l10n.deletionDone);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _deleting = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(bookingControllerProvider(widget.bookingId));
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String module, [String op = "use"]) =>
        session?.allows(module, op) ?? false;
    final view = state.value;
    if (view != null) _syncRemarks(view.remarks);

    final canEdit =
        view != null &&
        view.details.booking.bookingStatus == BookingStatus.reserved &&
        allows("reservations", "modify");

    final Widget body;
    if (view == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () =>
                ref.invalidate(bookingControllerProvider(widget.bookingId)),
          ),
        ],
      );
    } else if (view == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            CustomerLabel(name: BoneMock.name, cameras: 0, status: 1),
            for (var i = 0; i < _skeletonRows; i++)
              InfoRow(BoneMock.words(1), BoneMock.words(2)),
          ],
        ),
      );
    } else {
      body = _content(
        context,
        view,
        canModify: allows("reservations", "modify"),
        canRegister: allows("registration", "add"),
        canDelete: allows("reservations", "delete") && !_deleting,
        canMedia:
            view.details.booking.bookingStatus == BookingStatus.completed &&
            allows("flights") &&
            allows("flights", "executedUse"),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.bookingTitle),
        actions: <Widget>[
          if (canEdit)
            TextButton(
              onPressed: () => context.push(
                context.childLocation(<String>[RoutePath.bookingEditSegment]),
              ),
              child: Text(l10n.commonEdit),
            ),
        ],
      ),
      body: body,
    );
  }

  Widget _content(
    BuildContext context,
    BookingView view, {
    required bool canModify,
    required bool canRegister,
    required bool canDelete,
    required bool canMedia,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final details = view.details;
    final booking = details.booking;
    final info = details.info;

    return RefreshIndicator(
      onRefresh: () => _controller.refresh().catchError((Object _) {
        // 失败由页面错误态展示。
      }),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(SkyRadius.card),
            child: DeletionSwipe(
              scope: DeletionScope.cancellation,
              enabled: canDelete,
              onDelete: _delete,
              child: ExpandableSummaryCard(
                header: CustomerLabel(
                  name: booking.customerName,
                  group: booking.groupName,
                  cameras: info.cameraNumber,
                  status: booking.bookingStatus,
                  gender: info.gender,
                ),
                details: <Widget>[
                  InfoRow(l10n.bookingGroup, booking.groupName),
                  InfoRow(
                    l10n.bookingCancelFlag,
                    details.cancelDisabled
                        ? l10n.bookingCannotCancel
                        : l10n.bookingCanCancel,
                  ),
                  InfoRow(
                    l10n.bookingChangeCount,
                    booking.changeCount.toString(),
                  ),
                  InfoRow(l10n.slotCode, booking.loadId.toString()),
                  InfoRow(
                    l10n.bookingDate,
                    "${BusinessTime.formatDate(booking.startAt, locale)} "
                    "${BusinessTime.formatTime(booking.startAt, locale)}",
                  ),
                  InfoRow(
                    l10n.bookingBillingAmount,
                    details.billingAmount?.toString() ?? l10n.commonPending,
                  ),
                ],
              ),
            ),
          ),
          if (canRegister) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkyButton(
              label: l10n.manualRegistration,
              icon: LucideIcons.userPlus,
              isLoading: _registering,
              // 仅限当天、已预约或爽约的预约（对齐 CC）。
              onPressed:
                  _deleting ||
                      !_registrable.contains(booking.bookingStatus) ||
                      BusinessTime.dayKey(booking.startAt) !=
                          BusinessTime.todayKey()
                  ? null
                  : _register,
            ),
            const SizedBox(height: SkySpacing.s8),
            Text(
              l10n.manualRegistrationHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          BookingInfoSections(details: details),
          Text(l10n.bookingRemarks, style: theme.textTheme.titleSmall),
          const SizedBox(height: SkySpacing.s8),
          TextField(
            controller: _remarks,
            enabled: canModify && !_savingRemarks,
            onChanged: (_) => setState(() {}),
            onTapOutside: skyDismissKeyboardOnTapOutside,
            minLines: _remarkLines,
            maxLines: null,
            maxLength: BookingRules.maxRemarksLength,
            keyboardType: TextInputType.multiline,
          ),
          if (canModify)
            Align(
              alignment: Alignment.centerRight,
              child: SkyButton(
                label: l10n.commonSave,
                size: SkyButtonSize.small,
                isFullWidth: false,
                isLoading: _savingRemarks,
                onPressed: _remarks.text == view.remarks.content
                    ? null
                    : _saveRemarks,
              ),
            ),
          if (canMedia) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            SkyOptionTile(
              icon: LucideIcons.image,
              label: l10n.mediaTitle,
              onTap: () => context.push(
                context.childLocation(<String>[RoutePath.bookingMediaSegment]),
              ),
            ),
          ],
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          Text(
            l10n.bookingHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

const int _skeletonRows = 8;
const Set<int> _registrable = <int>{
  BookingStatus.reserved,
  BookingStatus.noShow,
};
const int _remarkLines = 3;
