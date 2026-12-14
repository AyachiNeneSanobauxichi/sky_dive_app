import "dart:typed_data";

import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 证件照片：标题（必填红字）+ 预览 + 拍照 / 重拍。只允许相机拍摄（对齐 CC）。
class IdentityPhotoField extends StatelessWidget {
  const IdentityPhotoField({
    super.key,
    required this.title,
    required this.photo,
    required this.onCapture,
  });

  final String title;
  final Uint8List? photo;

  /// null = 不可编辑。
  final VoidCallback? onCapture;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final image = photo;
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SkySpacing.s8,
        children: <Widget>[
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.error,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (image != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(SkyRadius.md),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: _previewHeight),
                child: Image.memory(image, fit: BoxFit.contain),
              ),
            ),
          TextButton.icon(
            onPressed: onCapture,
            icon: const Icon(LucideIcons.camera, size: SkyIconSize.md),
            label: Text(image == null ? l10n.takePhoto : l10n.retakePhoto),
          ),
        ],
      ),
    );
  }
}

const double _previewHeight = 180;
