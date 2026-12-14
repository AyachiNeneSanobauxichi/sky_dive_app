import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/features/option_settings/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 以全屏对话框打开选项编辑页；[option] 为 null 表示新建。
Future<void> showOptionEditor(
  BuildContext context,
  OptionKind kind, {
  ManagedOption? option,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => OptionEditorScreen(kind: kind, option: option),
  ),
);

/// 跳伞地点 / 机型新建与修改（对齐 CC `RemoteOptionEditor`）。
///
/// 地点照片在本机缩小为 JPEG 后与地点信息一并提交（原子保存），新建地点必须带照片。
class OptionEditorScreen extends ConsumerStatefulWidget {
  const OptionEditorScreen({super.key, required this.kind, this.option});

  final OptionKind kind;
  final ManagedOption? option;

  @override
  ConsumerState<OptionEditorScreen> createState() => _OptionEditorScreenState();
}

class _OptionEditorScreenState extends ConsumerState<OptionEditorScreen> {
  late final OptionDraft _original;
  late OptionDraft _draft;
  Uint8List? _photo;
  bool _saving = false;
  bool _loadingPhoto = false;

  /// 同一次编辑的网络重试复用 requestId，服务端据此去重。
  final String _requestId = newRequestId();

  bool get _isNew => widget.option == null;

  @override
  void initState() {
    super.initState();
    final o = widget.option;
    _original = OptionDraft(
      id: o?.id ?? newRequestId(),
      name: o?.name ?? "",
      shortCode: o?.shortCode ?? "",
      enabled: o?.enabled ?? true,
      revision: o?.revision ?? 0,
    );
    _draft = _original;
  }

  Future<void> _pickPhoto() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loadingPhoto = true);
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: OptionRules.photoPixels.toDouble(),
        maxHeight: OptionRules.photoPixels.toDouble(),
        imageQuality: OptionRules.photoQuality,
      );
      if (x == null || !mounted) return;
      final bytes = await x.readAsBytes();
      if (bytes.isEmpty || bytes.length > OptionRules.maxPhotoBytes) {
        if (mounted) SkyToast.error(context, l10n.optionPhotoError);
        return;
      }
      setState(() {
        _photo = bytes;
        _draft = _draft.copyWith(photoBase64: base64Encode(bytes));
      });
    } on Object {
      if (mounted) SkyToast.error(context, l10n.optionPhotoError);
    } finally {
      if (mounted) setState(() => _loadingPhoto = false);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref
          .read(managedOptionsProvider(widget.kind).notifier)
          .save(_draft, requestId: _requestId);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.optionSaved);
      _draft = _original;
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final kind = widget.kind;
    final busy = _saving || _loadingPhoto;
    final valid = _draft.valid(kind, isNew: _isNew);
    final nameLabel = kind.isLocation
        ? l10n.optionLocationName
        : l10n.optionAircraftName;

    return PopScope(
      canPop: !busy && _draft == _original,
      onPopInvokedWithResult: busy
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _draft = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(nameLabel),
          actions: <Widget>[
            TextButton(
              onPressed: !busy && valid ? _save : null,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            if (kind.isLocation)
              TextFormField(
                initialValue: _draft.shortCode,
                enabled: !_saving,
                textCapitalization: TextCapitalization.characters,
                maxLength: OptionRules.maxShortCode,
                decoration: InputDecoration(labelText: l10n.optionAbbreviation),
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(shortCode: v)),
              ),
            TextFormField(
              initialValue: _draft.name,
              enabled: !_saving,
              maxLength: OptionRules.maxName,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(labelText: nameLabel),
              validator: (v) =>
                  (v ?? "").trim().isEmpty ? l10n.optionNameRequired : null,
              onChanged: (v) =>
                  setState(() => _draft = _draft.copyWith(name: v)),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.optionEnabled),
              value: _draft.enabled,
              onChanged: _saving
                  ? null
                  : (v) => setState(() => _draft = _draft.copyWith(enabled: v)),
            ),
            if (kind.isLocation) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.itemGap),
              Text(l10n.optionLocationPhoto, style: theme.textTheme.titleSmall),
              const SizedBox(height: SkySpacing.s8),
              Row(
                spacing: SkySpacing.s16,
                children: <Widget>[
                  OptionPhoto(
                    url: widget.option?.photoUrl,
                    local: _photo,
                    size: OptionPhoto.editorSize,
                  ),
                  SkyButton(
                    label: l10n.optionChoosePhoto,
                    variant: SkyButtonVariant.secondary,
                    isLoading: _loadingPhoto,
                    isFullWidth: false,
                    onPressed: busy ? null : _pickPhoto,
                  ),
                ],
              ),
              const SizedBox(height: SkySpacing.s8),
              Text(
                l10n.optionLocationPhotoHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
