import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:mobile_scanner/mobile_scanner.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 扫兑换卷二维码，返回原始内容（格式由调用方校验）。只用于检索，不核销。
Future<String?> scanGiftQuery(BuildContext context) =>
    Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        fullscreenDialog: true,
        builder: (_) => const _GiftQueryScanner(),
      ),
    );

class _GiftQueryScanner extends StatefulWidget {
  const _GiftQueryScanner();

  @override
  State<_GiftQueryScanner> createState() => _GiftQueryScannerState();
}

class _GiftQueryScannerState extends State<_GiftQueryScanner> {
  final _scanner = MobileScannerController(
    formats: const <BarcodeFormat>[BarcodeFormat.qrCode],
  );
  bool _done = false;

  @override
  void dispose() {
    _scanner.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final value = capture.barcodes.firstOrNull?.rawValue;
    if (_done || value == null) return;
    _done = true;
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.scanTitle)),
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          MobileScanner(
            controller: _scanner,
            onDetect: _onDetect,
            errorBuilder: (context, _) => ColoredBox(
              color: theme.colorScheme.surface,
              child: SkyEmptyState(
                icon: LucideIcons.scanLine,
                title: l10n.scanTitle,
                description: l10n.scanUnavailable,
              ),
            ),
          ),
          IgnorePointer(
            child: Center(
              child: Container(
                width: _frameSize,
                height: _frameSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(SkyRadius.lg),
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: SkyBorderWidth.thick,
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

const double _frameSize = 240;
