import "dart:typed_data";

import "package:flutter/material.dart";
import "package:printing/printing.dart";

/// 全屏查看文件（附件、证据、打印预览）：图片可缩放；PDF 用系统打印预览（自带分享 / 打印）。
///
/// 对齐 CC 的 QuickLook / 打印面板。只在内存里展示，不落临时文件。
Future<void> showSkyDocumentViewer(
  BuildContext context, {
  required String title,
  required Uint8List bytes,
  required bool pdf,
}) => showDialog<void>(
  context: context,
  builder: (context) => Dialog.fullscreen(
    child: Scaffold(
      appBar: AppBar(title: Text(title), leading: const CloseButton()),
      body: pdf
          ? PdfPreview(
              build: (_) async => bytes,
              pdfFileName: title,
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
            )
          : InteractiveViewer(
              maxScale: _maxScale,
              child: Center(child: Image.memory(bytes)),
            ),
    ),
  ),
);

const double _maxScale = 5;
