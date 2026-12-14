import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/accounts/controllers/index.dart";
import "package:sky_dive/features/accounts/domain/index.dart";
import "package:sky_dive/features/accounts/screens/account_editor/account_editor_screen.dart";
import "package:sky_dive/features/accounts/widgets/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 创建账号与赋权（对齐 CC `RemoteAccountsView`）：头像、昵称 / 账号、身份、赋权状态与有效期。
/// 点按编辑（`optionSettings.modify`），滑动删除（`delete`，超级管理员不可删），右上角新建（`add`）。
class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    ManagedAccount a,
    DeletionMode mode,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref.read(managedAccountsProvider.notifier).remove(a, mode);
      if (context.mounted) SkyToast.success(context, l10n.accountDeleted);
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
    final locale = Localizations.localeOf(context);
    final state = ref.watch(managedAccountsProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final now = DateTime.now();
    String time(DateTime t) =>
        "${BusinessTime.formatDate(t, locale.toLanguageTag())} "
        "${BusinessTime.formatTime(t, locale.toLanguageTag())}";
    String identities(ManagedAccount a) =>
        (session?.rules.staffIdentities ?? const <StaffIdentityRule>[])
            .where((i) => a.account.identities.contains(i.code))
            .map(
              (i) =>
                  session?.identityLabel(i.code, locale.languageCode) ?? i.code,
            )
            .join(" · ");

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleAccounts),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.accountCreate,
              icon: const Icon(LucideIcons.userPlus),
              onPressed: () => showAccountEditor(context),
            ),
        ],
      ),
      body: WebsiteAsyncList<List<ManagedAccount>>(
        state: state,
        hint: l10n.accountMultiRoleHint,
        onRefresh: ref.read(managedAccountsProvider.notifier).refresh,
        onRetry: () => ref.invalidate(managedAccountsProvider),
        builder: (items) => <Widget>[
          if (items.isEmpty)
            SkyEmptyState(
              icon: LucideIcons.users,
              title: l10n.accountEmpty,
              description: l10n.accountEmptyHint,
            ),
          for (final a in items)
            DeletionSwipe(
              key: ValueKey(a.id),
              scope: DeletionScope.standard,
              enabled:
                  allows("delete") &&
                  !a.account.isSuperAdministrator &&
                  !state.isLoading,
              onDelete: (mode) => _remove(context, ref, a, mode),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: allows("modify")
                      ? () => showAccountEditor(context, account: a)
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SkySpacing.s12,
                      children: <Widget>[
                        StaffAvatar(url: a.account.avatarPath),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: SkySpacing.s4,
                            children: <Widget>[
                              Text(
                                a.account.preferredName,
                                style: theme.textTheme.titleSmall,
                              ),
                              Text(a.account.loginName, style: muted),
                              if (a.account.identities.isNotEmpty)
                                Text(
                                  identities(a),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              Text(
                                a.revoked
                                    ? l10n.accountRevoked
                                    : a.activeAt(now)
                                    ? l10n.accountActive
                                    : l10n.accountInactive,
                                style: muted,
                              ),
                              Text(
                                "${time(a.validFrom)} → "
                                "${a.validUntil == null ? l10n.accountNoExpiry : time(a.validUntil!)}",
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

const String _module = "optionSettings";
