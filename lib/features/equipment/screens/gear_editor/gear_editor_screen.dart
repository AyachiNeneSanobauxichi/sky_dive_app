import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/equipment/controllers/index.dart";
import "package:sky_dive/features/equipment/domain/index.dart";
import "package:sky_dive/features/equipment/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 伞具新增 / 详情（对齐 CC `RemoteEquipmentEditor`）。
///
/// - 新增：所有者默认「基地」，保存成功后返回列表；
/// - 详情：有修改权限才可编辑，保存后刷新；资料无未保存修改、工程师结论为可用且有
///   Repack 日期时，可「登记本次备用伞 Repack」，并展示 Repack 历史。
/// - 请求号在内容不变时复用（网络重试幂等），内容一变就换新。
class GearEditorScreen extends ConsumerStatefulWidget {
  const GearEditorScreen({super.key, this.equipmentId});

  /// null = 新增。
  final String? equipmentId;

  @override
  ConsumerState<GearEditorScreen> createState() => _GearEditorScreenState();
}

class _GearEditorScreenState extends ConsumerState<GearEditorScreen> {
  /// 新增时预生成的伞具 id；重试保持不变。
  final String _newId = newRequestId();

  GearDraft? _base;
  GearDraft? _draft;
  String? _loadedHash;

  String _requestId = newRequestId();
  GearDraft? _requestFor;
  String _repackRequestId = newRequestId();
  bool _saving = false;

  bool get _isNew => widget.equipmentId == null;
  bool get _dirty => _draft != null && _draft != _base;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isNew && _draft == null) {
      final base = GearDraft(
        ownerName: AppLocalizations.of(context).gearBaseOwner,
      );
      _base = base;
      _draft = base;
    }
  }

  /// 详情数据到达（或保存后刷新）时重置表单基线。
  void _sync(Gear gear) {
    if (_loadedHash == gear.sourceHash && _draft != null) return;
    final draft = GearDraft.fromGear(gear);
    _loadedHash = gear.sourceHash;
    _base = draft;
    _draft = draft;
  }

  /// 同一份内容复用请求号；内容变了换新，避免服务端把新内容当成重放。
  String _requestIdFor(GearDraft draft) {
    if (_requestFor != draft) {
      _requestFor = draft;
      _requestId = newRequestId();
    }
    return _requestId;
  }

  Future<void> _run(Future<void> Function() action, String success) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await action();
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, success);
    } on Object catch (error) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      SkyToast.error(context, localizedFailureMessage(error, l10n));
      rethrow;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final draft = _draft!;
    final requestId = _requestIdFor(draft);
    final id = widget.equipmentId;
    try {
      if (id == null) {
        await _run(
          () => ref
              .read(gearListControllerProvider.notifier)
              .add(_newId, draft, requestId),
          l10n.gearSaved,
        );
        if (!mounted) return;
        _base = draft;
        Navigator.of(context).pop();
      } else {
        await _run(
          () => ref
              .read(gearDetailControllerProvider(id).notifier)
              .save(draft, requestId),
          l10n.gearSaved,
        );
      }
    } on Object {
      // 已提示。
    }
  }

  Future<void> _recordRepack(String repackDate) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.gearRecordRepack),
        content: Text("${l10n.gearRepackDate}: $repackDate"),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.gearRecordRepack),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _run(
        () => ref
            .read(gearDetailControllerProvider(widget.equipmentId!).notifier)
            .recordRepack(
              requestId: _repackRequestId,
              repackDate: repackDate,
              note: _draft?.note ?? "",
            ),
        l10n.gearRepackSaved,
      );
      _repackRequestId = newRequestId();
    } on Object {
      // 已提示；请求号保留供重试。
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final id = widget.equipmentId;

    Widget body;
    GearDetail? detail;
    if (id == null) {
      body = _form(
        context,
        existing: const <GearDocumentSlot, GearDocument>{},
        editable: true,
        confirmer: session?.account.displayName ?? "",
      );
    } else {
      final state = ref.watch(gearDetailControllerProvider(id));
      detail = state.value;
      if (detail == null && state.hasError) {
        body = ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            SkyRetryCard(
              message: localizedFailureMessage(state.error!, l10n),
              retryLabel: l10n.commonRetry,
              isRetrying: state.isLoading,
              onRetry: () => ref.invalidate(gearDetailControllerProvider(id)),
            ),
          ],
        );
      } else if (detail == null) {
        body = Skeletonizer(
          child: ListView(
            padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  title: Text(BoneMock.words(2)),
                  subtitle: Text(BoneMock.words(4)),
                ),
            ],
          ),
        );
      } else {
        _sync(detail.gear);
        final editable = session?.allows("parachutePacks", "modify") ?? false;
        body = _form(
          context,
          gear: detail.gear,
          history: detail.history,
          existing: detail.gear.submitted.documents,
          editable: editable,
          confirmer: editable
              ? session?.account.displayName ?? ""
              : detail.gear.authority?.engineerName ?? "",
        );
      }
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
        appBar: AppBar(
          title: Text(
            id == null
                ? l10n.addEquipment
                : detail?.gear.displayName ?? l10n.gearInformation,
          ),
        ),
        body: body,
      ),
    );
  }

  Widget _form(
    BuildContext context, {
    Gear? gear,
    List<GearHistory> history = const <GearHistory>[],
    required Map<GearDocumentSlot, GearDocument> existing,
    required bool editable,
    required String confirmer,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final draft = _draft!;
    final valid = draft.validWith(existing);
    final repackDate = draft.lastRepackDate;
    final canRepack =
        gear != null &&
        editable &&
        !_dirty &&
        !_saving &&
        gear.authority?.approved == true &&
        repackDate != null;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        GearFields(
          // 保存后内容指纹变化：重建表单，让输入框回到服务端最新值。
          key: ValueKey(_loadedHash),
          draft: draft,
          onChanged: (next) => setState(() => _draft = next),
          existing: existing,
          equipmentId: gear?.equipmentId,
          editable: editable,
          busy: _saving,
          confirmer: confirmer,
        ),
        if (editable) ...<Widget>[
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          SkyButton(
            label: l10n.commonSave,
            isLoading: _saving,
            onPressed: valid && (_isNew || _dirty) ? _save : null,
          ),
        ],
        if (gear != null) ...<Widget>[
          const SizedBox(height: SkySemanticSpacing.sectionGap),
          Text(l10n.gearHistory, style: theme.textTheme.titleSmall),
          const SizedBox(height: SkySpacing.s8),
          if (editable) ...<Widget>[
            OutlinedButton.icon(
              onPressed: canRepack ? () => _recordRepack(repackDate) : null,
              icon: const Icon(LucideIcons.badgeCheck, size: SkyIconSize.md),
              label: Text(l10n.gearRecordRepack),
            ),
            if (_dirty)
              Padding(
                padding: const EdgeInsets.only(top: SkySpacing.s4),
                child: Text(
                  l10n.gearSaveBeforeRepack,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
          for (final h in history) _HistoryTile(history: h),
        ],
      ],
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.history});

  final GearHistory history;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final a = history.authority;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    String row(String label, String? value) =>
        "$label: ${value == null || value.isEmpty ? missingValue : value}";
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: SkySpacing.s8),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text(
        "${BusinessTime.formatDate(a.confirmedAt, locale)} "
        "${BusinessTime.formatTime(a.confirmedAt, locale)}",
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: Text(a.engineerName, style: muted),
      children: <Widget>[
        Text(row(l10n.gearLastRepack, a.confirmedRepackDate), style: muted),
        Text(row(l10n.gearRepackEnd, a.repackValidUntil), style: muted),
        Text(
          row(
            l10n.gearUsability,
            a.approved ? l10n.gearAvailable : l10n.gearUnavailable,
          ),
          style: muted,
        ),
        Text(row(l10n.gearNote, a.note), style: muted),
      ],
    );
  }
}

const int _skeletonRows = 8;
