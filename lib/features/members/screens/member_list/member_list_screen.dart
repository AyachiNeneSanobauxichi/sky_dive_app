import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/members/controllers/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/members/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 会员查询（对齐 CC `RemoteMembersView`）：独立跳伞员 / 学员分开，姓名或会员编号搜索，
/// 卡片显示昵称、设施使用号、书类审核状态；点进会员详情。
class MemberListScreen extends ConsumerStatefulWidget {
  const MemberListScreen({super.key, required this.type});

  final MemberType type;

  @override
  ConsumerState<MemberListScreen> createState() => _MemberListScreenState();
}

class _MemberListScreenState extends ConsumerState<MemberListScreen> {
  late final _search = TextEditingController(
    text: ref.read(memberQueryProvider(widget.type)),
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
      await ref.read(memberListProvider(widget.type).notifier).loadMore();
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
    final state = ref.watch(memberListProvider(widget.type));
    final paged = state.value;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final List<Widget> rows;
    if (paged == null && state.hasError) {
      rows = <Widget>[
        SkyRetryCard(
          message: localizedFailureMessage(state.error!, l10n),
          retryLabel: l10n.commonRetry,
          isRetrying: state.isLoading,
          onRetry: () => ref.invalidate(memberListProvider(widget.type)),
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
                  subtitle: Text(BoneMock.words(2)),
                ),
            ],
          ),
        ),
      ];
    } else if (paged.items.isEmpty) {
      rows = <Widget>[
        SkyEmptyState(
          icon: LucideIcons.userSearch,
          title: memberTypeLabel(widget.type, l10n),
          description: l10n.memberNoRecords,
        ),
      ];
    } else {
      rows = <Widget>[
        for (final m in paged.items)
          Card(
            key: ValueKey(m.memberId),
            margin: const EdgeInsets.only(bottom: SkySpacing.s8),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: Icon(
                widget.type == MemberType.school
                    ? LucideIcons.graduationCap
                    : LucideIcons.user,
              ),
              title: Text(m.preferredName),
              subtitle: Text(
                "${m.loginNo} · ${m.documentReviewedAt == null ? l10n.memberPendingReview : l10n.memberDocumentsApproved}",
                style: muted,
              ),
              trailing: const Icon(LucideIcons.chevronRight),
              onTap: () =>
                  context.push(context.childLocation(<String>[m.memberId])),
            ),
          ),
        if (paged.hasMore)
          TextButton(
            onPressed: _loadingMore ? null : _loadMore,
            child: Text(l10n.commonLoadMore),
          ),
      ];
    }

    return Scaffold(
      appBar: AppBar(title: Text(memberTypeLabel(widget.type, l10n))),
      body: RefreshIndicator(
        onRefresh: () => ref
            .read(memberListProvider(widget.type).notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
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
              maxLength: MemberRules.maxQueryLength,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.memberSearchHint,
                prefixIcon: const Icon(LucideIcons.search),
                counterText: "",
              ),
              onSubmitted: ref
                  .read(memberQueryProvider(widget.type).notifier)
                  .submit,
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            ...rows,
          ],
        ),
      ),
    );
  }
}

const int _skeletonRows = 6;
