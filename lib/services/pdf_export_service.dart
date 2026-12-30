import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

/// Generates and shares formatted PDF documents from notes, summaries, and papers.
class PdfExportService {
  /// Strips common Markdown syntax for clean plain-text PDF rendering.
  String stripMarkdown(String text) {
    return text
        .replaceAllMapped(RegExp(r'\*\*(.+?)\*\*'), (m) => m.group(1) ?? '')
        .replaceAllMapped(RegExp(r'\*(.+?)\*'), (m) => m.group(1) ?? '')
        .replaceAll(RegExp(r'^#{1,6}\s*', multiLine: true), '')
        .replaceAll(RegExp(r'^>\s?', multiLine: true), '')
        .replaceAll('`', '');
  }

  String _sanitizeForPdf(String text) {
    // Standard PDF Type1 fonts only support Latin-1 characters.
    return text.replaceAll(RegExp(r'[^\x00-\xFF]'), ' ');
  }

  /// Creates a PDF in the temporary directory and opens the platform share sheet.
  Future<File> exportAndShare({
    required String title,
    required String content,
    String? subtitle,
  }) async {
    final doc = pw.Document();
    final cleanTitle = _sanitizeForPdf(title);
    final cleanSubtitle = subtitle != null ? _sanitizeForPdf(subtitle) : null;
    final cleanBody = _sanitizeForPdf(stripMarkdown(content));
    final paragraphs = cleanBody
        .split('\n')
        .map((line) => line.trimRight())
        .toList();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  cleanTitle,
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                if (cleanSubtitle != null && cleanSubtitle.isNotEmpty) ...[
                  pw.SizedBox(height: 4),
                  pw.Text(
                    cleanSubtitle,
                    style: const pw.TextStyle(
                      fontSize: 11,
                      color: PdfColors.grey700,
                    ),
                  ),
                ],
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          ...paragraphs.map(
            (line) => line.isEmpty
                ? pw.SizedBox(height: 8)
                : pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Text(
                      line,
                      style: const pw.TextStyle(fontSize: 11, lineSpacing: 3),
                    ),
                  ),
          ),
        ],
      ),
    );

    final dir = await getTemporaryDirectory();
    final safeName = title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    final fileName = '${safeName.isEmpty ? 'padhai_export' : safeName}.pdf';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsBytes(await doc.save());

    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], subject: title, text: title),
    );

    return file;
  }
}
