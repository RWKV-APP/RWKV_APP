import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive_io.dart';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

const g1d = DraftPackage(
  name: 'rwkv7-0.1B-g1d-20260129-ctx8192-mlx-8bit',
  bytes: 181405705,
  sha: '8a388135ed9b2f00d8c852539370fe7b7ec2d42d7a694ed59218f302fced083f',
  files: {
    'config.json': (size: 1563, hash: 'bebd25d3a9ee00e313508b3c0248f101dc59cfb5d811da98a8240b5e812508ca'),
    'model.safetensors': (size: 180506930, hash: 'c68d60531b68291657748468b89cd16b91426bd0dd856762e8c9be923ad81ccb'),
    'model.safetensors.index.json': (size: 42278, hash: 'd4b492cd1791306561acf22049ede152037076cbd1497398150570959c8c5749'),
    'vocab.txt': (size: 840085, hash: 'b6c67ac7567311a6bbe2b3fe9c65f219f9f62f35154fa6806e1807144733655d'),
  },
);

class DraftPackage {
  const DraftPackage({required this.name, required this.bytes, required this.sha, required this.files});

  final String name;
  final int bytes;
  final String sha;
  final Map<String, ({int size, String hash})> files;

  String get raw => 'mollysama/rwkv-mobile-models/resolve/main/mlx/$name.zip';

  Future<bool> valid(Directory directory) async {
    if (await FileSystemEntity.type(directory.path, followLinks: false) != FileSystemEntityType.directory) return false;
    for (final entry in files.entries) {
      final path = p.join(directory.path, entry.key);
      if (await FileSystemEntity.type(path, followLinks: false) != FileSystemEntityType.file) return false;
      final file = File(path);
      if (await file.length() != entry.value.size) return false;
      if ((await sha256.bind(file.openRead()).first).toString() != entry.value.hash) return false;
    }
    return true;
  }

  Future<bool> ready(Directory root) async {
    if (await FileSystemEntity.type(root.path, followLinks: false) != FileSystemEntityType.directory) return false;
    try {
      return await valid(Directory(p.join(root.path, name)));
    } on FileSystemException {
      return false;
    }
  }

  // Only install the four named data files. Archive paths never become output paths.
  Future<void> extract(File zip, Directory stage) async {
    if (await zip.length() != bytes || (await sha256.bind(zip.openRead()).first).toString() != sha) {
      throw const FormatException('Draft archive mismatch');
    }
    final input = InputFileStream(zip.path);
    try {
      final archive = ZipDecoder().decodeStream(input, throwOnError: true);
      for (final entry in files.entries) {
        final member = archive.findFile('$name/${entry.key}');
        if (member == null || member.isSymbolicLink || !member.isFile || member.size != entry.value.size) {
          throw const FormatException('Invalid draft file');
        }
        final output = OutputFileStream(p.join(stage.path, entry.key));
        try {
          member.writeContent(output);
        } finally {
          await output.close();
        }
      }
    } finally {
      await input.close();
    }
    if (!await valid(stage)) throw const FormatException('Draft payload mismatch');
  }

  Future<void> unpack(File zip, Directory stage) => Isolate.run(() => extract(zip, stage));
}

class DraftDownload {
  DraftDownload(this.root, {this.package = g1d, this._client});

  final Directory root;
  final DraftPackage package;
  http.Client? _client;
  bool _cancelled = false;
  bool _busy = false;

  void cancel() {
    _cancelled = true;
    _client?.close();
  }

  Future<bool> ensure({
    required Uri source,
    required Future<bool> Function() consent,
    required void Function(double) progress,
  }) async {
    if (_busy || _cancelled) return false;
    _busy = true;
    Directory? scratch;
    try {
      if (await package.ready(root)) return !_cancelled;
      if (_cancelled || !await consent() || _cancelled) return false;
      if (source.scheme != 'https') throw const FormatException('Invalid draft source');
      await root.create(recursive: true);
      if (await FileSystemEntity.type(root.path, followLinks: false) != FileSystemEntityType.directory) {
        throw const FormatException('Invalid draft cache');
      }
      final temp = await root.createTemp('.partial-');
      scratch = temp;
      final zip = File(p.join(temp.path, 'download.zip'));
      final stage = await Directory(p.join(temp.path, 'verified')).create();
      progress(0);
      final client = _client ??= http.Client();
      final response = await client.send(http.Request('GET', source)).timeout(const Duration(seconds: 30));
      if (response.statusCode != 200 || (response.contentLength != null && response.contentLength != package.bytes)) {
        throw const FormatException('Invalid draft response');
      }
      int count = 0;
      int lastPercent = 0;
      final sink = zip.openWrite();
      try {
        await sink.addStream(
          response.stream.timeout(const Duration(seconds: 30)).map((chunk) {
            if (_cancelled) throw const HttpException('Cancelled');
            count += chunk.length;
            if (count > package.bytes) throw const FormatException('Oversized draft');
            final percent = count * 100 ~/ package.bytes;
            if (percent > lastPercent) {
              lastPercent = percent;
              progress(count / package.bytes);
            }
            return chunk;
          }),
        );
      } finally {
        await sink.close();
      }
      if (_cancelled) return false;
      if (count != package.bytes) throw const FormatException('Incomplete draft');
      await package.unpack(zip, stage);
      if (_cancelled) return false;
      final target = Directory(p.join(root.path, package.name));
      // Replace a damaged cache only after a full replacement has passed verification.
      final type = await FileSystemEntity.type(target.path, followLinks: false);
      if (type == FileSystemEntityType.directory) {
        if (await package.valid(target)) return !_cancelled;
        if (_cancelled) return false;
        await target.rename(p.join(temp.path, 'damaged'));
      } else if (type != FileSystemEntityType.notFound) {
        throw const FormatException('Unsafe draft destination');
      }
      await stage.rename(target.path);
      return !_cancelled;
    } on Exception {
      if (_cancelled) return false;
      rethrow;
    } finally {
      _client?.close();
      _client = null;
      _busy = false;
      if (scratch != null && await scratch.exists()) await scratch.delete(recursive: true);
    }
  }
}
