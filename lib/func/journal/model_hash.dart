// Dart imports:
import 'dart:io';
import 'dart:isolate';

// Package imports:
import 'package:crypto/crypto.dart';

/// SHA-256 of a file, streamed in a background isolate so multi-GB weights
/// never block the UI.
Future<String> sha256OfFile(String path) {
  return Isolate.run(() async {
    final Digest digest = await sha256.bind(File(path).openRead()).first;
    return digest.toString();
  });
}

/// Size and modification time used to key the hash cache.
Future<({int size, int mtimeMs})?> fileStamp(String path) async {
  final File file = File(path);
  if (!await file.exists()) return null;
  final FileStat stat = await file.stat();
  return (size: stat.size, mtimeMs: stat.modified.millisecondsSinceEpoch);
}
