import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:share_plus/share_plus.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/communication/controllers/index.dart";
import "package:sky_dive/features/communication/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 附件一行：类型图标、文件名、大小。点击才鉴权下载：图片 / PDF 内置查看，其他交给系统分享。
class ChatFileTile extends ConsumerStatefulWidget {
  const ChatFileTile({super.key, required this.file, this.trailing});

  final ChatFile file;
  final Widget? trailing;

  @override
  ConsumerState<ChatFileTile> createState() => _ChatFileTileState();
}

class _ChatFileTileState extends ConsumerState<ChatFileTile> {
  bool _opening = false;

  Future<void> _open() async {
    final l10n = AppLocalizations.of(context);
    final file = widget.file;
    setState(() => _opening = true);
    try {
      final bytes = await ref
          .read(communicationRepositoryProvider)
          .download(file.id);
      if (!mounted) return;
      if (file.isImage || file.isPdf) {
        await showSkyDocumentViewer(
          context,
          title: file.name,
          bytes: bytes,
          pdf: file.isPdf,
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: <XFile>[
              XFile.fromData(
                bytes,
                mimeType: file.contentType,
                name: file.name,
              ),
            ],
            fileNameOverrides: <String>[file.name],
          ),
        );
      }
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final file = widget.file;
    return InkWell(
      borderRadius: BorderRadius.circular(SkyRadius.md),
      onTap: _opening ? null : _open,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: SkyControlSize.minTapTarget,
        ),
        child: Row(
          spacing: SkySpacing.s8,
          children: <Widget>[
            Icon(
              file.isImage
                  ? LucideIcons.image
                  : file.isVideo
                  ? LucideIcons.squarePlay
                  : LucideIcons.file,
              color: theme.colorScheme.primary,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    file.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  Text(
                    chatFileSize(file.byteSize),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            ?widget.trailing,
          ],
        ),
      ),
    );
  }
}

/// 字节数 → 可读大小（1024 进制，一位小数）。
String chatFileSize(int bytes) {
  if (bytes < _kib) return "$bytes B";
  if (bytes < _kib * _kib) return "${(bytes / _kib).toStringAsFixed(1)} KB";
  return "${(bytes / (_kib * _kib)).toStringAsFixed(1)} MB";
}

const int _kib = 1024;
