import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/equipment/controllers/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/features/equipment/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 叠伞完成提交（对齐 CC `MainPackingEditor`）：只允许现场拍照，提交后计入本人叠伞数。
class PackingScreen extends ConsumerStatefulWidget {
  const PackingScreen({super.key, required this.equipmentId});

  final String equipmentId;

  @override
  ConsumerState<PackingScreen> createState() => _PackingScreenState();
}

class _PackingScreenState extends ConsumerState<PackingScreen> {
  Uint8List? _photo;
  bool _saving = false;

  /// 换照片才换上传 id 与请求号；同一张照片的重试复用（服务端幂等）。
  String _uploadId = newRequestId();
  String _requestId = newRequestId();

  Future<void> _capture() async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: _quality,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.isEmpty || bytes.length > GearRules.maxPackingPhotoBytes) {
        SkyToast.error(context, l10n.attachmentImportError);
        return;
      }
      setState(() {
        _photo = bytes;
        _uploadId = newRequestId();
        _requestId = newRequestId();
      });
    } on PlatformException {
      if (mounted) SkyToast.error(context, l10n.packingCameraUnavailable);
    }
  }

  Future<void> _save(MainPoolItem item) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref
          .read(mainPoolControllerProvider.notifier)
          .pack(
            item,
            jpeg: _photo!,
            uploadId: _uploadId,
            requestId: _requestId,
          );
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.packingSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final item = ref.watch(
      mainPoolControllerProvider.select(
        (s) =>
            s.value?.items.where((i) => i.id == widget.equipmentId).firstOrNull,
      ),
    );
    final photo = _photo;

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.submitPacking)),
        body: item == null
            ? SkyEmptyState(
                icon: LucideIcons.backpack,
                title: l10n.submitPacking,
                description: l10n.noEligibleEquipment,
              )
            : ListView(
                padding: EdgeInsets.fromLTRB(
                  SkySemanticSpacing.screenPadding,
                  SkySpacing.s16,
                  SkySemanticSpacing.screenPadding,
                  SkySemanticSpacing.sectionGap +
                      MediaQuery.paddingOf(context).bottom,
                ),
                children: <Widget>[
                  MainPoolSummary(item: item),
                  const SizedBox(height: SkySemanticSpacing.sectionGap),
                  Text(l10n.packingPhoto, style: theme.textTheme.titleSmall),
                  const SizedBox(height: SkySpacing.s8),
                  if (photo != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(SkyRadius.md),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxHeight: _previewHeight,
                        ),
                        child: Image.memory(photo, fit: BoxFit.contain),
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _saving ? null : _capture,
                      icon: const Icon(
                        LucideIcons.camera,
                        size: SkyIconSize.md,
                      ),
                      label: Text(
                        photo == null ? l10n.takePhoto : l10n.retakePhoto,
                      ),
                    ),
                  ),
                  Text(
                    l10n.packingSubmitHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: SkySemanticSpacing.sectionGap),
                  SkyButton(
                    label: l10n.commonSave,
                    isLoading: _saving,
                    onPressed: photo == null || !item.available
                        ? null
                        : () => _save(item),
                  ),
                ],
              ),
      ),
    );
  }
}

const int _quality = 80;
const double _previewHeight = 240;
