import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/features/option_settings/screens/product_editor/product_editor_screen.dart";
import "package:sky_dive/features/option_settings/widgets/index.dart";
import "package:sky_dive/features/website/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 商品设置（对齐 CC `RemoteProductsView`）：业务名称 + 页面 / 项目 / 方案，
/// 未税价、税率与含税价。点按查看或修改，滑动删除，右上角新增。
class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    ManagedProduct p,
    DeletionMode mode,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref.read(managedProductsProvider.notifier).remove(p, mode);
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
    final state = ref.watch(managedProductsProvider);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    bool allows(String op) => session?.allows(_module, op) ?? false;
    final money = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: _moneyDigits,
    );
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.optionProducts),
        actions: <Widget>[
          if (allows("add"))
            IconButton(
              tooltip: l10n.commonAdd,
              icon: const Icon(LucideIcons.plus),
              onPressed: () => showProductEditor(context),
            ),
        ],
      ),
      body: WebsiteAsyncList<List<ManagedProduct>>(
        state: state,
        hint: l10n.productPriceHint,
        onRefresh: ref.read(managedProductsProvider.notifier).refresh,
        onRetry: () => ref.invalidate(managedProductsProvider),
        builder: (items) => <Widget>[
          if (items.isEmpty)
            SkyEmptyState(
              icon: LucideIcons.tag,
              title: l10n.productEmpty,
              description: l10n.productEmptyHint,
            ),
          for (final p in items)
            DeletionSwipe(
              key: ValueKey(p.id),
              scope: DeletionScope.standard,
              enabled: allows("delete") && !state.isLoading,
              onDelete: (mode) => _remove(context, ref, p, mode),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => showProductEditor(context, product: p),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      SkySemanticSpacing.cardPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SkySpacing.s8,
                      children: <Widget>[
                        Text(p.itemName, style: theme.textTheme.titleSmall),
                        Text(
                          <String>[
                            ProductLabels.page(l10n, p.itemType),
                            ProductLabels.item(l10n, p.itemType, p.itemCode),
                            ProductLabels.variant(
                              l10n,
                              p.itemType,
                              p.itemCode,
                              p.itemVariant,
                            ),
                          ].join(" · "),
                          style: muted,
                        ),
                        Text(
                          "${l10n.productPriceExclTax}: ${p.priceExclTax} · "
                          "${l10n.productTaxPercent}: ${p.taxPercent}",
                          style: muted,
                        ),
                        Text(
                          "${l10n.productPriceInclTax}: "
                          "${money.format(p.priceInclTax)}",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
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
const int _moneyDigits = 2;
