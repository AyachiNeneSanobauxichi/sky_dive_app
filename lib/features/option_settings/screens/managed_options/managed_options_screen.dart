import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/features/option_settings/screens/option_editor/option_editor_screen.dart";
import "package:sky_dive/features/option_settings/widgets/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 跳伞地点 / 飞机设置（对齐 CC `RemoteOperationalOptionsView`）：含停用项；
/// 点按修改（`modify`），滑动删除（`delete`，地点用地点删除口径），右上角新增（`add`）。
class ManagedOptionsScreen extends ConsumerWidget {
  const ManagedOptionsScreen({super.key, required this.kind});

  final OptionKind kind;

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    ManagedOption o,
    DeletionMode mode,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref.read(managedOptionsProvider(kind).notifier).remove(o, mode);
      if (context.mounted) SkyToast.success(context, l10n.optionDeleted);
    } on Object catch (error) {
      if (context.mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(managedOptionsProvider(kind));
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final title = kind.isLocation ? l10n.optionDropZones : l10n.optionAircraft;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.commonAdd,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => showOptionEditor(context, kind),
            ),
        ],
      ),
      body: WebsiteAsyncList<List<ManagedOption>>(
        state: state,
        hint: kind.isLocation ? l10n.optionLocationPhotoHint : title,
        onRefresh: ref.read(managedOptionsProvider(kind).notifier).refresh,
        onRetry: () => ref.invalidate(managedOptionsProvider(kind)),
        builder: (items) => <Widget>[
          if (items.isEmpty)
            SkyEmptyState(
              icon: kind.isLocation ? LucideIcons.mapPin : LucideIcons.plane,
              title: l10n.optionEmpty,
              description: l10n.optionEmptyHint,
            ),
          for (final o in items)
            DeletionSwipe(
              key: ValueKey(o.id),
              scope: kind.isLocation
                  ? DeletionScope.location
                  : DeletionScope.standard,
              enabled: allows("delete") && !state.isLoading,
              onDelete: (mode) => _remove(context, ref, o, mode),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  enabled: allows("modify"),
                  minTileHeight: SkyControlSize.buttonLarge,
                  leading: kind.isLocation
                      ? OptionPhoto(url: o.photoUrl)
                      : null,
                  title: Text(o.name),
                  subtitle: Text(
                    <String>[
                      if (o.shortCode case final code? when code.isNotEmpty)
                        code,
                      if (!o.enabled) l10n.optionUnavailable,
                    ].join(" · "),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  trailing: const Icon(LucideIcons.chevronRight),
                  onTap: () => showOptionEditor(context, kind, option: o),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

const String _module = "optionSettings";
