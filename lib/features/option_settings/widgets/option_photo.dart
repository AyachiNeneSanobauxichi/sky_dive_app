import "dart:typed_data";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";

/// 地点照片圆形头像：优先显示刚选的本地照片，其次服务端照片，都没有显示占位图标。
class OptionPhoto extends ConsumerWidget {
  const OptionPhoto({super.key, this.url, this.local, this.size = listSize});

  /// 列表行尺寸。
  static const double listSize = 52;

  /// 编辑页尺寸。
  static const double editorSize = 72;

  final String? url;
  final Uint8List? local;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final url = this.url;
    final bytes =
        local ??
        (url == null ? null : ref.watch(optionPhotoProvider(url)).value);
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: scheme.surfaceContainerHighest,
      foregroundImage: bytes == null ? null : MemoryImage(bytes),
      child: Icon(
        LucideIcons.mapPin,
        size: size / 2,
        color: scheme.onSurfaceVariant,
      ),
    );
  }
}
