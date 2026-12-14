import "dart:typed_data";
import "dart:ui" as ui;

import "package:flutter/painting.dart";
import "package:pdf/pdf.dart";
import "package:pdf/widgets.dart" as pw;

/// 登记确认 PDF（对齐 CC `VisitorConsentPDF`）：资料与三份条款原文分页，最后一页是签名。
///
/// 正文用 Flutter 自己的排版画成页面图片再装进 PDF：系统字体天然支持中日文，
/// 不必在包里塞几 MB 的 CJK 字体，也不会因 PDF 内置字体缺字而出现方块。
abstract final class ConsentPdfBuilder {
  static Future<Uint8List> build({
    required String body,
    required String signatureTitle,
    required Uint8List signaturePng,
  }) async {
    final document = pw.Document();
    for (final page in await _textPages(body)) {
      _addImagePage(document, page);
    }
    _addImagePage(document, await _signaturePage(signatureTitle, signaturePng));
    return document.save();
  }

  /// 纯文字 PDF（学习评价打印等复用同一套中日文排版）。
  static Future<Uint8List> text(String body) async {
    final document = pw.Document();
    for (final page in await _textPages(body)) {
      _addImagePage(document, page);
    }
    return document.save();
  }

  static void _addImagePage(pw.Document document, Uint8List png) {
    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.fill),
      ),
    );
  }

  /// 按行分页：一行放不下当前页就整行挪到下一页，不截断文字。
  static Future<List<Uint8List>> _textPages(String body) async {
    final painter = TextPainter(
      text: TextSpan(text: body, style: _bodyStyle),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: _contentWidth);
    final lines = painter.computeLineMetrics();
    final pages = <Uint8List>[];
    var top = 0.0;
    var index = 0;
    while (index < lines.length) {
      var bottom = top;
      while (index < lines.length) {
        final line = lines[index];
        final lineBottom = line.baseline + line.descent;
        if (lineBottom - top > _contentHeight && bottom > top) break;
        bottom = lineBottom;
        index++;
      }
      final offsetTop = top;
      final height = bottom - top;
      pages.add(
        await _renderPage((canvas) {
          canvas
            ..save()
            ..clipRect(Rect.fromLTWH(_margin, _margin, _contentWidth, height))
            ..translate(_margin, _margin - offsetTop);
          painter.paint(canvas, Offset.zero);
          canvas.restore();
        }),
      );
      top = bottom;
    }
    painter.dispose();
    return pages;
  }

  static Future<Uint8List> _signaturePage(String title, Uint8List png) async {
    final codec = await ui.instantiateImageCodec(png);
    final image = (await codec.getNextFrame()).image;
    final titlePainter = TextPainter(
      text: TextSpan(text: title, style: _titleStyle),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: _contentWidth);
    final scale = [
      _signatureMaxWidth / (image.width == 0 ? 1 : image.width),
      _signatureMaxHeight / (image.height == 0 ? 1 : image.height),
    ].reduce((a, b) => a < b ? a : b);
    final bytes = await _renderPage((canvas) {
      titlePainter.paint(canvas, const Offset(_margin, _margin));
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromLTWH(
          _margin,
          _signatureTop,
          image.width * scale,
          image.height * scale,
        ),
        Paint()..filterQuality = FilterQuality.high,
      );
    });
    titlePainter.dispose();
    image.dispose();
    return bytes;
  }

  /// 白底 A4 页面，按 [_pixelRatio] 倍渲染保证打印清晰。
  static Future<Uint8List> _renderPage(void Function(Canvas) paint) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..scale(_pixelRatio)
      ..drawRect(
        const Rect.fromLTWH(0, 0, _pageWidth, _pageHeight),
        Paint()..color = const Color(0xFFFFFFFF),
      );
    paint(canvas);
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      (_pageWidth * _pixelRatio).round(),
      (_pageHeight * _pixelRatio).round(),
    );
    picture.dispose();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data!.buffer.asUint8List();
  }

  // PDF 版式常量（单位：pt，A4 = 595 × 842），与 CC 一致。纸面固定黑字白底，不跟随主题。
  static const double _pageWidth = 595;
  static const double _pageHeight = 842;
  static const double _margin = 36;
  static const double _contentWidth = 523;
  static const double _contentHeight = 770;
  static const double _signatureTop = 80;
  static const double _signatureMaxWidth = 480;
  static const double _signatureMaxHeight = 180;
  static const double _pixelRatio = 2;
  static const TextStyle _bodyStyle = TextStyle(
    color: Color(0xFF000000),
    fontSize: 11,
    height: 1.4,
  );
  static const TextStyle _titleStyle = TextStyle(
    color: Color(0xFF000000),
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );
}
