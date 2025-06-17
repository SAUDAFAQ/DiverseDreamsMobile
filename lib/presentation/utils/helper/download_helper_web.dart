// download_helper_web.dart

import 'dart:html' as html;
import 'dart:typed_data';

void downloadPDF(Uint8List pdfBytes) {
  final blob = html.Blob([pdfBytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', 'story.pdf')
    ..click();
  html.Url.revokeObjectUrl(url);
}
