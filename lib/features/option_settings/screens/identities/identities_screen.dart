import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 身份设置（对齐 CC `ServiceIdentitySettingsContent`）。
///
/// 身份列表就是会话规则里的 `staffIdentities`：改名 / 新增 / 删除后刷新会话，
/// 全 App 的身份显示名随之更新。超级管理员身份不可删除。
class IdentitiesScreen extends ConsumerWidget {
  const IdentitiesScreen({super.key});

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
    String done,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await action();
      if (context.mounted) SkyToast.success(context, done);
    } on Object catch (error) {
      if (context.mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final language = _labelKey(Localizations.localeOf(context).languageCode);
    final identities = session?.rules.staffIdentities ?? const [];
    final ctrl = ref.read(identitySettingsProvider.notifier);

    Future<void> edit(IdentityDraft draft) async {
      final saved = await showIdentityEditor(context, draft, language);
      if (saved == null || !context.mounted) return;
      await _run(context, () => ctrl.save(saved), l10n.identitySaved);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.optionIdentities),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.commonAdd,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => edit(
                IdentityDraft(
                  code: newRequestId(),
                  labels: <String, String>{
                    for (final key in OptionRules.identityLanguages) key: "",
                  },
                ),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ctrl.reload().catchError((Object error) {
          if (context.mounted) {
            SkyToast.error(context, localizedFailureMessage(error, l10n));
          }
        }),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (final identity in identities)
              Padding(
                padding: const EdgeInsets.only(
                  bottom: SkySemanticSpacing.itemGap,
                ),
                child: DeletionSwipe(
                  key: ValueKey(identity.code),
                  scope: DeletionScope.standard,
                  enabled:
                      identity.code != StaffIdentity.superAdministrator &&
                      allows("delete"),
                  onDelete: (mode) => _run(
                    context,
                    () => ctrl.remove(identity, mode),
                    l10n.identityDeleted,
                  ),
                  child: Card(
                    margin: EdgeInsets.zero,
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      enabled: allows("modify"),
                      minTileHeight: SkyControlSize.buttonLarge,
                      leading: Icon(
                        identity.code == StaffIdentity.superAdministrator
                            ? LucideIcons.shieldCheck
                            : LucideIcons.idCard,
                      ),
                      title: Text(
                        identity.labels[language] ??
                            identity.labels[_fallbackLanguage] ??
                            identity.code,
                      ),
                      subtitle:
                          identity.code == StaffIdentity.superAdministrator
                          ? Text(l10n.identityLocked)
                          : null,
                      trailing: const Icon(LucideIcons.pencil),
                      onTap: () => edit(
                        IdentityDraft(
                          code: identity.code,
                          labels: Map<String, String>.of(identity.labels),
                          revision: identity.revision,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 编辑当前界面语言下的身份名；新建（revision 为 0）时其他语言的空名先沿用它。
/// 返回 null 表示取消。
Future<IdentityDraft?> showIdentityEditor(
  BuildContext context,
  IdentityDraft draft,
  String language,
) => showDialog<IdentityDraft>(
  context: context,
  builder: (_) => _IdentityEditorDialog(draft: draft, language: language),
);

class _IdentityEditorDialog extends StatefulWidget {
  const _IdentityEditorDialog({required this.draft, required this.language});

  final IdentityDraft draft;
  final String language;

  @override
  State<_IdentityEditorDialog> createState() => _IdentityEditorDialogState();
}

class _IdentityEditorDialogState extends State<_IdentityEditorDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.draft.labels[widget.language] ?? "",
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _name.text.trim();
    if (value.isEmpty) {
      HapticFeedback.mediumImpact();
      return;
    }
    final labels = Map<String, String>.of(widget.draft.labels)
      ..[widget.language] = value;
    if (widget.draft.revision == 0) {
      for (final key in OptionRules.identityLanguages) {
        if ((labels[key] ?? "").trim().isEmpty) labels[key] = value;
      }
    }
    Navigator.of(context).pop(widget.draft.copyWith(labels: labels));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(l10n.optionIdentities),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          TextField(
            controller: _name,
            autofocus: true,
            maxLength: OptionRules.maxName,
            decoration: InputDecoration(labelText: l10n.identityName),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _submit(),
          ),
          if (widget.draft.revision == 0)
            Text(
              l10n.identityNameHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          onPressed: _name.text.trim().isEmpty ? null : _submit,
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// 界面语言 → BB 标签键（`zh` 用 `zh-cn`）。
String _labelKey(String languageCode) =>
    languageCode == "zh" ? "zh-cn" : languageCode;

const String _module = "optionSettings";
const String _fallbackLanguage = "en";
