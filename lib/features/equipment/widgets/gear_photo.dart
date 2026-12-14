import "dart:typed_data";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/equipment/controllers/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 伞具文件预览：图片显示缩略图（点开放大），PDF 显示文件名。
///
/// [pending] 是本次新选、尚未保存的文件，优先于服务端的 [current]。
class GearFilePreview extends ConsumerWidget {
  const GearFilePreview({
    super.key,
    required this.slot,
    this.equipmentId,
    this.current,
    this.pending,
    this.dimension = _large,
  });

  final GearDocumentSlot slot;
  final String? equipmentId;
  final GearDocument? current;
  final GearAttachment? pending;
  final double dimension;

  static const double compact = 72;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final local = pending;
    final remote = current;
    final type = local?.type ?? remote?.type;
    final name = local?.name ?? remote?.name;
    if (type == null || name == null) {
      return _Frame(
        dimension: dimension,
        child: Icon(
          LucideIcons.image,
          size: SkyIconSize.lg,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    if (!type.startsWith("image/")) {
      return Row(
        children: <Widget>[
          const Icon(LucideIcons.fileText, size: SkyIconSize.md),
          const SizedBox(width: SkySpacing.s8),
          Expanded(child: Text(name, maxLines: 2)),
        ],
      );
    }

    AsyncValue<Uint8List> bytes;
    if (local != null) {
      bytes = AsyncData(local.bytes);
    } else if (equipmentId != null && remote != null) {
      bytes = ref.watch(gearDocumentProvider(equipmentId!, slot, remote));
    } else {
      bytes = const AsyncLoading();
    }

    final Widget content = switch (bytes) {
      AsyncData(:final value) => Image.memory(
        value,
        fit: BoxFit.cover,
        cacheWidth: (dimension * _thumbScale).round(),
        errorBuilder: (_, _, _) => const Icon(LucideIcons.imageOff),
      ),
      AsyncError() => Icon(
        LucideIcons.refreshCw,
        semanticLabel: l10n.gearPhotoRetry,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      _ => const SizedBox.shrink(),
    };

    return GestureDetector(
      onTap: switch (bytes) {
        AsyncData(:final value) => () => _enlarge(context, value),
        AsyncError() when remote != null && equipmentId != null =>
          () =>
              ref.invalidate(gearDocumentProvider(equipmentId!, slot, remote)),
        _ => null,
      },
      child: _Frame(dimension: dimension, child: content),
    );
  }

  void _enlarge(BuildContext context, Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: InteractiveViewer(child: Image.memory(bytes)),
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.dimension, required this.child});

  final double dimension;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(SkyRadius.md),
      child: ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: SizedBox.square(
          dimension: dimension,
          child: Center(child: child),
        ),
      ),
    );
  }
}

const double _large = 160;
const double _thumbScale = 3;
