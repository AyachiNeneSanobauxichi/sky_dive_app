import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 现场资料修正（对齐 CC `RemoteBookingEditor(registration:)`）：
/// 只改个人资料，不改套餐 / 航线 / 摄影；修正后须重新确认并签署。
class ProfileEditorScreen extends ConsumerStatefulWidget {
  const ProfileEditorScreen({super.key, required this.participationId});

  final String participationId;

  @override
  ConsumerState<ProfileEditorScreen> createState() =>
      _ProfileEditorScreenState();
}

class _ProfileEditorScreenState extends ConsumerState<ProfileEditorScreen> {
  ReserverInfoEditing? _info;
  bool _dirty = false;
  bool _saving = false;
  String? _error;
  String? _requestId;
  ReserverInfo? _attempted;

  @override
  void dispose() {
    _info?.dispose();
    super.dispose();
  }

  Future<void> _save(ReserverInfo base) async {
    final l10n = AppLocalizations.of(context);
    final info = _info!.apply(base);
    if (info == null) {
      HapticFeedback.mediumImpact();
      setState(() => _error = l10n.commonMissingRequired);
      return;
    }
    if (info != _attempted || _requestId == null) {
      _attempted = info;
      _requestId = newRequestId();
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(registrationControllerProvider(widget.participationId).notifier)
          .correctProfile(info, _requestId!);
      if (!mounted) return;
      SkyToast.success(context, l10n.registrationProfileSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      setState(() {
        _saving = false;
        _error = localizedFailureMessage(error, l10n);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final provider = registrationControllerProvider(widget.participationId);
    final state = ref.watch(provider);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("registration", "modify") ?? false,
      ),
    );
    final record = state.value;
    if (_info == null && record != null) {
      _info = ReserverInfoEditing(record.booking.info);
    }

    final Widget body;
    if (record == null && state.hasError) {
      body = Padding(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        child: SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(provider),
        ),
      );
    } else if (record == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(title: Text(BoneMock.name)),
          ],
        ),
      );
    } else {
      final editable = canModify && record.participation.profileEditable;
      body = ListView(
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          Text(
            l10n.registrationProfileEditHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          ReserverInfoFields(
            editing: _info!,
            enabled: editable && !_saving,
            onChanged: () => setState(() => _dirty = true),
          ),
          if (_error != null) ...<Widget>[
            AuthNotice(message: _error!),
            const SizedBox(height: SkySemanticSpacing.itemGap),
          ],
          SkyButton(
            label: l10n.commonSave,
            isLoading: _saving,
            onPressed: editable ? () => _save(record.booking.info) : null,
          ),
        ],
      );
    }

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.commonEdit)),
        body: body,
      ),
    );
  }
}

const int _skeletonRows = 10;
