import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/no_fly/controllers/index.dart";
import "package:sky_dive/features/no_fly/domain/index.dart";
import "package:sky_dive/features/no_fly/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 禁飞管理（对齐 CC `RemoteMemberNoFlyListView`）：默认列出生效中的禁飞；
/// 输入姓名 / 昵称 / 设施使用号搜索后改为匹配的会员，清空搜索回到名单。
/// 只有 `noFly.use` 也能处理已有禁飞，不依赖登记模块。
class NoFlyScreen extends ConsumerStatefulWidget {
  const NoFlyScreen({super.key});

  @override
  ConsumerState<NoFlyScreen> createState() => _NoFlyScreenState();
}

class _NoFlyScreenState extends ConsumerState<NoFlyScreen> {
  late final _search = TextEditingController(
    text: ref.read(noFlyQueryProvider),
  );
  bool _loadingMore = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _loadMore() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loadingMore = true);
    try {
      await ref.read(noFlyPeopleProvider.notifier).loadMore();
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(noFlyPeopleProvider);
    final searching = ref.watch(noFlyQueryProvider).isNotEmpty;
    final paged = state.value;

    final List<Widget> rows;
    if (paged == null && state.hasError) {
      rows = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(noFlyPeopleProvider),
        ),
      ];
    } else if (paged == null || (state.isLoading && !state.isRefreshing)) {
      rows = <Widget>[
        Skeletonizer(
          child: Column(
            children: <Widget>[
              for (var i = 0; i < _skeletonRows; i++)
                ListTile(
                  leading: const Icon(LucideIcons.user),
                  title: Text(BoneMock.name),
                  subtitle: Text(BoneMock.words(3)),
                ),
            ],
          ),
        ),
      ];
    } else if (paged.items.isEmpty) {
      rows = <Widget>[
        SkyEmptyState(
          icon: searching ? LucideIcons.userSearch : LucideIcons.shieldCheck,
          title: searching ? l10n.noFlyNoPeople : l10n.moduleNoFly,
          description: searching ? l10n.noFlySearchHint : l10n.noFlyDateHint,
        ),
      ];
    } else {
      rows = <Widget>[
        for (final p in paged.items)
          NoFlyCard(key: ValueKey(p.memberId), person: p),
        if (paged.hasMore)
          TextButton(
            onPressed: _loadingMore ? null : _loadMore,
            child: Text(l10n.commonLoadMore),
          ),
      ];
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moduleNoFly)),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(noFlyStatusControllerProvider);
          await ref.read(noFlyPeopleProvider.notifier).refresh().catchError((
            Object _,
          ) {
            // 失败由错误态展示。
          });
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            TextField(
              controller: _search,
              maxLength: NoFlyRules.maxQueryLength,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.noFlySearchHint,
                prefixIcon: const Icon(LucideIcons.search),
                counterText: "",
                suffixIcon: searching
                    ? IconButton(
                        tooltip: l10n.statsReset,
                        icon: const Icon(LucideIcons.x),
                        onPressed: () {
                          _search.clear();
                          ref.read(noFlyQueryProvider.notifier).submit("");
                        },
                      )
                    : null,
              ),
              onSubmitted: ref.read(noFlyQueryProvider.notifier).submit,
            ),
            Text(
              l10n.noFlyDateHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            ...rows,
          ],
        ),
      ),
    );
  }
}

const int _skeletonRows = 4;
