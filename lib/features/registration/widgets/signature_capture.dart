import "dart:ui" as ui;

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 全屏横屏手写签名（对齐 CC `SignatureCaptureView`）。确认返回 PNG，取消返回 null。
Future<Uint8List?> showSignatureCapture(BuildContext context) async {
  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.landscapeRight,
    DeviceOrientation.landscapeLeft,
  ]);
  if (!context.mounted) return null;
  try {
    return await showDialog<Uint8List>(
      context: context,
      useSafeArea: false,
      barrierDismissible: false,
      builder: (_) => const Dialog.fullscreen(child: _SignatureCapture()),
    );
  } finally {
    // 恢复为工程默认（跟随 Info.plist / Manifest）。
    await SystemChrome.setPreferredOrientations(const <DeviceOrientation>[]);
  }
}

class _SignatureCapture extends StatefulWidget {
  const _SignatureCapture();

  @override
  State<_SignatureCapture> createState() => _SignatureCaptureState();
}

class _SignatureCaptureState extends State<_SignatureCapture> {
  final List<List<Offset>> _strokes = <List<Offset>>[];
  bool _exporting = false;

  /// 按笔迹外框 + 留白裁切，2 倍渲染成 PNG（对齐 CC 的 inset 16 / scale 2）。
  Future<Uint8List?> _export() async {
    final points = _strokes.expand((s) => s);
    if (points.isEmpty) return null;
    var bounds = Rect.fromPoints(points.first, points.first);
    for (final p in points) {
      bounds = bounds.expandToInclude(Rect.fromPoints(p, p));
    }
    bounds = bounds.inflate(_inset);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..scale(_scale)
      ..translate(-bounds.left, -bounds.top);
    _SignaturePainter(_strokes).paint(canvas, bounds.size);
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      (bounds.width * _scale).ceil(),
      (bounds.height * _scale).ceil(),
    );
    picture.dispose();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }

  Future<void> _confirm() async {
    setState(() => _exporting = true);
    final png = await _export();
    if (!mounted) return;
    setState(() => _exporting = false);
    if (png != null) Navigator.of(context).pop(png);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // 签名纸面固定白底黑字：要进 PDF 存档，不随深色主题变化。
    return Theme(
      data: theme.copyWith(scaffoldBackgroundColor: Colors.white),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          automaticallyImplyLeading: false,
          title: Text(
            l10n.signature,
            style: theme.textTheme.titleSmall?.copyWith(color: Colors.black),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: _strokes.isEmpty
                  ? null
                  : () => setState(_strokes.clear),
              child: Text(l10n.clearSignature),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.commonCancel),
            ),
            TextButton(
              onPressed: _strokes.isEmpty || _exporting ? null : _confirm,
              child: Text(l10n.signatureConfirm),
            ),
          ],
        ),
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanStart: (d) {
            HapticFeedback.selectionClick();
            setState(() => _strokes.add(<Offset>[d.localPosition]));
          },
          onPanUpdate: (d) =>
              setState(() => _strokes.last.add(d.localPosition)),
          child: CustomPaint(
            painter: _SignaturePainter(_strokes),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}

class _SignaturePainter extends CustomPainter {
  _SignaturePainter(this.strokes);

  final List<List<Offset>> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in strokes) {
      if (stroke.length == 1) {
        canvas.drawCircle(
          stroke.first,
          _strokeWidth / 2,
          paint..style = PaintingStyle.fill,
        );
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final p in stroke.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  // 笔迹每帧都在变，直接重绘。
  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) => true;
}

/// 笔宽与 CC `PKInkingTool(.pen, width: 3)` 一致。
const double _strokeWidth = 3;
const double _inset = SkySpacing.s16;
const double _scale = 2;
