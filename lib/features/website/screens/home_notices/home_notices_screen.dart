import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/website/controllers/index.dart";
import "package:sky_dive/features/website/domain/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 主页通知（对齐 CC `HomeWebsiteNotificationsView`）：固定 5 个号位，
/// 显示当前界面语言的内容与是否可见；点开编辑，已存在的可滑动删除。
class HomeNoticesScreen extends ConsumerWidget {
  const HomeNoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = WebsiteLanguage.of(
      Localizations.localeOf(context).languageCode,
    );
    final state = ref.watch(homeNoticesProvider);
    final canDelete = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.allows(_module, "delete") ?? false,
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.websiteHomeNotices)),
      body: WebsiteAsyncList<List<HomeNotice>>(
        state: state,
        hint: l10n.websiteHomeNoticesHint,
        onRefresh: ref.read(homeNoticesProvider.notifier).refresh,
        onRetry: () => ref.invalidate(homeNoticesProvider),
        builder: (notices) => <Widget>[
          for (final n in notices)
            DeletionSwipe(
              key: ValueKey(n.id),
              scope: DeletionScope.standard,
              enabled: canDelete && n.exists,
              onDelete: (mode) async {
                try {
                  await ref.read(homeNoticesProvider.notifier).remove(n, mode);
                  if (context.mounted) {
                    SkyToast.success(context, l10n.websiteDeleted);
                  }
                } on Object catch (error) {
                  if (context.mounted) {
                    SkyToast.error(
                      context,
                      localizedFailureMessage(error, l10n),
                    );
                  }
                }
              },
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () =>
                      context.push(context.childLocation(<String>["${n.id}"])),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SkySpacing.s8,
                      children: <Widget>[
                        Row(
                          spacing: SkySpacing.s8,
                          children: <Widget>[
                            Text(
                              "${n.id}",
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                n.date,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            Icon(
                              n.visibleIn(language)
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: SkyIconSize.sm,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                        Text(
                          n.text(language).content.trim().isEmpty
                              ? l10n.websiteNoticeEmpty
                              : n.text(language).content,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium,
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

const String _module = "notifications";
