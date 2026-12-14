import "dart:typed_data";

import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/features/auth/controllers/auth_controller.dart";

part "staff_avatar_controller.g.dart";

/// 员工头像（地址带版本参数，换头像即换地址，可放心按地址缓存）。
/// 「我的」、航班名单、账号管理共用。
@riverpod
Future<Uint8List> staffAvatar(Ref ref, String url) =>
    ref.watch(authRepositoryProvider).avatar(url);
