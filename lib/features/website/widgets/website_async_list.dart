import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 网页管理列表页的统一四态：骨架 / 错误重试 / 内容（含页首说明）。
class WebsiteAsyncList<T> extends StatelessWidget {
  const WebsiteAsyncList({
    super.key,
    required this.state,
    required this.hint,
    required this.onRefresh,
    required this.onRetry,
    required this.builder,
  });

  final AsyncValue<T> state;
  final String hint;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final List<Widget> Function(T data) builder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final data = state.value;
    return RefreshIndicator(
      onRefresh: () => onRefresh().catchError((Object _) {
        // 失败由错误态展示。
      }),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          SkySemanticSpacing.screenPadding,
          SkySpacing.s16,
          SkySemanticSpacing.screenPadding,
          SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
        ),
        children: <Widget>[
          Text(
            hint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: SkySemanticSpacing.itemGap),
          if (data == null && state.hasError)
            SkyRetryCard(
              message: localizedFailureMessage(state.error!, l10n),
              retryLabel: l10n.commonRetry,
              isRetrying: state.isLoading,
              onRetry: onRetry,
            )
          else if (data == null)
            Skeletonizer(
              child: Column(
                children: <Widget>[
                  for (var i = 0; i < _skeletonRows; i++)
                    ListTile(
                      title: Text(BoneMock.words(2)),
                      subtitle: Text(BoneMock.words(6)),
                    ),
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: SkySemanticSpacing.itemGap,
              children: builder(data),
            ),
        ],
      ),
    );
  }
}

const int _skeletonRows = 3;
