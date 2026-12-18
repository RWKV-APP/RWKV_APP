import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zone/func/apple_decode.dart';
import 'package:zone/model/file_info.dart';

void main() {
  test('the bundled catalog and the build catalog offer the same eligible Apple weight', () {
    final release = jsonDecode(File('release.json').readAsStringSync()) as Map<String, dynamic>;
    final build = release['build'] as int;
    final bundled = jsonDecode(File('remote/latest.json').readAsStringSync()) as Map<String, dynamic>;
    expect(bundled['configBuild'], build);
    expect(jsonDecode(File('remote/$build.json').readAsStringSync()), bundled);
    final rows = (bundled['chat']['model_config'] as List).cast<Map<String, dynamic>>();
    for (final platform in ['ios', 'macos']) {
      expect(
        rows.any((row) {
          if (row['modelSize'] != 2.9 || !(row['platforms'] as List).contains(platform)) return false;
          return AppleDecode.candidate(FileInfo.fromJSON(row));
        }),
        isTrue,
        reason: platform,
      );
    }
  });

  const path = '/models/2.9b';
  test('a qualified provider defaults to plain Metal and never infers speculation', () {
    expect(AppleDecode.defaultFor(available: true, recommendation: 1), AppleDecode.metal);
    expect(AppleDecode.defaultFor(available: false, recommendation: 1), AppleDecode.mlx);
    for (final value in [null, 0, 2, -1]) {
      expect(AppleDecode.defaultFor(available: true, recommendation: value), AppleDecode.mlx);
    }
  });

  test('old engines, regular MLX and multi-answer loads retain the unmodified path', () {
    for (final mode in AppleDecode.values) {
      expect(mode.path(path, supported: false, multiple: false), path);
      expect(mode.path(path, supported: true, multiple: true), path);
    }
    expect(AppleDecode.mlx.path(path, supported: true, multiple: false), path);
    expect(AppleDecode.supports(null), isFalse);
  });

  test('eligibility uses catalog fields independent of filename and release date', () {
    final entry = <String, dynamic>{
      'url': 'models/new-release.zip',
      'name': 'RWKV7',
      'platforms': ['ios', 'macos'],
      'fileSize': 2300000000,
      'backends': ['mlx'],
      'modelSize': 2.9,
      'quantization': 'INT6',
      'sha256': 'a' * 64,
    };
    expect(AppleDecode.candidate(FileInfo.fromJSON(entry)), isTrue);
    for (final change in [
      {'quantization': 'W4'},
      {'modelSize': 1.5},
      {'sha256': 'bad'},
      {
        'backends': ['coreml'],
      },
    ]) {
      expect(AppleDecode.candidate(FileInfo.fromJSON({...entry, ...change})), isFalse);
    }
  });
  test('only explicit speculative mode requests paired verification', () {
    expect(AppleDecode.metal.path(path, supported: true, multiple: false), 'rwkv-metal-v1://$path');
    expect(AppleDecode.speculative.path(path, supported: true, multiple: false), 'rwkv-metal-spec-v1://$path');
  });
}
