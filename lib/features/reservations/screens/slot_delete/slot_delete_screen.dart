import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 航线删除 / 取消确认（对齐 CC `RemoteSlotDeletePreview`）。
///
/// 先取服务端预览：会波及哪些顾客、提交要带的令牌。确认后带令牌与版本提交，
/// 服务端据此保证"删掉的正是预览里看到的那批人"。
class SlotDeleteScreen extends ConsumerStatefulWidget {
  const SlotDeleteScreen({super.key, required this.loadId, required this.mode});

  final int loadId;
  final DeletionMode mode;

  @override
  ConsumerState<SlotDeleteScreen> createState() => _SlotDeleteScreenState();
}

class _SlotDeleteScreenState extends ConsumerState<SlotDeleteScreen> {
  bool _submitting = false;
  final String _requestId = newRequestId();

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final preview = ref
        .read(slotDeletionPreviewProvider(widget.loadId, widget.mode))
        .requireValue;
    if (!await confirmDeletion(context, widget.mode)) return;
    HapticFeedback.mediumImpact();
    setState(() => _submitting = true);
    try {
      await ref
          .read(reservationsRepositoryProvider)
          .deleteSlot(preview, _requestId);
      ref.invalidate(reservationBoardControllerProvider);
      if (!mounted) return;
      SkyToast.success(context, l10n.deletionDone);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      SkyToast.error(context, localizedFailureMessage(error, l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final preview = ref.watch(
      slotDeletionPreviewProvider(widget.loadId, widget.mode),
    );
    final value = preview.value;

    final Widget body;
    if (value == null && preview.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(preview.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: preview.isLoading,
            onRetry: () => ref.invalidate(
              slotDeletionPreviewProvider(widget.loadId, widget.mode),
            ),
          ),
        ],
      );
    } else {
      final names =
          value?.customerNames ??
          List<String>.filled(_skeletonRows, BoneMock.name);
      body = Skeletonizer(
        enabled: value == null,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            Text(l10n.slotDeleteBody, style: theme.textTheme.bodyMedium),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            InfoSection(
              title: null,
              children: <Widget>[
                InfoRow(l10n.slotCode, widget.loadId.toString()),
                InfoRow(
                  deletionModeLabel(widget.mode, l10n),
                  l10n.slotDeleteAffected(names.length),
                ),
              ],
            ),
            if (names.isNotEmpty)
              InfoSection(
                title: l10n.slotCustomers,
                children: <Widget>[
                  for (final name in names)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: SkySpacing.s6,
                      ),
                      child: Text(name, style: theme.textTheme.bodyMedium),
                    ),
                ],
              ),
            SkyButton(
              label: deletionModeLabel(widget.mode, l10n),
              variant: SkyButtonVariant.danger,
              isLoading: _submitting,
              onPressed: value == null || _submitting ? null : _submit,
            ),
          ],
        ),
      );
    }

    return PopScope(
      canPop: !_submitting,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.slotDeleteTitle)),
        body: body,
      ),
    );
  }
}

const int _skeletonRows = 3;
