import 'dart:async';
import 'dart:html' as html;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Web-specific download trigger using HTML Blob & Anchor element.
Future<bool> downloadWebResume(String assetPath, String downloadFileName) async {
  try {
    final ByteData bytesData = await rootBundle.load(assetPath);
    final Uint8List bytes = bytesData.buffer.asUint8List();

    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', downloadFileName)
      ..style.display = 'none';

    html.document.body?.children.add(anchor);
    anchor.click();
    anchor.remove();
    html.Url.revokeObjectUrl(url);
    return true;
  } catch (e) {
    debugPrint('Web resume download error: $e');
    return false;
  }
}
