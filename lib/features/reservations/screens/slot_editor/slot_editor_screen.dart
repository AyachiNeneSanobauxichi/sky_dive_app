import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 新建 / 修改航线（对齐 CC `RemoteSlotEditor`）。[loadId] 为 null 时新建。
///
/// - 关闭只停止新预约，不取消已有预约；
/// - 已有预约的航线不能改日期时间（需新建航线再移动顾客）；
/// - 没有 `reservations.unlimited` 时日期只能在今天前后 7 天；
/// - 同一份内容重试复用请求号，改了内容才换新号。
class SlotEditorScreen extends ConsumerStatefulWidget {
  const SlotEditorScreen({super.key, this.loadId});

  final int? loadId;

  @override
  ConsumerState<SlotEditorScreen> createState() => _SlotEditorScreenState();
}

class _SlotEditorScreenState extends ConsumerState<SlotEditorScreen> {
  final _capacity = TextEditingController();
  final _camera = TextEditingController();

  bool _initialized = false;
  bool _dirty = false;
  bool _saving = false;
  String? _error;

  late DateTime _start;
  late Duration _duration;
  bool _open = true;
  PricingDayType _pricing = PricingDayType.automatic;
  String? _baseId;
  String? _aircraftId;

  String? _requestId;
  SlotDraft? _attempted;

  @override
  void dispose() {
    _capacity.dispose();
    _camera.dispose();
    super.dispose();
  }

  void _initialize(Slot? slot, FlightOptions options) {
    _initialized = true;
    final filterFrom = ref.read(reservationFilterControllerProvider).from;
    _start =
        slot?.startAt ??
        BusinessTime.instantAt(filterFrom, SlotRules.defaultHour, 0) ??
        DateTime.now();
    _duration = slot == null
        ? SlotRules.defaultDuration
        : slot.endAt.difference(slot.startAt);
    _open = slot?.isOpen ?? true;
    _pricing =
        PricingDayType.fromCode(slot?.pricingDayType ?? 0) ??
        PricingDayType.automatic;
    _capacity.text = (slot?.capacity ?? SlotRules.defaultCapacity).toString();
    _camera.text = (slot?.cameraCapacity ?? SlotRules.defaultCameraCapacity)
        .toString();
    _baseId =
        slot?.baseId ??
        _defaultOption(options.bases, FlightRules.defaultBaseName);
    _aircraftId =
        slot?.aircraftId ??
        _defaultOption(options.aircraft, FlightRules.defaultAircraftName);
  }

  static String? _defaultOption(List<OperationalOption> options, String name) =>
      options
          .where((o) => o.name.toLowerCase() == name.toLowerCase())
          .map((o) => o.id)
          .firstOrNull ??
      options.firstOrNull?.id;

  /// 新建时的航班代号预览：`yyyyMMddHHmm`（东京时间，保存后以服务端为准）。
  String get _loadCodePreview =>
      DateFormat("yyyyMMddHHmm").format(BusinessTime.wall(_start));

  /// 无 `unlimited` 权限时的可选日期范围（东京日历日）。
  (DateTime, DateTime)? _dateRange(bool unlimited) {
    if (unlimited) return null;
    final today = BusinessTime.dateOf(BusinessTime.todayKey())!;
    return (
      today.subtract(const Duration(days: SlotRules.limitedDaysBefore)),
      today.add(const Duration(days: SlotRules.limitedDaysAfter)),
    );
  }

  Future<void> _pickDate(bool unlimited) async {
    final range = _dateRange(unlimited);
    final wall = BusinessTime.wall(_start);
    final current = DateTime(wall.year, wall.month, wall.day);
    final first = range?.$1 ?? DateTime(_minYear);
    final last = range?.$2 ?? DateTime(_maxYear);
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(first)
          ? first
          : (current.isAfter(last) ? last : current),
      firstDate: first,
      lastDate: last,
    );
    if (picked == null) return;
    final next = BusinessTime.instantAt(
      BusinessTime.keyOf(picked),
      wall.hour,
      wall.minute,
    );
    if (next == null) return;
    setState(() {
      _start = next;
      _dirty = true;
    });
  }

  Future<void> _pickTime() async {
    final wall = BusinessTime.wall(_start);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: wall.hour, minute: wall.minute),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null) return;
    final next = BusinessTime.instantAt(
      BusinessTime.keyOf(wall),
      picked.hour,
      picked.minute,
    );
    if (next == null) return;
    setState(() {
      _start = next;
      _dirty = true;
    });
  }

  Future<void> _save(Slot? slot) async {
    final l10n = AppLocalizations.of(context);
    final capacity = int.tryParse(_capacity.text.trim());
    final camera = int.tryParse(_camera.text.trim());
    if (capacity == null ||
        capacity < 1 ||
        capacity > SlotRules.maxCapacity ||
        camera == null ||
        camera < 0 ||
        camera > SlotRules.maxCameraCapacity ||
        (slot == null && (_baseId == null || _aircraftId == null))) {
      HapticFeedback.mediumImpact();
      setState(() => _error = l10n.commonMissingRequired);
      return;
    }
    final draft = SlotDraft(
      // 新建时沿用 CC：机型 id 前 8 位作为机号；修改保持原机号。
      planeNo:
          slot?.planeNo ??
          (_aircraftId ?? "")
              .padRight(_planeNoLength)
              .substring(0, _planeNoLength),
      startAt: _start,
      endAt: _start.add(_duration),
      capacity: capacity,
      cameraCapacity: camera,
      open: _open,
      pricingDayType: _pricing.code,
      revision: slot?.revision ?? 0,
      baseId: _baseId,
      aircraftId: _aircraftId,
    );
    if (draft != _attempted || _requestId == null) {
      _attempted = draft;
      _requestId = newRequestId();
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(reservationBoardControllerProvider.notifier)
          .saveSlot(
            loadId: widget.loadId,
            draft: draft,
            requestId: _requestId!,
          );
      if (!mounted) return;
      SkyToast.success(context, l10n.slotSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = localizedFailureMessage(error, l10n);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loadId = widget.loadId;
    final options = ref.watch(flightOptionsProvider);
    final slot = loadId == null
        ? null
        : ref.watch(slotByLoadIdProvider(loadId));
    final unlimited = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("reservations", "unlimited") ??
            false,
      ),
    );

    if (!_initialized && options.hasValue && (loadId == null || slot != null)) {
      _initialize(slot, options.requireValue);
    }

    final Widget body;
    if (loadId != null && slot == null && !_initialized) {
      body = SkyEmptyState(
        icon: LucideIcons.calendarX,
        title: l10n.slotEdit,
        description: l10n.slotNotFound,
      );
    } else if (!_initialized && options.hasError) {
      body = Padding(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        child: SkyRetryCard(
          message: localizedFailureMessage(options.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: options.isLoading,
          onRetry: () => ref.invalidate(flightOptionsProvider),
        ),
      );
    } else if (!_initialized) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(title: Text(BoneMock.name)),
          ],
        ),
      );
    } else {
      body = _form(context, slot, options.requireValue, unlimited);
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
        appBar: AppBar(
          title: Text(loadId == null ? l10n.slotAdd : l10n.slotEdit),
        ),
        body: body,
      ),
    );
  }

  Widget _form(
    BuildContext context,
    Slot? slot,
    FlightOptions options,
    bool unlimited,
  ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final locked = slot?.timeLocked ?? false;
    final bases = <OperationalOption>[
      ...options.bases,
      if (slot?.baseId != null &&
          options.bases.every((b) => b.id != slot!.baseId))
        OperationalOption(
          id: slot!.baseId!,
          name: slot.baseName ?? missing,
          enabled: false,
          revision: 0,
        ),
    ];
    final aircraft = <OperationalOption>[
      ...options.aircraft,
      if (slot?.aircraftId != null &&
          options.aircraft.every((a) => a.id != slot!.aircraftId))
        OperationalOption(
          id: slot!.aircraftId!,
          name: slot.aircraftName ?? missing,
          enabled: false,
          revision: 0,
        ),
    ];
    final effective = _pricing.effectiveOn(BusinessTime.weekdayOf(_start));

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        InfoSection(
          title: null,
          children: <Widget>[
            InfoRow(l10n.slotCode, slot?.loadId.toString() ?? _loadCodePreview),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.reservationOpen),
              value: _open,
              onChanged: _saving
                  ? null
                  : (v) => setState(() {
                      _open = v;
                      _dirty = true;
                    }),
            ),
          ],
        ),
        _Picker<String>(
          label: l10n.slotLocation,
          value: _baseId,
          items: <(String, String)>[for (final b in bases) (b.id, b.name)],
          onChanged: _saving
              ? null
              : (v) => setState(() {
                  _baseId = v;
                  _dirty = true;
                }),
        ),
        _Tap(
          label: l10n.slotDate,
          value: BusinessTime.formatDate(_start, locale),
          icon: LucideIcons.calendar,
          onTap: locked || _saving ? null : () => _pickDate(unlimited),
        ),
        _Tap(
          label: l10n.slotTime,
          value: BusinessTime.formatTime(_start, locale),
          icon: LucideIcons.clock,
          onTap: locked || _saving ? null : _pickTime,
        ),
        if (locked)
          Padding(
            padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
            child: Text(
              l10n.slotTimeLocked,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        _Number(
          controller: _capacity,
          label: l10n.slotCapacity,
          enabled: !_saving,
          onChanged: () => _dirty = true,
        ),
        _Number(
          controller: _camera,
          label: l10n.slotCameraCapacity,
          enabled: !_saving,
          onChanged: () => _dirty = true,
        ),
        _Picker<String>(
          label: l10n.flightAircraft,
          value: _aircraftId,
          items: <(String, String)>[for (final a in aircraft) (a.id, a.name)],
          onChanged: _saving
              ? null
              : (v) => setState(() {
                  _aircraftId = v;
                  _dirty = true;
                }),
        ),
        const SizedBox(height: SkySpacing.s8),
        Text(l10n.slotPricingTitle, style: theme.textTheme.titleSmall),
        const SizedBox(height: SkySpacing.s8),
        _Picker<PricingDayType>(
          label: l10n.slotPricingType,
          value: _pricing,
          items: <(PricingDayType, String)>[
            for (final t in PricingDayType.values) (t, pricingLabel(t, l10n)),
          ],
          onChanged: _saving
              ? null
              : (v) => setState(() {
                  if (v != null) _pricing = v;
                  _dirty = true;
                }),
        ),
        InfoRow(l10n.slotPricingEffective, pricingLabel(effective, l10n)),
        Text(
          l10n.slotPricingHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        if (_error != null) ...<Widget>[
          AuthNotice(message: _error!),
          const SizedBox(height: SkySemanticSpacing.itemGap),
        ],
        SkyButton(
          label: l10n.commonSave,
          isLoading: _saving,
          onPressed: () => _save(slot),
        ),
      ],
    );
  }
}

const int _planeNoLength = 8;
const int _minYear = 2020;
const int _maxYear = 2100;
const int _skeletonRows = 8;

class _Picker<T> extends StatelessWidget {
  const _Picker({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T? value;
  final List<(T, String)> items;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: <DropdownMenuItem<T>>[
          for (final (v, text) in items)
            DropdownMenuItem<T>(value: v, child: Text(text)),
        ],
        onChanged: onChanged,
      ),
    );
  }
}

class _Tap extends StatelessWidget {
  const _Tap({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SkyRadius.input),
        child: InputDecorator(
          isEmpty: false,
          decoration: InputDecoration(
            labelText: label,
            enabled: onTap != null,
            suffixIcon: Icon(icon, size: SkyIconSize.md),
          ),
          child: Text(value),
        ),
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const _Number({
    required this.controller,
    required this.label,
    required this.enabled,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final bool enabled;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextField(
        controller: controller,
        enabled: enabled,
        onChanged: (_) => onChanged(),
        onTapOutside: skyDismissKeyboardOnTapOutside,
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(_maxDigits),
        ],
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

const int _maxDigits = 4;
