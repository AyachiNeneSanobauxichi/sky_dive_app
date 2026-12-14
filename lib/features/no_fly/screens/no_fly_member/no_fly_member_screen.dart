import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/no_fly/controllers/index.dart";
import "package:sky_dive/features/no_fly/domain/index.dart";
import "package:sky_dive/features/no_fly/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 单个会员的禁飞（会员详情进入）。姓名与会员号由调用方带入。
class NoFlyMemberScreen extends ConsumerWidget {
  const NoFlyMemberScreen({super.key, required this.person});

  final NoFlyPerson person;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moduleNoFly)),
      body: RefreshIndicator(
        onRefresh: () async =>
            ref.invalidate(noFlyStatusControllerProvider(person.memberId)),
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
            NoFlyCard(person: person),
            Text(
              l10n.noFlyDateHint,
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
