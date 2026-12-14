import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/statistics/data/index.dart";
import "package:sky_dive/features/statistics/domain/index.dart";
import "package:sky_dive/features/statistics/widgets/statistics_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 底部表单面板：标题 + 内容 + 保存。保存失败留在面板里提示，成功才关闭。
Future<void> _showFormSheet(
  BuildContext context, {
  required String title,
  required Widget Function(BuildContext, StateSetter) builder,
  required bool Function() canSave,
  required Future<void> Function() save,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (sheetContext) {
    var saving = false;
    return StatefulBuilder(
      builder: (context, setState) {
        final l10n = AppLocalizations.of(context);
        return PopScope(
          canPop: !saving,
          child: Padding(
            padding: EdgeInsets.only(
              left: SkySemanticSpacing.screenPadding,
              right: SkySemanticSpacing.screenPadding,
              top: SkySpacing.s16,
              bottom:
                  MediaQuery.viewInsetsOf(context).bottom +
                  MediaQuery.paddingOf(context).bottom +
                  SkySpacing.s16,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: SkySpacing.s16),
                  builder(context, setState),
                  const SizedBox(height: SkySemanticSpacing.itemGap),
                  SkyButton(
                    label: l10n.commonSave,
                    isLoading: saving,
                    onPressed: canSave() && !saving
                        ? () async {
                            setState(() => saving = true);
                            try {
                              await save();
                              if (!sheetContext.mounted) return;
                              HapticFeedback.lightImpact();
                              Navigator.of(sheetContext).pop();
                            } on Object catch (error) {
                              if (!context.mounted) return;
                              setState(() => saving = false);
                              SkyToast.error(
                                context,
                                localizedFailureMessage(error, l10n),
                              );
                            }
                          }
                        : null,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  },
);

/// 员工统计人工调整（对齐 CC `StatisticsValueEditor`）。请求号由调用方按内容复用。
Future<void> showStatValueEditor(
  BuildContext context, {
  required StaffStatLine line,
  required String title,
  required Future<void> Function(Map<StatisticMetric, int>) save,
}) {
  final l10n = AppLocalizations.of(context);
  final controllers = <StatisticMetric, TextEditingController>{
    for (final m in line.metrics)
      m: TextEditingController(text: line.value(m).toString()),
  };
  Map<StatisticMetric, int> values() => <StatisticMetric, int>{
    for (final e in controllers.entries) e.key: int.tryParse(e.value.text) ?? 0,
  };
  return _showFormSheet(
    context,
    title: title,
    canSave: () => true,
    save: () => save(values()),
    builder: (context, setState) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySpacing.s12,
      children: <Widget>[
        for (final e in controllers.entries)
          TextField(
            controller: e.value,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(_maxValueDigits),
            ],
            decoration: InputDecoration(labelText: metricLabel(e.key, l10n)),
          ),
        Text(
          l10n.statsOverrideHint,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  ).whenComplete(() {
    for (final c in controllers.values) {
      c.dispose();
    }
  });
}

/// 新增收支项（名称 ≤100）。
Future<void> showFinanceItemEditor(
  BuildContext context, {
  required String direction,
  required Future<void> Function(String name) save,
}) {
  final l10n = AppLocalizations.of(context);
  final name = TextEditingController();
  return _showFormSheet(
    context,
    title: direction == FinanceCodes.income
        ? l10n.financeAddIncome
        : l10n.financeAddExpense,
    canSave: () => name.text.trim().isNotEmpty,
    save: () => save(name.text.trim()),
    builder: (context, setState) => TextField(
      controller: name,
      autofocus: true,
      maxLength: _maxItemName,
      decoration: InputDecoration(labelText: l10n.financeItemName),
      onChanged: (_) => setState(() {}),
    ),
  ).whenComplete(name.dispose);
}

/// 支出单价（双人伞教练 / 摄像 / 叠伞）。只提交改过的项。
Future<void> showFinanceRateEditor(
  BuildContext context, {
  required List<FinanceRate> rates,
  required Future<void> Function(Map<FinanceRate, double>) save,
}) {
  final l10n = AppLocalizations.of(context);
  final controllers = <FinanceRate, TextEditingController>{
    for (final r in rates) r: TextEditingController(text: _plain(r.amount)),
  };
  Map<FinanceRate, double>? changes() {
    final out = <FinanceRate, double>{};
    for (final e in controllers.entries) {
      final v = double.tryParse(e.value.text);
      if (v == null || v < 0) return null;
      if (v != e.key.amount) out[e.key] = v;
    }
    return out;
  }

  return _showFormSheet(
    context,
    title: l10n.financeRates,
    canSave: () => changes()?.isNotEmpty ?? false,
    save: () => save(changes()!),
    builder: (context, setState) => Column(
      spacing: SkySpacing.s12,
      children: <Widget>[
        for (final e in controllers.entries)
          TextField(
            controller: e.value,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: rateLabel(e.key.code, l10n),
              errorText: (double.tryParse(e.value.text) ?? -1) < 0
                  ? l10n.statsInvalidAmount
                  : null,
            ),
            onChanged: (_) => setState(() {}),
          ),
      ],
    ),
  ).whenComplete(() {
    for (final c in controllers.values) {
      c.dispose();
    }
  });
}

/// 录入某日某项金额并附证据（拍照 / 选择 PDF 或图片，≤25MB）。
/// [save] 收到金额与新证据；上传 id 由调用方按证据复用。
Future<void> showFinanceEntryEditor(
  BuildContext context, {
  required FinanceMetric metric,
  required FinanceCell cell,
  required Future<void> Function(double amount, FinanceAttachment? file) save,
}) {
  final l10n = AppLocalizations.of(context);
  final title = financeTitle(metric, l10n);
  final amount = TextEditingController(text: _plain(cell.amount));
  FinanceAttachment? picked;

  Future<void> pick(StateSetter setState, {required bool camera}) async {
    try {
      FinanceAttachment? file;
      if (camera) {
        final shot = await ImagePicker().pickImage(
          source: ImageSource.camera,
          imageQuality: _jpegQuality,
        );
        if (shot != null) {
          file = FinanceAttachment(
            name: shot.name,
            type: _jpeg,
            bytes: await shot.readAsBytes(),
          );
        }
      } else {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: _extensions.keys.toList(),
          withData: true,
        );
        final f = result?.files.firstOrNull;
        final bytes = f?.bytes;
        final type = _extensions[f?.extension?.toLowerCase()];
        if (f != null && bytes != null && type != null) {
          file = FinanceAttachment(name: f.name, type: type, bytes: bytes);
        }
      }
      if (file == null) return;
      if (file.bytes.length > _maxFileBytes) throw const FormatException();
      setState(() => picked = file);
    } on Object {
      if (context.mounted) SkyToast.error(context, l10n.attachmentImportError);
    }
  }

  return _showFormSheet(
    context,
    title: "${cell.day} · $title",
    canSave: () => (double.tryParse(amount.text) ?? -1) >= 0,
    save: () => save(double.parse(amount.text), picked),
    builder: (context, setState) {
      final file = picked;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SkySpacing.s8,
        children: <Widget>[
          TextField(
            controller: amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.financeAmount,
              errorText: (double.tryParse(amount.text) ?? -1) < 0
                  ? l10n.statsInvalidAmount
                  : null,
            ),
            onChanged: (_) => setState(() {}),
          ),
          Text(
            l10n.financeEvidenceOf(title),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (file != null)
            Text(file.name)
          else if (cell.fileName case final name?)
            Text(name),
          Wrap(
            spacing: SkySpacing.s8,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: () => pick(setState, camera: true),
                icon: const Icon(LucideIcons.camera, size: SkyIconSize.md),
                label: Text(l10n.takePhoto),
              ),
              OutlinedButton.icon(
                onPressed: () => pick(setState, camera: false),
                icon: const Icon(LucideIcons.paperclip, size: SkyIconSize.md),
                label: Text(l10n.financeChooseFile),
              ),
            ],
          ),
        ],
      );
    },
  ).whenComplete(amount.dispose);
}

/// 金额输入框初值：不带千分位、整数不带小数点。
String _plain(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toString();

const int _maxValueDigits = 6;
const int _maxItemName = 100;
const int _jpegQuality = 85;
const int _maxFileBytes = 25 * 1024 * 1024;
const String _jpeg = "image/jpeg";
const Map<String, String> _extensions = <String, String>{
  "pdf": "application/pdf",
  "jpg": _jpeg,
  "jpeg": _jpeg,
  "png": "image/png",
};

/// 供打印 / 预览判断文件类型。
bool isPdfBytes(Uint8List bytes) =>
    bytes.length > _pdfMagic.length &&
    String.fromCharCodes(bytes.sublist(0, _pdfMagic.length)) == _pdfMagic;

const String _pdfMagic = "%PDF";
