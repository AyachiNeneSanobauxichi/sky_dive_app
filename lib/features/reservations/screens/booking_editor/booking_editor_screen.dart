import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 修改预约（对齐 CC `RemoteBookingEditView`）。
///
/// 只有「已预约」状态可改；变更次数仅超级管理员可改；航线只能在今天起 7 天内选。
/// 同内容重试复用 requestId，内容变了才换新的。
class BookingEditorScreen extends ConsumerStatefulWidget {
  const BookingEditorScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  ConsumerState<BookingEditorScreen> createState() =>
      _BookingEditorScreenState();
}

class _BookingEditorScreenState extends ConsumerState<BookingEditorScreen> {
  final _changeCount = TextEditingController();
  ReserverInfoEditing? _info;

  bool _dirty = false;
  bool _saving = false;
  String? _error;

  late int _loadId;
  int _cameras = 0;

  String? _requestId;
  Object? _attempted;

  @override
  void dispose() {
    _changeCount.dispose();
    _info?.dispose();
    super.dispose();
  }

  void _initialize(BookingDetails details) {
    _info = ReserverInfoEditing(details.info);
    _loadId = details.booking.loadId;
    _cameras = details.info.cameraNumber;
    _changeCount.text = details.booking.changeCount.toString();
  }

  void _touch() => setState(() => _dirty = true);

  Future<void> _save(BookingDetails details, bool superAdmin) async {
    final l10n = AppLocalizations.of(context);
    final changeCount = int.tryParse(_changeCount.text.trim());
    final edited = _info!.apply(details.info);
    if (edited == null ||
        (superAdmin &&
            (changeCount == null ||
                changeCount < 0 ||
                changeCount > BookingRules.maxChangeCount))) {
      HapticFeedback.mediumImpact();
      setState(() => _error = l10n.commonMissingRequired);
      return;
    }
    // 课程由摄影数量决定：有手持摄影即课程 1。
    final info = edited.copyWith(
      course: _cameras > 0 ? 1 : 2,
      cameraNumber: _cameras,
    );
    final count = superAdmin ? changeCount : null;
    final fingerprint = (info, _loadId, count);
    if (fingerprint != _attempted || _requestId == null) {
      _attempted = fingerprint;
      _requestId = newRequestId();
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(bookingControllerProvider(widget.bookingId).notifier)
          .saveBooking(
            loadId: _loadId,
            info: info,
            changeCount: count,
            requestId: _requestId!,
          );
      if (!mounted) return;
      SkyToast.success(context, l10n.bookingSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      setState(() {
        _saving = false;
        _error = localizedFailureMessage(error, l10n);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(bookingControllerProvider(widget.bookingId));
    final superAdmin = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.account.isSuperAdministrator ?? false,
      ),
    );
    final view = state.value;
    if (_info == null && view != null) _initialize(view.details);

    final Widget body;
    if (view == null && state.hasError) {
      body = Padding(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        child: SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () =>
              ref.invalidate(bookingControllerProvider(widget.bookingId)),
        ),
      );
    } else if (view == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(title: Text(BoneMock.name)),
          ],
        ),
      );
    } else if (view.details.booking.bookingStatus != BookingStatus.reserved) {
      body = SkyEmptyState(
        icon: LucideIcons.lock,
        title: l10n.bookingTitle,
        description: l10n.bookingHint,
      );
    } else {
      body = _form(context, view.details, superAdmin);
    }

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.commonEdit)),
        body: body,
      ),
    );
  }

  Widget _form(BuildContext context, BookingDetails details, bool superAdmin) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final choices = ref.watch(slotChoicesProvider).value ?? const <Slot>[];
    final booking = details.booking;
    String slotLabel(DateTime at, String planeNo) =>
        "${BusinessTime.formatMonthDayTime(at, locale)} · $planeNo";
    // 当前航线不在 7 天内时也保留为可选项，避免下拉框无值。
    final slots = <(int, String)>[
      if (!choices.any((s) => s.loadId == booking.loadId))
        (booking.loadId, slotLabel(booking.startAt, booking.planeNo)),
      for (final s in choices) (s.loadId, slotLabel(s.startAt, s.planeNo)),
    ];

    Widget picker(
      String label,
      int value,
      List<(int, String)> items,
      ValueChanged<int> onPicked,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: DropdownButtonFormField<int>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: <DropdownMenuItem<int>>[
          for (final (v, text) in items)
            DropdownMenuItem<int>(value: v, child: Text(text)),
        ],
        onChanged: _saving
            ? null
            : (v) {
                if (v == null) return;
                onPicked(v);
                _touch();
              },
      ),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: TextField(
            controller: _changeCount,
            enabled: superAdmin && !_saving,
            onChanged: (_) => _touch(),
            onTapOutside: skyDismissKeyboardOnTapOutside,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.bookingChangeCount),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            top: SkySpacing.s8,
            bottom: SkySemanticSpacing.itemGap,
          ),
          child: Text(l10n.bookingSlot, style: theme.textTheme.titleSmall),
        ),
        picker(l10n.bookingSlot, _loadId, slots, (v) => _loadId = v),
        picker(l10n.bookingCameraCount, _cameras, <(int, String)>[
          for (var i = 0; i <= BookingRules.maxCameraNumber; i++)
            (i, i.toString()),
        ], (v) => _cameras = v),
        InfoRow(l10n.bookingCourse, courseLabel(_cameras, l10n)),
        ReserverInfoFields(
          editing: _info!,
          enabled: !_saving,
          onChanged: _touch,
        ),
        if (_error != null) ...<Widget>[
          AuthNotice(message: _error!),
          const SizedBox(height: SkySemanticSpacing.itemGap),
        ],
        SkyButton(
          label: l10n.commonSave,
          isLoading: _saving,
          onPressed: () => _save(details, superAdmin),
        ),
      ],
    );
  }
}

const int _skeletonRows = 10;
