import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/no_fly/controllers/index.dart";
import "package:sky_dive/features/no_fly/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 一位会员的禁飞卡片（对齐 CC `NoFlyPersonLayout` + `RemoteMemberNoFlyView`）。
///
/// 状态：未禁飞 / 禁飞待生效 / 禁飞。可设生效日与备注：
/// 未禁飞时「禁飞」（`noFly.add`）；已设置时「保存」（`noFly.modify`）与「取消禁飞」（`noFly.delete`）。
/// 设置与取消各自持有请求号，成功后换新；失败重试复用。
class NoFlyCard extends ConsumerStatefulWidget {
  const NoFlyCard({super.key, required this.person});

  final NoFlyPerson person;

  @override
  ConsumerState<NoFlyCard> createState() => _NoFlyCardState();
}

class _NoFlyCardState extends ConsumerState<NoFlyCard> {
  final _note = TextEditingController();
  String? _date;
  int? _loadedRevision;
  bool _saving = false;
  String _saveRequestId = newRequestId();
  String _revokeRequestId = newRequestId();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  /// 服务端状态到达或变化时重置表单（对齐 CC 每次 load 后覆盖输入）。
  void _sync(NoFlyStatus status) {
    final revision = status.rule?.revision ?? -1;
    if (_loadedRevision == revision) return;
    _loadedRevision = revision;
    _date = status.rule?.effectiveFrom ?? BusinessTime.todayKey();
    _note.text = status.rule?.note ?? "";
  }

  Future<void> _pickDate() async {
    final initial = BusinessTime.dateOf(_date ?? BusinessTime.todayKey())!;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (picked != null) setState(() => _date = BusinessTime.keyOf(picked));
  }

  Future<void> _run(Future<void> Function() action, VoidCallback onDone) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await action();
      onDone();
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.financeSaved);
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final provider = noFlyStatusControllerProvider(widget.person.memberId);
    final state = ref.watch(provider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final status = state.value;
    final person = widget.person;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    if (status == null && state.hasError) {
      return SkyRetryCard(
        message: localizedFailureMessage(state.error!, l10n),
        retryLabel: l10n.commonRetry,
        isRetrying: state.isLoading,
        onRetry: () => ref.invalidate(provider),
      );
    }
    if (status != null) _sync(status);
    final rule = status?.rule;
    final active = rule?.active ?? false;
    final banned = rule?.bannedOn(BusinessTime.todayKey()) ?? false;
    final canSave = allows(active ? "modify" : "add") && !_saving;
    final canRevoke = allows("delete") && !_saving;
    final stateColor = banned
        ? theme.colorScheme.error
        : theme.colorScheme.primary;
    final date = _date;

    return Skeletonizer(
      enabled: status == null,
      child: Card(
        margin: const EdgeInsets.only(bottom: SkySpacing.s12),
        child: Padding(
          padding: const EdgeInsets.all(SkySemanticSpacing.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: SkySpacing.s8,
            children: <Widget>[
              Row(
                spacing: SkySpacing.s12,
                children: <Widget>[
                  CircleAvatar(
                    radius: SkyIconSize.lg / 2 + SkySpacing.s4,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Text(
                      person.name.isEmpty ? "" : person.name.characters.first,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(person.name, style: theme.textTheme.titleSmall),
                        if (person.nickname?.isNotEmpty ?? false)
                          Text(
                            "${l10n.noFlyNickname}: ${person.nickname}",
                            style: muted,
                          ),
                        if (person.loginNo.isNotEmpty)
                          Text(
                            "${l10n.memberFacilityNumber}: ${person.loginNo}",
                            style: muted,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                spacing: SkySpacing.s8,
                children: <Widget>[
                  Icon(
                    active ? LucideIcons.circleX : LucideIcons.circleCheck,
                    color: stateColor,
                    size: SkyIconSize.md,
                  ),
                  Text(
                    !active
                        ? l10n.noFlyCanFly
                        : banned
                        ? l10n.noFlyBanned
                        : l10n.noFlyScheduled,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: stateColor,
                    ),
                  ),
                ],
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(LucideIcons.calendar),
                title: Text(l10n.noFlyDate),
                subtitle: Text(
                  date == null
                      ? ""
                      : BusinessTime.formatDate(
                          BusinessTime.instantAt(date, 0, 0)!,
                          locale,
                        ),
                ),
                enabled: canSave,
                onTap: canSave ? _pickDate : null,
              ),
              TextField(
                controller: _note,
                enabled: canSave,
                maxLength: NoFlyRules.maxNoteLength,
                minLines: _noteLines,
                maxLines: null,
                decoration: InputDecoration(labelText: l10n.memberNote),
              ),
              if (status?.legacySuspended ?? false)
                Text(
                  l10n.memberLegacySuspended,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              if (active) ...<Widget>[
                if (allows("modify"))
                  OutlinedButton(
                    onPressed: canSave && date != null
                        ? () => _run(
                            () => ref
                                .read(provider.notifier)
                                .save(
                                  requestId: _saveRequestId,
                                  effectiveFrom: date,
                                  note: _note.text,
                                ),
                            () => _saveRequestId = newRequestId(),
                          )
                        : null,
                    child: Text(l10n.commonSave),
                  ),
                SkyButton(
                  label: l10n.noFlyLift,
                  isLoading: _saving,
                  onPressed: canRevoke
                      ? () => _run(
                          () => ref
                              .read(provider.notifier)
                              .revoke(_revokeRequestId),
                          () => _revokeRequestId = newRequestId(),
                        )
                      : null,
                ),
              ] else
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.error,
                    foregroundColor: theme.colorScheme.onError,
                    minimumSize: const Size.fromHeight(
                      SkyControlSize.buttonMedium,
                    ),
                  ),
                  onPressed: canSave && date != null
                      ? () => _run(
                          () => ref
                              .read(provider.notifier)
                              .save(
                                requestId: _saveRequestId,
                                effectiveFrom: date,
                                note: _note.text,
                              ),
                          () => _saveRequestId = newRequestId(),
                        )
                      : null,
                  child: Text(l10n.noFlyBanned),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

const String _module = "noFly";
const int _noteLines = 2;
const int _firstYear = 2020;
const int _lastYear = 2100;
