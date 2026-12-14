import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/reservations/controllers/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 超时未签到的顾客（对齐 CC `RemoteOverdueBookingsView`）：多选后批量标记爽约。
class OverdueScreen extends ConsumerStatefulWidget {
  const OverdueScreen({super.key});

  @override
  ConsumerState<OverdueScreen> createState() => _OverdueScreenState();
}

class _OverdueScreenState extends ConsumerState<OverdueScreen> {
  bool _selecting = false;
  bool _marking = false;
  final Set<String> _selected = <String>{};

  Future<void> _mark(List<OverdueBooking> all) async {
    final l10n = AppLocalizations.of(context);
    final targets = all.where((b) => _selected.contains(b.bookingId));
    setState(() => _marking = true);
    try {
      await ref.read(overdueControllerProvider.notifier).markNoShow(targets);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.overdueMarked);
      setState(() {
        _selected.clear();
        _selecting = false;
      });
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _marking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final state = ref.watch(overdueControllerProvider);
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("reservations", "modify") ?? false,
      ),
    );
    final items = state.value;
    // 列表刷新后剔除已不在的选中项。
    if (items != null) {
      _selected.retainAll(items.map((b) => b.bookingId));
    }

    final Widget body;
    if (items == null && state.hasError) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(overdueControllerProvider),
          ),
        ],
      );
    } else if (items == null) {
      body = Skeletonizer(
        child: ListView(
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                title: Text(BoneMock.name),
                subtitle: Text(BoneMock.words(3)),
              ),
          ],
        ),
      );
    } else if (items.isEmpty) {
      body = SkyEmptyState(
        icon: LucideIcons.userCheck,
        title: l10n.overdueTitle,
        description: l10n.overdueEmpty,
      );
    } else {
      body = RefreshIndicator(
        onRefresh: () => ref
            .read(overdueControllerProvider.notifier)
            .refresh()
            .catchError((Object _) {
              // 失败由错误态展示。
            }),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, _) =>
              const Divider(height: SkyBorderWidth.hairline),
          itemBuilder: (context, index) {
            final b = items[index];
            final selected = _selected.contains(b.bookingId);
            final subtitle = <String>[
              "${BusinessTime.formatMonthDayTime(b.startAt, locale)} · ${b.planeNo}",
              ?b.phone,
            ].join(" · ");
            return ListTile(
              minTileHeight: SkyControlSize.minTapTarget,
              leading: _selecting
                  ? Icon(
                      selected ? LucideIcons.circleCheck : LucideIcons.circle,
                      size: SkyIconSize.md,
                    )
                  : null,
              title: Text(b.customerName),
              subtitle: Text(subtitle),
              trailing: _selecting
                  ? null
                  : const Icon(LucideIcons.chevronRight, size: SkyIconSize.md),
              onTap: _marking
                  ? null
                  : () {
                      if (_selecting) {
                        HapticFeedback.selectionClick();
                        setState(() {
                          selected
                              ? _selected.remove(b.bookingId)
                              : _selected.add(b.bookingId);
                        });
                      } else {
                        context.push(
                          context.childLocation(<String>[
                            RoutePath.bookingsSegment,
                            b.bookingId,
                          ]),
                        );
                      }
                    },
            );
          },
        ),
      );
    }

    final hasItems = items != null && items.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.overdueTitle),
        actions: <Widget>[
          if (_selecting && hasItems)
            TextButton(
              onPressed: _marking
                  ? null
                  : () => setState(() {
                      _selected.length == items.length
                          ? _selected.clear()
                          : _selected.addAll(items.map((b) => b.bookingId));
                    }),
              child: Text(l10n.commonSelectAll),
            ),
          if (canModify && hasItems)
            TextButton(
              onPressed: _marking
                  ? null
                  : () => setState(() {
                      _selecting = !_selecting;
                      _selected.clear();
                    }),
              child: Text(_selecting ? l10n.commonCancel : l10n.commonSelect),
            ),
        ],
      ),
      body: body,
      bottomNavigationBar: _selecting && hasItems
          ? SafeArea(
              minimum: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
              child: SkyButton(
                label: l10n.overdueMarkNoShow,
                isLoading: _marking,
                onPressed: _selected.isEmpty ? null : () => _mark(items),
              ),
            )
          : null,
    );
  }
}

const int _skeletonRows = 6;
