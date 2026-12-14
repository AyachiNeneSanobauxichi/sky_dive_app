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
  final _name = TextEditingController();
  final _kana = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _birthday = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _blood = TextEditingController();
  final _postal = TextEditingController();
  final _address = TextEditingController();
  final _emName = TextEditingController();
  final _emPhone = TextEditingController();
  final _emAddress = TextEditingController();
  final _notes = TextEditingController();

  List<TextEditingController> get _controllers => <TextEditingController>[
    _changeCount,
    _name,
    _kana,
    _phone,
    _email,
    _birthday,
    _height,
    _weight,
    _blood,
    _postal,
    _address,
    _emName,
    _emPhone,
    _emAddress,
    _notes,
  ];

  bool _initialized = false;
  bool _dirty = false;
  bool _saving = false;
  String? _error;

  late int _loadId;
  int _cameras = 0;
  int? _gender;
  int? _relationship;
  int? _transport;

  String? _requestId;
  Object? _attempted;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _initialize(BookingDetails details) {
    _initialized = true;
    final info = details.info;
    _loadId = details.booking.loadId;
    _cameras = info.cameraNumber;
    _gender = info.gender;
    _relationship = info.emergencyContactRelationship;
    _transport = info.transport;
    _changeCount.text = details.booking.changeCount.toString();
    _name.text = info.userName;
    _kana.text = info.userNameKana ?? "";
    _phone.text = info.phone ?? "";
    _email.text = info.email ?? "";
    _birthday.text = info.birthDate ?? "";
    _height.text = _number(info.height);
    _weight.text = _number(info.weight);
    _blood.text = info.bloodType ?? "";
    _postal.text = info.postalCode ?? "";
    _address.text = info.address ?? "";
    _emName.text = info.emergencyContactName ?? "";
    _emPhone.text = info.emergencyContactPhone ?? "";
    _emAddress.text = info.emergencyContactAddress ?? "";
    _notes.text = info.otherDisease ?? "";
  }

  static String _number(double? v) => v == null
      ? ""
      : (v == v.roundToDouble() ? v.toInt().toString() : v.toString());

  static String? _text(TextEditingController c) {
    final v = c.text.trim();
    return v.isEmpty ? null : v;
  }

  void _touch() {
    if (!_dirty) setState(() => _dirty = true);
  }

  Future<void> _pickBirthday() async {
    final current = BusinessTime.dateOf(_birthday.text.trim());
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(now.year - _defaultAge),
      firstDate: DateTime(_minBirthYear),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() {
      _birthday.text = BusinessTime.keyOf(picked);
      _dirty = true;
    });
  }

  Future<void> _save(BookingDetails details, bool superAdmin) async {
    final l10n = AppLocalizations.of(context);
    final changeCount = int.tryParse(_changeCount.text.trim());
    final name = _text(_name);
    if (name == null ||
        (superAdmin &&
            (changeCount == null ||
                changeCount < 0 ||
                changeCount > BookingRules.maxChangeCount))) {
      HapticFeedback.mediumImpact();
      setState(() => _error = l10n.commonMissingRequired);
      return;
    }
    final info = details.info.copyWith(
      // 课程由摄影数量决定：有手持摄影即课程 1。
      course: _cameras > 0 ? 1 : 2,
      cameraNumber: _cameras,
      userName: name,
      userNameKana: _text(_kana),
      phone: _text(_phone),
      email: _text(_email),
      gender: _gender,
      birthDate: _text(_birthday),
      height: double.tryParse(_height.text.trim()),
      weight: double.tryParse(_weight.text.trim()),
      bloodType: _text(_blood),
      postalCode: _text(_postal),
      address: _text(_address),
      emergencyContactName: _text(_emName),
      emergencyContactPhone: _text(_emPhone),
      emergencyContactRelationship: _relationship,
      emergencyContactAddress: _text(_emAddress),
      transport: _transport,
      otherDisease: _text(_notes),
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
    if (!_initialized && view != null) _initialize(view.details);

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
    final choices = ref.watch(slotChoicesProvider);
    final booking = details.booking;
    // 当前航线不在 7 天内时也保留为可选项，避免下拉框无值。
    final slots = <(int, String)>[
      if (!(choices.value ?? const <Slot>[]).any((s) => s.loadId == _loadId))
        (
          booking.loadId,
          "${BusinessTime.formatMonthDayTime(booking.startAt, locale)} · ${booking.planeNo}",
        ),
      for (final s in choices.value ?? const <Slot>[])
        (
          s.loadId,
          "${BusinessTime.formatMonthDayTime(s.startAt, locale)} · ${s.planeNo}",
        ),
    ];

    Widget field(
      TextEditingController c,
      String label, {
      TextInputType? keyboard,
      int? maxLength,
      bool enabled = true,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextField(
        controller: c,
        enabled: enabled && !_saving,
        onChanged: (_) => _touch(),
        onTapOutside: skyDismissKeyboardOnTapOutside,
        keyboardType: keyboard,
        maxLength: maxLength,
        decoration: InputDecoration(labelText: label),
      ),
    );

    Widget picker<T>(
      String label,
      T? value,
      List<(T, String)> items,
      ValueChanged<T?> onChanged,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: <DropdownMenuItem<T>>[
          for (final (v, text) in items)
            DropdownMenuItem<T>(value: v, child: Text(text)),
        ],
        onChanged: _saving
            ? null
            : (v) => setState(() {
                onChanged(v);
                _dirty = true;
              }),
      ),
    );

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(
        top: SkySpacing.s8,
        bottom: SkySemanticSpacing.itemGap,
      ),
      child: Text(text, style: theme.textTheme.titleSmall),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        field(
          _changeCount,
          l10n.bookingChangeCount,
          keyboard: TextInputType.number,
          enabled: superAdmin,
        ),
        heading(l10n.bookingSlot),
        picker<int>(
          l10n.bookingSlot,
          _loadId,
          slots,
          (v) => _loadId = v ?? _loadId,
        ),
        picker<int>(l10n.bookingCameraCount, _cameras, <(int, String)>[
          for (var i = 0; i <= BookingRules.maxCameraNumber; i++)
            (i, i.toString()),
        ], (v) => _cameras = v ?? 0),
        InfoRow(l10n.bookingCourse, courseLabel(_cameras, l10n)),
        heading(l10n.bookingPersonalInfo),
        field(_name, l10n.bookingName),
        field(_kana, l10n.bookingNameKana),
        field(_phone, l10n.bookingPhone, keyboard: TextInputType.phone),
        field(_email, l10n.bookingEmail, keyboard: TextInputType.emailAddress),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: TextField(
            controller: _birthday,
            readOnly: true,
            enabled: !_saving,
            onTap: _pickBirthday,
            decoration: InputDecoration(
              labelText: l10n.bookingBirthday,
              suffixIcon: const Icon(
                LucideIcons.calendar,
                size: SkyIconSize.md,
              ),
            ),
          ),
        ),
        picker<int>(l10n.bookingGender, _gender, <(int, String)>[
          (1, l10n.profileGenderMale),
          (2, l10n.profileGenderFemale),
        ], (v) => _gender = v),
        field(
          _height,
          l10n.profileHeight,
          keyboard: const TextInputType.numberWithOptions(decimal: true),
        ),
        field(
          _weight,
          l10n.profileWeight,
          keyboard: const TextInputType.numberWithOptions(decimal: true),
        ),
        field(_blood, l10n.bookingBloodType),
        field(_postal, l10n.bookingPostalCode, keyboard: TextInputType.number),
        field(_address, l10n.bookingAddress),
        heading(l10n.bookingEmergency),
        field(_emName, l10n.emergencyName),
        field(_emPhone, l10n.emergencyPhone, keyboard: TextInputType.phone),
        picker<int>(l10n.emergencyRelationship, _relationship, <(int, String)>[
          for (final (i, label) in relationshipLabels(l10n).indexed)
            (i + 1, label),
        ], (v) => _relationship = v),
        field(_emAddress, l10n.emergencyAddress),
        heading(l10n.bookingTransport),
        picker<int>(l10n.bookingTransport, _transport, <(int, String)>[
          (1, transportLabel(1, l10n)),
          (2, transportLabel(2, l10n)),
        ], (v) => _transport = v),
        field(_notes, l10n.bookingNotes),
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
const int _defaultAge = 30;
const int _minBirthYear = 1900;
