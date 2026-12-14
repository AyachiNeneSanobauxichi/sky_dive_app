import "package:flutter/material.dart";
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
/// 人员备注就地保存；已完成的顾客可进入素材交付。
// TODO(registration): 当天有效预约的「手动登记」随登记模块接入。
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
  bool _expanded = false;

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
    required bool canDelete,
    required bool canMedia,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final details = view.details;
    final booking = details.booking;
    final info = details.info;
    String? measure(double? v) => v == null
        ? null
        : (v == v.roundToDouble() ? v.toInt().toString() : v.toString());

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
              child: Card(
                margin: EdgeInsets.zero,
                child: Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () => setState(() => _expanded = !_expanded),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          SkySemanticSpacing.cardPadding,
                          SkySpacing.s12,
                          SkySpacing.s4,
                          SkySpacing.s12,
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: CustomerLabel(
                                name: booking.customerName,
                                group: booking.groupName,
                                cameras: info.cameraNumber,
                                status: booking.bookingStatus,
                                gender: info.gender,
                              ),
                            ),
                            SizedBox.square(
                              dimension: SkyControlSize.minTapTarget,
                              child: Icon(
                                _expanded
                                    ? LucideIcons.chevronUp
                                    : LucideIcons.chevronDown,
                                size: SkyIconSize.md,
                                semanticLabel: _expanded
                                    ? l10n.bookingCollapse
                                    : l10n.bookingExpand,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    AnimatedSize(
                      duration: SkyMotion.fast,
                      curve: SkyMotion.standard,
                      child: _expanded
                          ? Padding(
                              padding: const EdgeInsets.fromLTRB(
                                SkySemanticSpacing.cardPadding,
                                0,
                                SkySemanticSpacing.cardPadding,
                                SkySpacing.s12,
                              ),
                              child: Column(
                                children: <Widget>[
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
                                  InfoRow(
                                    l10n.slotCode,
                                    booking.loadId.toString(),
                                  ),
                                  InfoRow(
                                    l10n.bookingDate,
                                    "${BusinessTime.formatDate(booking.startAt, locale)} "
                                    "${BusinessTime.formatTime(booking.startAt, locale)}",
                                  ),
                                  InfoRow(
                                    l10n.bookingBillingAmount,
                                    details.billingAmount?.toString() ??
                                        l10n.commonPending,
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          InfoSection(
            title: l10n.bookingCourse,
            children: <Widget>[
              InfoRow(l10n.bookingCourse, courseLabel(info.cameraNumber, l10n)),
              InfoRow(l10n.bookingCameraOption, info.cameraNumber.toString()),
              InfoRow(
                l10n.bookingStatus,
                bookingStatusLabel(booking.bookingStatus, l10n),
              ),
              InfoRow(
                l10n.depositStatus,
                depositLabel(details.depositStatus, l10n),
              ),
            ],
          ),
          InfoSection(
            title: l10n.bookingPersonalInfo,
            children: <Widget>[
              InfoRow(l10n.bookingName, info.userName),
              InfoRow(l10n.bookingNameKana, info.userNameKana),
              InfoRow(l10n.bookingPhone, info.phone),
              InfoRow(l10n.bookingEmail, info.email),
              InfoRow(l10n.bookingBirthday, info.birthDate),
              if (info.gender != null)
                InfoRow(
                  l10n.bookingGender,
                  info.gender == 1
                      ? l10n.profileGenderMale
                      : l10n.profileGenderFemale,
                ),
              InfoRow(l10n.profileHeight, measure(info.height)),
              InfoRow(l10n.profileWeight, measure(info.weight)),
              InfoRow(l10n.bookingBloodType, info.bloodType),
              InfoRow(l10n.bookingPostalCode, info.postalCode),
              InfoRow(l10n.bookingAddress, info.address),
            ],
          ),
          InfoSection(
            title: l10n.bookingEmergency,
            children: <Widget>[
              InfoRow(l10n.emergencyName, info.emergencyContactName),
              InfoRow(l10n.emergencyPhone, info.emergencyContactPhone),
              if (info.emergencyContactRelationship != null)
                InfoRow(
                  l10n.emergencyRelationship,
                  relationshipLabel(info.emergencyContactRelationship, l10n),
                ),
              InfoRow(l10n.emergencyAddress, info.emergencyContactAddress),
            ],
          ),
          InfoSection(
            title: null,
            children: <Widget>[
              InfoRow(
                l10n.bookingTransport,
                info.transport == null
                    ? null
                    : transportLabel(info.transport!, l10n),
              ),
              InfoRow(l10n.bookingNotes, info.otherDisease),
            ],
          ),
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
const int _remarkLines = 3;
