import "dart:math" as math;

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/flights/controllers/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 新建 / 修改航班（对齐 CC `RemoteFlightEditor`）。[flightId] 为 null 时新建。
///
/// 时刻都落在航班的营业日（东京），规则：移动 ≤ 起飞 < 降落、都在今天、最大载重 > 0。
/// 请求号按"提交内容"复用：同一份内容重试用同一个号（服务端幂等），改了内容才换新号。
class FlightEditorScreen extends ConsumerStatefulWidget {
  const FlightEditorScreen({super.key, this.flightId});

  final String? flightId;

  @override
  ConsumerState<FlightEditorScreen> createState() => _FlightEditorScreenState();
}

class _FlightEditorScreenState extends ConsumerState<FlightEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _people = TextEditingController();
  final _height = TextEditingController();
  final _load = TextEditingController();
  final _pilots = TextEditingController();
  final _equipmentWeight = TextEditingController();

  bool _initialized = false;
  bool _dirty = false;
  bool _saving = false;
  String? _error;

  late String _day;
  String? _baseId;
  String? _aircraftId;
  late TimeOfDay _movement;
  late TimeOfDay _departure;
  late TimeOfDay _return;
  bool _includesPilotWeight = true;
  bool _includesEquipmentWeight = true;

  String? _requestId;
  FlightDraft? _attempted;

  @override
  void dispose() {
    for (final c in <TextEditingController>[
      _people,
      _height,
      _load,
      _pilots,
      _equipmentWeight,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// 数据到齐后只初始化一次表单：之后的重取（如会话刷新）不冲掉输入。
  void _initialize(Flight? flight, FlightOptions options) {
    _initialized = true;
    _day = flight?.businessDate ?? BusinessTime.todayKey();
    _baseId =
        flight?.baseId ??
        _defaultOption(options.bases, FlightRules.defaultBaseName);
    _aircraftId =
        flight?.aircraftId ??
        _defaultOption(options.aircraft, FlightRules.defaultAircraftName);
    final now = DateTime.now();
    _movement = _timeOf(flight?.movementAt ?? now);
    _departure = _timeOf(
      flight?.departureAt ?? now.add(FlightRules.defaultTakeoffAfterMovement),
    );
    _return = _timeOf(
      flight?.expectedReturnAt ??
          now.add(FlightRules.defaultReturnAfterMovement),
    );
    _people.text = (flight?.maximumPeople ?? FlightRules.defaultPeople)
        .toString();
    _height.text = (flight?.flightHeight ?? FlightRules.defaultHeight)
        .toString();
    _load.text = flight == null ? "" : formatMeasure(flight.maximumLoadKg);
    _pilots.text = (flight?.requiredPilots ?? FlightRules.defaultPilots)
        .toString();
    _equipmentWeight.text = formatMeasure(flight?.equipmentWeightKg ?? 0);
    _includesPilotWeight = flight?.includesPilotWeight ?? true;
    _includesEquipmentWeight = flight?.includesEquipmentWeight ?? true;
  }

  static String? _defaultOption(List<OperationalOption> options, String name) {
    final enabled = options.where((o) => o.enabled).toList();
    return enabled
            .where((o) => o.name.toLowerCase() == name.toLowerCase())
            .map((o) => o.id)
            .firstOrNull ??
        enabled.firstOrNull?.id;
  }

  static TimeOfDay _timeOf(DateTime instant) {
    final wall = BusinessTime.wall(instant);
    return TimeOfDay(hour: wall.hour, minute: wall.minute);
  }

  DateTime? _instant(TimeOfDay time) =>
      BusinessTime.instantAt(_day, time.hour, time.minute);

  int? get _peopleValue => int.tryParse(_people.text.trim());

  /// 由当前输入组装提交内容；不满足规则返回 null。
  FlightDraft? _draft(int revision) {
    final people = _peopleValue;
    final height = int.tryParse(_height.text.trim());
    final load = double.tryParse(_load.text.trim().replaceAll(",", "."));
    final pilots = int.tryParse(_pilots.text.trim());
    final equipment = double.tryParse(
      _equipmentWeight.text.trim().replaceAll(",", "."),
    );
    final movement = _instant(_movement);
    final departure = _instant(_departure);
    final landing = _instant(_return);
    final baseId = _baseId;
    final aircraftId = _aircraftId;
    if (baseId == null ||
        aircraftId == null ||
        people == null ||
        people < 1 ||
        people > FlightRules.maxPeople ||
        height == null ||
        height > FlightRules.maxHeight ||
        load == null ||
        load <= 0 ||
        pilots == null ||
        pilots < 1 ||
        pilots > math.min(FlightRules.maxPilots, people) ||
        equipment == null ||
        equipment < 0 ||
        movement == null ||
        departure == null ||
        landing == null ||
        movement.isAfter(departure) ||
        !departure.isBefore(landing) ||
        _day != BusinessTime.todayKey()) {
      return null;
    }
    return FlightDraft(
      businessDate: _day,
      baseId: baseId,
      aircraftId: aircraftId,
      movementAt: movement,
      departureAt: departure,
      expectedReturnAt: landing,
      flightHeight: height,
      maximumPeople: people,
      maximumLoadKg: load,
      requiredPilots: pilots,
      includesPilotWeight: _includesPilotWeight,
      includesEquipmentWeight: _includesEquipmentWeight,
      equipmentWeightKg: equipment,
      revision: revision,
    );
  }

  Future<void> _save(Flight? flight) async {
    final l10n = AppLocalizations.of(context);
    final draft = _draft(flight?.revision ?? 0);
    if (draft == null) {
      HapticFeedback.mediumImpact();
      setState(() => _error = l10n.flightInputRequired);
      return;
    }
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
          .read(flightBoardControllerProvider.notifier)
          .save(
            flightId: widget.flightId,
            draft: draft,
            requestId: _requestId!,
          );
      final id = widget.flightId;
      if (id != null) {
        ref
          ..invalidate(flightDetailProvider(id))
          ..invalidate(rosterControllerProvider(id));
      }
      if (!mounted) return;
      SkyToast.success(context, l10n.flightSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = localizedFailureMessage(error, l10n);
      });
    }
  }

  Future<void> _pickTime(
    TimeOfDay current,
    ValueChanged<TimeOfDay> apply,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: current,
      // 运营时刻一律 24 小时制，与航班卡、名单一致。
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null || picked == current) return;
    setState(() {
      apply(picked);
      _dirty = true;
    });
  }

  Future<void> _onPopInvoked(bool didPop, Object? result) async {
    if (didPop) return;
    final l10n = AppLocalizations.of(context);
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.commonDiscardTitle),
        content: Text(l10n.commonDiscardBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonKeepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.commonDiscard),
          ),
        ],
      ),
    );
    if (discard == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.flightId;
    final options = ref.watch(flightOptionsProvider);
    final flight = id == null ? null : ref.watch(flightDetailProvider(id));

    final error = options.error ?? flight?.error;
    final ready = options.hasValue && (flight == null || flight.hasValue);
    if (!_initialized && ready) {
      _initialize(flight?.value, options.requireValue);
    }

    final Widget body;
    if (!_initialized && error != null) {
      body = Padding(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        child: SkyRetryCard(
          message: localizedFailureMessage(error, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: options.isLoading || (flight?.isLoading ?? false),
          onRetry: () {
            ref.invalidate(flightOptionsProvider);
            if (id != null) ref.invalidate(flightDetailProvider(id));
          },
        ),
      );
    } else if (!_initialized) {
      body = const Skeletonizer(child: _FormSkeleton());
    } else {
      body = _form(context, flight?.value, options.requireValue);
    }

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving ? null : _onPopInvoked,
      child: Scaffold(
        appBar: AppBar(
          title: Text(id == null ? l10n.flightNewTitle : l10n.flightEditTitle),
        ),
        body: body,
      ),
    );
  }

  Widget _form(BuildContext context, Flight? flight, FlightOptions options) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    List<OperationalOption> usable(List<OperationalOption> all, String? id) =>
        all.where((o) => o.enabled || o.id == id).toList();
    final bases = usable(options.bases, _baseId);
    final aircraft = usable(options.aircraft, _aircraftId);
    final maxPilots = math.min(
      FlightRules.maxPilots,
      _peopleValue ?? FlightRules.maxPilots,
    );

    if (bases.isEmpty || aircraft.isEmpty) {
      return SkyEmptyState(
        icon: LucideIcons.mapPin,
        title: l10n.flightNewTitle,
        description: l10n.flightNoOptions,
      );
    }

    return Form(
      key: _formKey,
      onChanged: () => setState(() => _dirty = true),
      autovalidateMode: AutovalidateMode.onUnfocus,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          Text(l10n.flightBasicInfo, style: theme.textTheme.titleSmall),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          _Gap(
            InputDecorator(
              decoration: InputDecoration(labelText: l10n.flightNumber),
              child: Text(flight?.code ?? l10n.flightNumberPending),
            ),
          ),
          _Gap(
            DropdownButtonFormField<String>(
              initialValue: _baseId,
              decoration: InputDecoration(labelText: l10n.flightBase),
              items: <DropdownMenuItem<String>>[
                for (final b in bases)
                  DropdownMenuItem<String>(value: b.id, child: Text(b.name)),
              ],
              onChanged: _saving ? null : (v) => _baseId = v,
            ),
          ),
          _NumberField(
            controller: _people,
            label: l10n.flightPlannedCount,
            maxDigits: FlightRules.maxPeople.toString().length,
            enabled: !_saving,
          ),
          _TimeTile(
            label: l10n.flightMovementTime,
            value: _movement,
            onTap: _saving
                ? null
                : () => _pickTime(_movement, (t) => _movement = t),
          ),
          _TimeTile(
            label: l10n.flightDepartureTime,
            value: _departure,
            onTap: _saving
                ? null
                : () => _pickTime(_departure, (t) => _departure = t),
          ),
          _TimeTile(
            label: l10n.flightReturnTime,
            value: _return,
            onTap: _saving
                ? null
                : () => _pickTime(_return, (t) => _return = t),
          ),
          _NumberField(
            controller: _height,
            label: l10n.flightHeight,
            maxDigits: FlightRules.heightDigits,
            enabled: !_saving,
          ),
          _Gap(
            DropdownButtonFormField<String>(
              initialValue: _aircraftId,
              decoration: InputDecoration(labelText: l10n.flightAircraft),
              items: <DropdownMenuItem<String>>[
                for (final a in aircraft)
                  DropdownMenuItem<String>(value: a.id, child: Text(a.name)),
              ],
              onChanged: _saving ? null : (v) => _aircraftId = v,
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          Text(l10n.flightLimits, style: theme.textTheme.titleSmall),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          _NumberField(
            controller: _load,
            label: l10n.flightMaximumLoad,
            decimal: true,
            enabled: !_saving,
          ),
          _NumberField(
            controller: _pilots,
            label: l10n.flightRequiredPilots,
            maxDigits: FlightRules.maxPilots.toString().length,
            enabled: !_saving,
            validator: (raw) {
              final value = int.tryParse(raw?.trim() ?? "");
              return value == null || value < 1 || value > maxPilots
                  ? l10n.profileNumberRange("1", maxPilots.toString())
                  : null;
            },
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.flightIncludesPilotWeight),
            value: _includesPilotWeight,
            onChanged: _saving
                ? null
                : (v) => setState(() {
                    _includesPilotWeight = v;
                    _dirty = true;
                  }),
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.flightIncludesEquipmentWeight),
            value: _includesEquipmentWeight,
            onChanged: _saving
                ? null
                : (v) => setState(() {
                    _includesEquipmentWeight = v;
                    _dirty = true;
                  }),
          ),
          const SizedBox(height: SkySpacing.s8),
          _NumberField(
            controller: _equipmentWeight,
            label: l10n.flightEquipmentWeight,
            decimal: true,
            enabled: !_saving,
          ),
          if (_error != null) ...<Widget>[
            AuthNotice(message: _error!),
            const SizedBox(height: SkySemanticSpacing.itemGap),
          ],
          const SizedBox(height: SkySemanticSpacing.itemGap),
          SkyButton(
            label: l10n.commonSave,
            isLoading: _saving,
            onPressed: () => _save(flight),
          ),
        ],
      ),
    );
  }
}

class _Gap extends StatelessWidget {
  const _Gap(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
    child: child,
  );
}

/// 数字输入：整数只收数字（如 FH 最多 5 位），小数允许一个小数点。
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    required this.enabled,
    this.maxDigits,
    this.decimal = false,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final bool enabled;
  final int? maxDigits;
  final bool decimal;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return _Gap(
      TextFormField(
        controller: controller,
        enabled: enabled,
        keyboardType: TextInputType.numberWithOptions(decimal: decimal),
        textInputAction: TextInputAction.next,
        onTapOutside: skyDismissKeyboardOnTapOutside,
        inputFormatters: <TextInputFormatter>[
          if (decimal)
            FilteringTextInputFormatter.allow(_decimalPattern)
          else
            FilteringTextInputFormatter.digitsOnly,
          if (maxDigits != null) LengthLimitingTextInputFormatter(maxDigits),
        ],
        validator: validator,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

final RegExp _decimalPattern = RegExp(r"^\d*[.,]?\d*");

/// 时刻选择行：显示东京时间 `HH:mm`，点开系统时间选择器。
class _TimeTile extends StatelessWidget {
  const _TimeTile({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final TimeOfDay value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    String two(int v) => v.toString().padLeft(2, "0");
    return _Gap(
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SkyRadius.input),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: const Icon(LucideIcons.clock, size: SkyIconSize.md),
          ),
          child: Text(
            "${two(value.hour)}:${two(value.minute)}",
            style: const TextStyle(
              fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

/// 加载中的表单骨架。
class _FormSkeleton extends StatelessWidget {
  const _FormSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
      children: <Widget>[
        for (var i = 0; i < _skeletonRows; i++)
          _Gap(
            InputDecorator(
              decoration: InputDecoration(labelText: BoneMock.name),
              child: Text(BoneMock.words(2)),
            ),
          ),
      ],
    );
  }
}

const int _skeletonRows = 8;
