import "dart:io";

import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/features/equipment/widgets/gear_photo.dart";
import "package:sky_dive/features/equipment/widgets/gear_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 伞具信息表单（新增与详情共用，对齐 CC `ManagedGearFields`）。
///
/// 文本框各自持有控制器，任何变化都合成新的 [GearDraft] 交给 [onChanged]；
/// 文件每槽一份，新选的替换旧的，非伞包照片的槽可移除。
class GearFields extends StatefulWidget {
  const GearFields({
    super.key,
    required this.draft,
    required this.onChanged,
    this.existing = const <GearDocumentSlot, GearDocument>{},
    this.equipmentId,
    this.editable = true,
    this.busy = false,
    this.confirmer = "",
  });

  final GearDraft draft;
  final ValueChanged<GearDraft> onChanged;
  final Map<GearDocumentSlot, GearDocument> existing;
  final String? equipmentId;
  final bool editable;
  final bool busy;
  final String confirmer;

  @override
  State<GearFields> createState() => _GearFieldsState();
}

class _GearFieldsState extends State<GearFields> {
  late final _rigName = TextEditingController(text: widget.draft.rigName);
  late final _mainBrand = TextEditingController(
    text: widget.draft.mainCanopyBrand,
  );
  late final _mainCount = TextEditingController(
    text: _int(widget.draft.mainCanopyUseCount),
  );
  late final _mainArea = TextEditingController(
    text: _num(widget.draft.mainCanopySize),
  );
  late final _reserveBrand = TextEditingController(
    text: widget.draft.reserveParachuteBrand,
  );
  late final _reserveCount = TextEditingController(
    text: _int(widget.draft.reserveUseCount),
  );
  late final _repackCount = TextEditingController(
    text: _int(widget.draft.reserveRepackCount),
  );
  late final _reserveArea = TextEditingController(
    text: _num(widget.draft.reserveParachuteSize),
  );
  late final _aadBrand = TextEditingController(text: widget.draft.aadBrand);
  late final _aadCount = TextEditingController(
    text: _int(widget.draft.aadUseCount),
  );
  late final _owner = TextEditingController(text: widget.draft.ownerName);
  late final _note = TextEditingController(text: widget.draft.note);

  static String _int(int? v) => v?.toString() ?? "";
  static String _num(double? v) => v == null ? "" : formatArea(v);

  GearDraft get _d => widget.draft;
  bool get _enabled => widget.editable && !widget.busy;

  @override
  void dispose() {
    for (final c in <TextEditingController>[
      _rigName,
      _mainBrand,
      _mainCount,
      _mainArea,
      _reserveBrand,
      _reserveCount,
      _repackCount,
      _reserveArea,
      _aadBrand,
      _aadCount,
      _owner,
      _note,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// 文本框变化 → 合成新表单。
  void _emitText() {
    widget.onChanged(
      _d.copyWith(
        rigName: _rigName.text,
        mainCanopyBrand: _mainBrand.text,
        mainCanopyUseCount: int.tryParse(_mainCount.text.trim()),
        mainCanopySize: double.tryParse(_mainArea.text.trim()),
        reserveParachuteBrand: _reserveBrand.text,
        reserveUseCount: int.tryParse(_reserveCount.text.trim()),
        reserveRepackCount: int.tryParse(_repackCount.text.trim()),
        reserveParachuteSize: double.tryParse(_reserveArea.text.trim()),
        aadBrand: _aadBrand.text,
        aadUseCount: int.tryParse(_aadCount.text.trim()),
        ownerName: _owner.text,
        note: _note.text,
      ),
    );
  }

  Future<void> _setFile(
    GearDocumentSlot slot,
    String name,
    Uint8List bytes,
    String? type,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (type == null || !GearRules.accepts(slot, type, bytes.length)) {
      HapticFeedback.mediumImpact();
      SkyToast.error(context, l10n.gearFileError);
      return;
    }
    widget.onChanged(
      _d.copyWith(
        documents: <GearDocumentSlot, GearAttachment>{
          ..._d.documents,
          slot: GearAttachment(
            id: newRequestId(),
            name: name,
            type: type,
            bytes: bytes,
          ),
        },
        removedSlots: <GearDocumentSlot>{..._d.removedSlots}..remove(slot),
      ),
    );
  }

  Future<void> _pickImage(GearDocumentSlot slot, ImageSource source) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        imageQuality: _jpegQuality,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      await _setFile(slot, file.name, bytes, GearRules.typeOf(file.name));
    } on PlatformException {
      if (mounted) SkyToast.error(context, l10n.cameraUnavailable);
    }
  }

  Future<void> _pickFile(GearDocumentSlot slot) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: slot == GearDocumentSlot.containerPhoto
          ? _imageExtensions
          : <String>[..._imageExtensions, "pdf"],
    );
    final picked = result?.files.firstOrNull;
    final path = picked?.path;
    if (picked == null || path == null || !mounted) return;
    final file = File(path);
    if (await file.length() > GearRules.maxFileBytes) {
      if (mounted) await _setFile(slot, picked.name, Uint8List(0), null);
      return;
    }
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    await _setFile(slot, picked.name, bytes, GearRules.typeOf(picked.name));
  }

  void _removeFile(GearDocumentSlot slot) {
    widget.onChanged(
      _d.copyWith(
        documents: <GearDocumentSlot, GearAttachment>{..._d.documents}
          ..remove(slot),
        removedSlots: <GearDocumentSlot>{..._d.removedSlots, slot},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final personal = _d.category == GearCategory.personal;
    final repackEnd = _repackEnd(_d.lastRepackDate);

    String title(String label, bool required) => required ? "$label *" : label;

    Widget text(
      TextEditingController c,
      String label, {
      bool required = false,
      bool enabled = true,
      int? maxLength,
      int? maxLines = 1,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextField(
        controller: c,
        enabled: _enabled && enabled,
        onChanged: (_) => _emitText(),
        onTapOutside: skyDismissKeyboardOnTapOutside,
        maxLength: maxLength,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: title(label, required)),
      ),
    );

    Widget number(
      TextEditingController c,
      String label, {
      bool required = false,
      bool decimal = false,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextField(
        controller: c,
        enabled: _enabled,
        onChanged: (_) => _emitText(),
        onTapOutside: skyDismissKeyboardOnTapOutside,
        keyboardType: TextInputType.numberWithOptions(decimal: decimal),
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.allow(
            decimal ? RegExp(r"^\d{0,4}(\.\d?)?") : RegExp(r"\d{0,10}"),
          ),
        ],
        decoration: InputDecoration(labelText: title(label, required)),
      ),
    );

    Widget date(
      String label,
      String? value,
      ValueChanged<String?> onPicked, {
      bool required = false,
      bool future = false,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: InkWell(
        borderRadius: BorderRadius.circular(SkyRadius.input),
        onTap: !_enabled
            ? null
            : () async {
                final now = DateTime.now();
                final current = value == null
                    ? null
                    : BusinessTime.dateOf(value);
                final last = future ? DateTime(_maxYear) : now;
                final initial = current == null || current.isAfter(last)
                    ? now
                    : current;
                final picked = await showDatePicker(
                  context: context,
                  initialDate: initial,
                  firstDate: DateTime(_minYear),
                  lastDate: last,
                );
                if (picked != null) onPicked(BusinessTime.keyOf(picked));
              },
        child: InputDecorator(
          isEmpty: value == null,
          decoration: InputDecoration(
            labelText: title(label, required),
            enabled: _enabled,
            hintText: _enabled ? l10n.gearChooseDate : missingValue,
            suffixIcon: value != null && !required && _enabled
                ? IconButton(
                    tooltip: l10n.gearClearDate,
                    icon: const Icon(LucideIcons.x, size: SkyIconSize.md),
                    onPressed: () => onPicked(null),
                  )
                : const Icon(LucideIcons.calendar, size: SkyIconSize.md),
          ),
          child: Text(value ?? ""),
        ),
      ),
    );

    Widget document(GearDocumentSlot slot, {bool required = false}) {
      final pending = _d.documents[slot];
      final current = _d.removedSlots.contains(slot)
          ? null
          : widget.existing[slot];
      final hasFile = pending != null || current != null;
      return Padding(
        padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SkySpacing.s8,
          children: <Widget>[
            Text(
              title(gearSlotLabel(slot, l10n), required),
              style: theme.textTheme.bodyMedium,
            ),
            if (hasFile || slot == GearDocumentSlot.containerPhoto)
              GearFilePreview(
                slot: slot,
                equipmentId: widget.equipmentId,
                current: current,
                pending: pending,
              )
            else
              Text(
                l10n.gearNone,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            if (widget.editable)
              Wrap(
                spacing: SkySpacing.s8,
                children: <Widget>[
                  TextButton.icon(
                    onPressed: _enabled
                        ? () => _pickImage(slot, ImageSource.camera)
                        : null,
                    icon: const Icon(LucideIcons.camera, size: SkyIconSize.md),
                    label: Text(l10n.takePhoto),
                  ),
                  TextButton.icon(
                    onPressed: _enabled
                        ? () => _pickImage(slot, ImageSource.gallery)
                        : null,
                    icon: const Icon(LucideIcons.image, size: SkyIconSize.md),
                    label: Text(l10n.gearChoosePhoto),
                  ),
                  TextButton.icon(
                    onPressed: _enabled ? () => _pickFile(slot) : null,
                    icon: const Icon(LucideIcons.folder, size: SkyIconSize.md),
                    label: Text(l10n.gearChooseFile),
                  ),
                  if (slot != GearDocumentSlot.containerPhoto && hasFile)
                    IconButton(
                      tooltip: l10n.gearRemoveFile,
                      onPressed: _enabled ? () => _removeFile(slot) : null,
                      icon: Icon(
                        LucideIcons.trash2,
                        size: SkyIconSize.md,
                        color: theme.colorScheme.error,
                      ),
                    ),
                ],
              ),
            if (widget.editable)
              Text(
                l10n.gearFileHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      );
    }

    Widget heading(String label) => Padding(
      padding: const EdgeInsets.only(
        top: SkySpacing.s8,
        bottom: SkySemanticSpacing.itemGap,
      ),
      child: Text(label, style: theme.textTheme.titleSmall),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        text(
          _rigName,
          l10n.gearRigName,
          required: true,
          maxLength: GearRules.maxNameLength,
        ),
        document(GearDocumentSlot.containerPhoto, required: true),
        heading(l10n.gearMainCanopy),
        text(
          _mainBrand,
          l10n.gearMainCanopy,
          required: true,
          maxLength: GearRules.maxNameLength,
        ),
        number(_mainCount, l10n.gearUseCount, required: true),
        number(_mainArea, l10n.gearMainArea, required: true, decimal: true),
        date(
          l10n.gearMainDom,
          _d.mainCanopyDom,
          (v) => widget.onChanged(_d.copyWith(mainCanopyDom: v)),
          required: true,
        ),
        document(GearDocumentSlot.mainCanopyDocument),
        heading(l10n.gearReserve),
        text(
          _reserveBrand,
          l10n.gearReserve,
          maxLength: GearRules.maxNameLength,
        ),
        number(_reserveCount, l10n.gearUseCount),
        number(_repackCount, l10n.gearRepackCount),
        number(_reserveArea, l10n.gearReserveArea, decimal: true),
        date(
          l10n.gearReserveDom,
          _d.reserveParachuteDom,
          (v) => widget.onChanged(_d.copyWith(reserveParachuteDom: v)),
        ),
        document(GearDocumentSlot.reserveParachuteDocument),
        heading(l10n.gearAad),
        text(_aadBrand, l10n.gearAad, maxLength: GearRules.maxNameLength),
        number(_aadCount, l10n.gearUseCount),
        date(
          l10n.gearAadDom,
          _d.aadDom,
          (v) => widget.onChanged(_d.copyWith(aadDom: v)),
        ),
        date(
          l10n.gearAadMaintenance,
          _d.aadMaintenanceDate,
          (v) => widget.onChanged(_d.copyWith(aadMaintenanceDate: v)),
          future: true,
        ),
        document(GearDocumentSlot.aadDocument),
        heading(l10n.gearLastRepack),
        date(
          l10n.gearLastRepack,
          _d.lastRepackDate,
          (v) => widget.onChanged(_d.copyWith(lastRepackDate: v)),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: Row(
            children: <Widget>[
              Expanded(child: Text(l10n.gearRepackEnd)),
              Text(repackEnd ?? l10n.gearNone),
            ],
          ),
        ),
        document(GearDocumentSlot.repackDocument),
        heading(l10n.gearInformation),
        text(
          _owner,
          l10n.gearOwner,
          required: true,
          enabled: !personal,
          maxLength: GearRules.maxOwnerLength,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: DropdownButtonFormField<GearCategory>(
            initialValue: _d.category,
            decoration: InputDecoration(
              labelText: title(l10n.gearCategory, true),
            ),
            items: <DropdownMenuItem<GearCategory>>[
              for (final c
                  in personal
                      ? const <GearCategory>[GearCategory.personal]
                      : GearCategory.values.where(
                          (c) => c != GearCategory.personal,
                        ))
                DropdownMenuItem<GearCategory>(
                  value: c,
                  child: Text(gearCategoryLabel(c, l10n)),
                ),
            ],
            onChanged: _enabled && !personal
                ? (v) {
                    if (v != null) widget.onChanged(_d.copyWith(category: v));
                  }
                : null,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: Row(
            children: <Widget>[
              Expanded(child: Text(title(l10n.gearConfirmer, true))),
              Text(widget.confirmer.isEmpty ? missingValue : widget.confirmer),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: DropdownButtonFormField<bool?>(
            initialValue: _d.approved,
            decoration: InputDecoration(
              labelText: title(l10n.gearUsability, true),
            ),
            hint: Text(l10n.commonPleaseSelect),
            items: <DropdownMenuItem<bool?>>[
              DropdownMenuItem<bool?>(
                value: true,
                child: Text(l10n.gearAvailable),
              ),
              DropdownMenuItem<bool?>(
                value: false,
                child: Text(l10n.gearUnavailable),
              ),
            ],
            onChanged: _enabled
                ? (v) => widget.onChanged(_d.copyWith(approved: v))
                : null,
          ),
        ),
        text(
          _note,
          l10n.gearNote,
          maxLength: GearRules.maxNoteLength,
          maxLines: null,
        ),
        Text(
          l10n.gearRequiredHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  /// 上次 Repack + 180 天（东京日历日）。
  static String? _repackEnd(String? last) {
    final date = last == null ? null : BusinessTime.dateOf(last);
    if (date == null) return null;
    return BusinessTime.keyOf(
      date.add(const Duration(days: GearRules.repackDays)),
    );
  }
}

/// 空值占位。
const String missingValue = "—";
const int _jpegQuality = 90;
const int _minYear = 1980;
const int _maxYear = 2100;
const List<String> _imageExtensions = <String>[
  "png",
  "jpg",
  "jpeg",
  "gif",
  "bmp",
  "webp",
  "heic",
  "heif",
  "avif",
];
