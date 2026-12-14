import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/data/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 顾客素材交付（对齐 CC `RemoteBookingMediaView`）。
///
/// 选文件 → 本机草稿 → 分片上传（可续传）→ 服务端转存云盘 → 全部就绪后发交付邮件。
class BookingMediaScreen extends ConsumerWidget {
  const BookingMediaScreen({super.key, required this.bookingId});

  final String bookingId;

  MediaController _controller(WidgetRef ref) =>
      ref.read(mediaControllerProvider(bookingId).notifier);

  Future<void> _guard(
    BuildContext context,
    Future<void> Function() action, {
    String? success,
  }) async {
    final l10n = AppLocalizations.of(context);
    try {
      await action();
      if (context.mounted && success != null) {
        SkyToast.success(context, success);
      }
    } on Object catch (error) {
      if (context.mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  Future<void> _choose(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: mediaFileExtensions,
      allowMultiple: true,
    );
    if (result == null || !context.mounted) return;
    final files = <({String path, String name})>[
      for (final f in result.files)
        if (f.path != null) (path: f.path!, name: f.name),
    ];
    await _guard(context, () async {
      final errors = await _controller(ref).importFiles(files);
      if (errors.isNotEmpty && context.mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, _draftErrorLabel(errors.first, l10n));
      }
    });
  }

  Future<void> _deliver(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.mediaDeliver),
        content: Text(l10n.mediaDeliverHint),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.mediaDeliver),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await _guard(
      context,
      _controller(ref).deliver,
      success: l10n.mediaDeliverQueued,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(mediaControllerProvider(bookingId));
    final media = state.value;

    final Widget body;
    if (media == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(mediaControllerProvider(bookingId)),
          ),
        ],
      );
    } else if (media == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                title: Text(BoneMock.name),
                subtitle: Text(BoneMock.words(2)),
              ),
          ],
        ),
      );
    } else {
      body = _content(context, ref, media);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.mediaTitle)),
      body: body,
    );
  }

  Widget _content(BuildContext context, WidgetRef ref, MediaState media) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final overview = media.overview;
    final busy = media.busy;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return RefreshIndicator(
      onRefresh: () => _controller(ref).refresh().catchError((Object _) {
        // 失败由错误态展示。
      }),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          Text(overview.customerName, style: theme.textTheme.titleMedium),
          const SizedBox(height: SkySpacing.s8),
          Text(l10n.mediaHint, style: muted),
          const SizedBox(height: SkySpacing.s4),
          Text(
            l10n.mediaMaximum(formatBytes(overview.maximumFileBytes)),
            style: muted,
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          if (!overview.configured)
            SkyEmptyState(
              icon: LucideIcons.hardDrive,
              title: l10n.mediaTitle,
              description: l10n.mediaUnconfigured,
            )
          else ...<Widget>[
            SkyButton(
              label: l10n.mediaChoose,
              variant: SkyButtonVariant.secondary,
              onPressed: busy ? null : () => _choose(context, ref),
            ),
            if (media.drafts.isNotEmpty) ...<Widget>[
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              Text(l10n.mediaDrafts, style: theme.textTheme.titleSmall),
              for (final draft in media.drafts)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _iconFor(draft.contentType),
                    size: SkyIconSize.md,
                  ),
                  title: Text(draft.name),
                  subtitle: Text(formatBytes(draft.byteSize)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: l10n.commonCancel,
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: SkyIconSize.md,
                        ),
                        onPressed: busy
                            ? null
                            : () => _guard(
                                context,
                                () => _controller(ref).removeDraft(draft),
                              ),
                      ),
                      IconButton(
                        tooltip: l10n.mediaUpload,
                        icon: const Icon(
                          LucideIcons.upload,
                          size: SkyIconSize.md,
                        ),
                        onPressed: busy
                            ? null
                            : () => _guard(
                                context,
                                () => _controller(ref).upload(draft),
                              ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          Text(l10n.mediaUploads, style: theme.textTheme.titleSmall),
          if (overview.assets.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: SkySpacing.s12),
              child: Text(l10n.mediaEmpty, style: muted),
            ),
          for (final asset in overview.assets)
            _AssetTile(
              asset: asset,
              busy: busy,
              onAction: (action) => _guard(
                context,
                () => _controller(ref).assetAction(asset, action),
              ),
            ),
          if (overview.deliveries.isNotEmpty) ...<Widget>[
            const SizedBox(height: SkySemanticSpacing.itemGap),
            for (final d in overview.deliveries)
              InfoRow(l10n.mediaDeliver, _deliveryLabel(d.state, l10n)),
          ],
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          SkyButton(
            label: l10n.mediaDeliver,
            isLoading: busy,
            onPressed: canDeliverMedia(media)
                ? () => _deliver(context, ref)
                : null,
          ),
        ],
      ),
    );
  }
}

class _AssetTile extends StatelessWidget {
  const _AssetTile({
    required this.asset,
    required this.busy,
    required this.onAction,
  });

  final MediaAsset asset;
  final bool busy;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final receiving = asset.state == MediaAssetState.receiving;
    final progress = asset.byteSize == 0
        ? 0.0
        : asset.receivedBytes / asset.byteSize;
    final canCancel =
        asset.state == MediaAssetState.receiving ||
        asset.state == MediaAssetState.queued ||
        asset.state == MediaAssetState.failed;
    final color = switch (asset.state) {
      MediaAssetState.ready => context.statusColors.success,
      MediaAssetState.failed => theme.colorScheme.error,
      _ => theme.colorScheme.onSurfaceVariant,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(_iconFor(asset.contentType), size: SkyIconSize.md),
              const SizedBox(width: SkySpacing.s8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(asset.fileName, style: theme.textTheme.bodyMedium),
                    Text(
                      _assetLabel(asset.state, l10n),
                      style: theme.textTheme.bodySmall?.copyWith(color: color),
                    ),
                  ],
                ),
              ),
              if (asset.state == MediaAssetState.failed)
                IconButton(
                  tooltip: l10n.mediaRetry,
                  icon: const Icon(LucideIcons.refreshCw, size: SkyIconSize.md),
                  onPressed: busy ? null : () => onAction(MediaAction.retry),
                ),
              if (canCancel)
                IconButton(
                  tooltip: l10n.mediaCancel,
                  icon: const Icon(LucideIcons.x, size: SkyIconSize.md),
                  onPressed: busy ? null : () => onAction(MediaAction.cancel),
                ),
            ],
          ),
          if (receiving) ...<Widget>[
            const SizedBox(height: SkySpacing.s4),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: SkySpacing.s4),
            Text(
              l10n.mediaProgress(
                formatBytes(asset.receivedBytes),
                formatBytes(asset.byteSize),
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

IconData _iconFor(String contentType) =>
    contentType.startsWith("video/") ? LucideIcons.video : LucideIcons.image;

String _assetLabel(MediaAssetState state, AppLocalizations l10n) =>
    switch (state) {
      MediaAssetState.receiving => l10n.mediaReceiving,
      MediaAssetState.queued => l10n.mediaQueued,
      MediaAssetState.uploading => l10n.mediaUploading,
      MediaAssetState.ready => l10n.mediaReady,
      MediaAssetState.cancelled => l10n.mediaCancelled,
      MediaAssetState.failed => l10n.mediaFailed,
    };

String _deliveryLabel(MediaDeliveryState state, AppLocalizations l10n) =>
    switch (state) {
      MediaDeliveryState.sent => l10n.mediaSent,
      MediaDeliveryState.queued => l10n.mediaMailQueued,
      MediaDeliveryState.cancelled => l10n.mediaCancelled,
      MediaDeliveryState.review => l10n.mediaMailReview,
    };

String _draftErrorLabel(MediaDraftError error, AppLocalizations l10n) =>
    switch (error) {
      MediaDraftError.tooLarge => l10n.mediaErrorTooLarge,
      MediaDraftError.unsupported => l10n.mediaErrorUnsupported,
      MediaDraftError.tooMany => l10n.mediaErrorTooMany,
    };

const int _skeletonRows = 4;
