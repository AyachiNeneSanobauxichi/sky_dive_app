// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 当前账号的素材草稿存储；换账号即换目录。

@ProviderFor(mediaDraftStore)
final mediaDraftStoreProvider = MediaDraftStoreProvider._();

/// 当前账号的素材草稿存储；换账号即换目录。

final class MediaDraftStoreProvider
    extends
        $FunctionalProvider<MediaDraftStore, MediaDraftStore, MediaDraftStore>
    with $Provider<MediaDraftStore> {
  /// 当前账号的素材草稿存储；换账号即换目录。
  MediaDraftStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaDraftStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaDraftStoreHash();

  @$internal
  @override
  $ProviderElement<MediaDraftStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MediaDraftStore create(Ref ref) {
    return mediaDraftStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaDraftStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaDraftStore>(value),
    );
  }
}

String _$mediaDraftStoreHash() => r'943a578c8d6bbecd9996353fd2b10d8489cbd20f';

/// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
/// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。

@ProviderFor(MediaController)
final mediaControllerProvider = MediaControllerFamily._();

/// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
/// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。
final class MediaControllerProvider
    extends $AsyncNotifierProvider<MediaController, MediaState> {
  /// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
  ///
  /// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
  /// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。
  MediaControllerProvider._({
    required MediaControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mediaControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mediaControllerHash();

  @override
  String toString() {
    return r'mediaControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MediaController create() => MediaController();

  @override
  bool operator ==(Object other) {
    return other is MediaControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mediaControllerHash() => r'86dd2c0d48072f22f27006ccaaf5f400fb73756f';

/// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
/// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。

final class MediaControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MediaController,
          AsyncValue<MediaState>,
          MediaState,
          FutureOr<MediaState>,
          String
        > {
  MediaControllerFamily._()
    : super(
        retry: null,
        name: r'mediaControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
  ///
  /// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
  /// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。

  MediaControllerProvider call(String bookingId) =>
      MediaControllerProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'mediaControllerProvider';
}

/// 一位顾客的素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件只生成本机草稿；"上传"按分片续传，完成后通知服务端转存云盘；
/// 全部就绪且没有草稿时才能发交付邮件。页面离开即停止本机传输（下次从已收字节续传）。

abstract class _$MediaController extends $AsyncNotifier<MediaState> {
  late final _$args = ref.$arg as String;
  String get bookingId => _$args;

  FutureOr<MediaState> build(String bookingId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MediaState>, MediaState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MediaState>, MediaState>,
              AsyncValue<MediaState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 航班名单批量发送素材邮件（对齐 CC 名单页「发送素材邮件」）。
///
/// 先读所有所选顾客的素材：只要有一位没有素材、有未就绪素材或本机还有草稿，
/// 整批都不发（返回 false）。都就绪后逐位提交；同一位顾客同一组素材的请求号
/// 在重试间保持不变，成功后才丢弃。名单页 watch 它以在页面存续期间保留请求号。

@ProviderFor(MediaBatchDelivery)
final mediaBatchDeliveryProvider = MediaBatchDeliveryProvider._();

/// 航班名单批量发送素材邮件（对齐 CC 名单页「发送素材邮件」）。
///
/// 先读所有所选顾客的素材：只要有一位没有素材、有未就绪素材或本机还有草稿，
/// 整批都不发（返回 false）。都就绪后逐位提交；同一位顾客同一组素材的请求号
/// 在重试间保持不变，成功后才丢弃。名单页 watch 它以在页面存续期间保留请求号。
final class MediaBatchDeliveryProvider
    extends $NotifierProvider<MediaBatchDelivery, void> {
  /// 航班名单批量发送素材邮件（对齐 CC 名单页「发送素材邮件」）。
  ///
  /// 先读所有所选顾客的素材：只要有一位没有素材、有未就绪素材或本机还有草稿，
  /// 整批都不发（返回 false）。都就绪后逐位提交；同一位顾客同一组素材的请求号
  /// 在重试间保持不变，成功后才丢弃。名单页 watch 它以在页面存续期间保留请求号。
  MediaBatchDeliveryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaBatchDeliveryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaBatchDeliveryHash();

  @$internal
  @override
  MediaBatchDelivery create() => MediaBatchDelivery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$mediaBatchDeliveryHash() =>
    r'8df32de7af81b46c5a5c79daa66b31d47439e591';

/// 航班名单批量发送素材邮件（对齐 CC 名单页「发送素材邮件」）。
///
/// 先读所有所选顾客的素材：只要有一位没有素材、有未就绪素材或本机还有草稿，
/// 整批都不发（返回 false）。都就绪后逐位提交；同一位顾客同一组素材的请求号
/// 在重试间保持不变，成功后才丢弃。名单页 watch 它以在页面存续期间保留请求号。

abstract class _$MediaBatchDelivery extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
