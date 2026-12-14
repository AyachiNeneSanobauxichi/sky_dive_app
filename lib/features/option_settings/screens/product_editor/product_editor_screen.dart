import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/features/option_settings/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 以全屏对话框打开商品编辑页；[product] 为 null 表示新建。
Future<void> showProductEditor(
  BuildContext context, {
  ManagedProduct? product,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => ProductEditorScreen(product: product),
  ),
);

/// 商品新建与修改（对齐 CC `ProductEditor`）。
///
/// 无修改权时只读查看；含税价为本地预览，最终以服务端保存结果为准。
class ProductEditorScreen extends ConsumerStatefulWidget {
  const ProductEditorScreen({super.key, this.product});

  final ManagedProduct? product;

  @override
  ConsumerState<ProductEditorScreen> createState() =>
      _ProductEditorScreenState();
}

class _ProductEditorScreenState extends ConsumerState<ProductEditorScreen> {
  late final ManagedProduct _original =
      widget.product ?? const ManagedProduct();
  late ManagedProduct _item = _original;
  bool _saving = false;

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(managedProductsProvider.notifier).save(_item);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.optionSaved);
      _item = _original;
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final editable =
        session?.allows(_module, _original.id == 0 ? "add" : "modify") ?? false;
    final enabled = editable && !_saving;
    final item = _item;
    final codes = ProductRules.codes(item.itemType);
    final total = ProductRules.taxIncluded(item.priceExclTax, item.taxPercent);
    final money = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: _moneyDigits,
    );

    return PopScope(
      canPop: !_saving && _item == _original,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _item = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.optionProducts),
          actions: <Widget>[
            if (editable)
              TextButton(
                onPressed: enabled && ProductRules.valid(item) ? _save : null,
                child: Text(l10n.commonSave),
              ),
          ],
        ),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            Text(l10n.productDetails, style: theme.textTheme.titleSmall),
            const SizedBox(height: SkySpacing.s8),
            DropdownButtonFormField<int>(
              initialValue: item.itemType,
              decoration: InputDecoration(labelText: l10n.productPage),
              items: <DropdownMenuItem<int>>[
                for (final page in ProductRules.pages)
                  DropdownMenuItem<int>(
                    value: page,
                    child: Text(ProductLabels.page(l10n, page)),
                  ),
              ],
              // 换页面后原项目编号不在新页面范围内时回到「预付款」。
              onChanged: enabled
                  ? (v) => setState(
                      () => _item = item.copyWith(
                        itemType: v!,
                        itemCode: ProductRules.codes(v).contains(item.itemCode)
                            ? item.itemCode
                            : 0,
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            DropdownButtonFormField<int>(
              key: ValueKey(item.itemType),
              initialValue: item.itemCode,
              decoration: InputDecoration(labelText: l10n.productItem),
              items: <DropdownMenuItem<int>>[
                // 服务端已有但不在标准列表里的编号，仍原样展示为「其他商品」。
                if (!codes.contains(item.itemCode))
                  DropdownMenuItem<int>(
                    value: item.itemCode,
                    child: Text(l10n.productOther),
                  ),
                for (final code in codes)
                  DropdownMenuItem<int>(
                    value: code,
                    child: Text(ProductLabels.item(l10n, item.itemType, code)),
                  ),
              ],
              onChanged: enabled
                  ? (v) => setState(() => _item = item.copyWith(itemCode: v!))
                  : null,
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            DropdownButtonFormField<int>(
              key: ValueKey("${item.itemType}-${item.itemCode}"),
              initialValue: item.itemVariant,
              decoration: InputDecoration(labelText: l10n.productVariant),
              items: <DropdownMenuItem<int>>[
                for (final v in ProductRules.variants)
                  DropdownMenuItem<int>(
                    value: v,
                    child: Text(
                      ProductLabels.variant(
                        l10n,
                        item.itemType,
                        item.itemCode,
                        v,
                      ),
                    ),
                  ),
              ],
              onChanged: enabled
                  ? (v) =>
                        setState(() => _item = item.copyWith(itemVariant: v!))
                  : null,
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextFormField(
              initialValue: item.itemName,
              enabled: enabled,
              maxLength: ProductRules.maxName,
              minLines: 1,
              maxLines: _nameLines,
              decoration: InputDecoration(labelText: l10n.productName),
              onChanged: (v) =>
                  setState(() => _item = _item.copyWith(itemName: v)),
            ),
            const SizedBox(height: SkySemanticSpacing.sectionGap),
            Text(l10n.productPricing, style: theme.textTheme.titleSmall),
            const SizedBox(height: SkySpacing.s8),
            TextFormField(
              initialValue: item.priceExclTax,
              enabled: enabled,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(labelText: l10n.productPriceExclTax),
              validator: (v) => ProductRules.price(v ?? "") == null
                  ? l10n.productPriceInvalid
                  : null,
              onChanged: (v) =>
                  setState(() => _item = _item.copyWith(priceExclTax: v)),
            ),
            const SizedBox(height: SkySemanticSpacing.itemGap),
            TextFormField(
              initialValue: item.taxPercent,
              enabled: enabled,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: l10n.productTaxPercent,
                suffixText: "%",
              ),
              validator: (v) => ProductRules.rate(v ?? "") == null
                  ? l10n.productTaxInvalid
                  : null,
              onChanged: (v) =>
                  setState(() => _item = _item.copyWith(taxPercent: v)),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.productPriceInclTax),
              trailing: Text(
                total == null ? "-" : money.format(total),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            Text(
              l10n.productPriceHint,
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

const String _module = "optionSettings";
const int _moneyDigits = 2;
const int _nameLines = 3;
