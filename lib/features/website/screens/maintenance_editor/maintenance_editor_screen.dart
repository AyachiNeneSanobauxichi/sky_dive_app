import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 页面维护新建 / 编辑（对齐 CC `WebsiteMaintenanceEditor`）。
/// 时间按日本时间选择；新建默认现在起一小时、启用。
class MaintenanceEditorScreen extends ConsumerStatefulWidget {
  const MaintenanceEditorScreen({super.key, this.maintenanceId});

  final String? maintenanceId;

  @override
  ConsumerState<MaintenanceEditorScreen> createState() =>
      _MaintenanceEditorScreenState();
}

class _MaintenanceEditorScreenState
    extends ConsumerState<MaintenanceEditorScreen> {
  PageMaintenance? _original;
  PageMaintenance? _item;
  bool _saving = false;

  bool get _dirty => _item != null && _item != _original;

  @override
  void initState() {
    super.initState();
    if (widget.maintenanceId == null) {
      final now = DateTime.now();
      _original = PageMaintenance(
        id: newRequestId(),
        pageUrl: "",
        startsAt: now,
        endsAt: now.add(_defaultLength),
        enabled: true,
      );
      _item = _original;
    }
  }

  /// 先选日期再选时刻，均按东京营业时间解释。
  Future<void> _pick({required bool start}) async {
    final item = _item!;
    final current = BusinessTime.wall(start ? item.startsAt : item.endsAt);
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (time == null) return;
    final instant = BusinessTime.instantAt(
      BusinessTime.keyOf(date),
      time.hour,
      time.minute,
    )!;
    setState(
      () => _item = start
          ? item.copyWith(startsAt: instant)
          : item.copyWith(endsAt: instant),
    );
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(pageMaintenancesProvider.notifier).save(_item!);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.websiteSaved);
      _original = _item;
      Navigator.of(context).pop();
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
    final id = widget.maintenanceId;
    final state = ref.watch(pageMaintenancesProvider);
    if (id != null && _item == null) {
      final loaded = state.value?.where((m) => m.id == id).firstOrNull;
      if (loaded != null) {
        _original = loaded;
        _item = loaded;
      }
    }
    final item = _item;
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final canSave =
        session?.allows(_module, id == null ? "add" : "modify") ?? false;
    final enabled = canSave && !_saving;
    String time(DateTime t) =>
        "${BusinessTime.formatDate(t, locale)} ${BusinessTime.formatTime(t, locale)}";

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _item = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.websiteMaintenance),
          actions: <Widget>[
            TextButton(
              onPressed: enabled && item != null && item.valid ? _save : null,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: item == null
            ? Padding(
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                child: state.hasError
                    ? SkyRetryCard(
                        message: localizedFailureMessage(state.error!, l10n),
                        retryLabel: l10n.commonRetry,
                        isRetrying: state.isLoading,
                        onRetry: () => ref.invalidate(pageMaintenancesProvider),
                      )
                    : state.hasValue
                    ? SkyEmptyState(
                        icon: LucideIcons.searchX,
                        title: l10n.websiteNotFound,
                        description: l10n.websiteNotFoundHint,
                      )
                    : const SizedBox.shrink(),
              )
            : ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                children: <Widget>[
                  TextFormField(
                    initialValue: item.pageUrl,
                    enabled: enabled,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    maxLength: WebsiteRules.maxUrlLength,
                    decoration: InputDecoration(
                      labelText: l10n.websiteMaintenanceUrl,
                    ),
                    onChanged: (v) =>
                        setState(() => _item = _item!.copyWith(pageUrl: v)),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    enabled: enabled,
                    leading: const Icon(LucideIcons.clock),
                    title: Text(l10n.websiteMaintenanceStart),
                    subtitle: Text(time(item.startsAt)),
                    onTap: () => _pick(start: true),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    enabled: enabled,
                    leading: const Icon(LucideIcons.clockAlert),
                    title: Text(l10n.websiteMaintenanceEnd),
                    subtitle: Text(
                      time(item.endsAt),
                      style: item.valid || item.pageUrl.trim().isEmpty
                          ? null
                          : TextStyle(color: theme.colorScheme.error),
                    ),
                    onTap: () => _pick(start: false),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.websiteMaintenanceEnabled),
                    value: item.enabled,
                    onChanged: enabled
                        ? (v) => setState(
                            () => _item = _item!.copyWith(enabled: v),
                          )
                        : null,
                  ),
                  Text(
                    l10n.websiteMaintenanceHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

const String _module = "notifications";
const Duration _defaultLength = Duration(hours: 1);
const int _firstYear = 2020;
const int _lastYear = 2100;
