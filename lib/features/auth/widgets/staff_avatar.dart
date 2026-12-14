import "dart:typed_data";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/features/auth/controllers/staff_avatar_controller.dart";

/// 员工圆形头像：优先刚选的本地照片，其次服务端头像；都没有（或还在下载、下载失败）
/// 时显示 [fallback]，缺省为人形占位图标。
class StaffAvatar extends ConsumerWidget {
  const StaffAvatar({
    super.key,
    this.url,
    this.local,
    this.size = listSize,
    this.fallback,
  });

  static const double listSize = 40;
  static const double editorSize = 64;

  final String? url;
  final Uint8List? local;
  final double size;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final url = this.url;
    final bytes =
        local ??
        (url == null ? null : ref.watch(staffAvatarProvider(url)).value);
    if (bytes != null) {
      return ClipOval(
        child: Image.memory(
          bytes,
          width: size,
          height: size,
          fit: BoxFit.cover,
          gaplessPlayback: true,
        ),
      );
    }
    return fallback ??
        CircleAvatar(
          radius: size / 2,
          backgroundColor: scheme.surfaceContainerHighest,
          child: Icon(
            LucideIcons.user,
            size: size / 2,
            color: scheme.onSurfaceVariant,
          ),
        );
  }
}
