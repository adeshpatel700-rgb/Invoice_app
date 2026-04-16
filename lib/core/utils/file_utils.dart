import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class FileUtils {
  FileUtils._();

  static String invoiceFileName(String invoiceNumber, String clientName) {
    final String safeClient = clientName
        .replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '')
        .trim()
        .replaceAll(' ', '_');
    return '${invoiceNumber}_${safeClient.isEmpty ? 'Client' : safeClient}.pdf';
  }

  static Future<File> savePdf(Uint8List bytes, String fileName) async {
    // Prefer a user-visible directory first; fallback to app storage.
    final Directory directory = await _resolvePreferredPdfDirectory();
    final String path = '${directory.path}/$fileName';
    final File file = File(path);
    return file.writeAsBytes(bytes, flush: true);
  }

  static Future<void> shareFile(File file, {String? text}) async {
    await Share.shareXFiles(<XFile>[XFile(file.path)], text: text);
  }

  static Future<Directory> _resolvePreferredPdfDirectory() async {
    if (Platform.isAndroid) {
      final Directory downloadsDir = Directory(
        '/storage/emulated/0/Download/InvoiceApp',
      );
      try {
        if (!await downloadsDir.exists()) {
          await downloadsDir.create(recursive: true);
        }
        return downloadsDir;
      } catch (_) {
        // Ignore and fallback to app-private location.
      }
    }

    return _resolvePdfDirectory();
  }

  static Future<Directory> _resolvePdfDirectory() async {
    Directory? baseDirectory;

    if (Platform.isAndroid) {
      try {
        baseDirectory = await getExternalStorageDirectory();
      } catch (_) {
        baseDirectory = null;
      }
    }

    baseDirectory ??= await getApplicationDocumentsDirectory();

    final Directory invoicesDir = Directory('${baseDirectory.path}/invoices');
    if (!await invoicesDir.exists()) {
      await invoicesDir.create(recursive: true);
    }
    return invoicesDir;
  }
}
