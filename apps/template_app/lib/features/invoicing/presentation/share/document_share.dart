import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Hands a PDF to the system share sheet (e-mail, WhatsApp, Drive…), with
/// a subject and a ready-written message for apps that use them.
///
/// Uses the share sheet only: no contacts, SMS or storage permission is
/// needed, which keeps the Play listing free of sensitive permissions.
abstract final class DocumentShare {
  /// Whether the user picked an app (false when they backed out).
  static Future<bool> pdf({
    required Uint8List bytes,
    required String fileName,
    required String subject,
    required String message,
  }) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(bytes, flush: true);
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: subject,
        text: message,
      ),
    );
    return result.status == ShareResultStatus.success ||
        result.status == ShareResultStatus.unavailable;
  }

  /// A CSV export through the share sheet (Drive, e-mail, Files…).
  static Future<void> csv({
    required String contents,
    required String fileName,
    required String subject,
  }) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    // A byte-order mark so Excel opens accents and € correctly.
    await file.writeAsString('\uFEFF$contents', flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: subject,
      ),
    );
  }
}
