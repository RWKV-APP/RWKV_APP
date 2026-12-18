import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:zone/func/apple_draft.dart';
import 'package:zone/model/file_download_source.dart';

void main() {
  final url = Uri.parse('https://example.invalid/draft.zip');
  final bytes = [1, 5, 9];
  final zip = ZipEncoder().encode(
    Archive()
      ..addFile(ArchiveFile.bytes('fixture/model', bytes))
      ..addFile(ArchiveFile.bytes('fixture/extra.py', bytes))
      ..addFile(ArchiveFile.bytes('../escape', bytes)),
  );
  final package = DraftPackage(
    name: 'fixture',
    bytes: zip.length,
    sha: sha256.convert(zip).toString(),
    files: {'model': (size: bytes.length, hash: sha256.convert(bytes).toString())},
  );
  late Directory root;
  late DraftDownload job;
  late int gets;
  late int prompts;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('apple-draft-test-');
    gets = 0;
    prompts = 0;
    job = DraftDownload(
      root,
      package: package,
      client: MockClient((request) async {
        gets++;
        return http.Response.bytes(zip, 200);
      }),
    );
  });
  tearDown(() async => root.delete(recursive: true));

  Future<bool> run({bool allow = true, void Function(double)? progress}) => job.ensure(
    source: url,
    consent: () async {
      prompts++;
      return allow;
    },
    progress: progress ?? (_) {},
  );

  test('model hosts resolve the same versioned archive', () {
    expect(FileDownloadSource.huggingface.resolveUrl(g1d.raw), 'https://huggingface.co/mollysama/rwkv-mobile-models/resolve/main/mlx/${g1d.name}.zip');
    expect(FileDownloadSource.modelscope.resolveUrl(g1d.raw), 'https://modelscope.cn/models/RWKV/rwkv-mobile-models/resolve/master/mlx/${g1d.name}.zip');
  });

  test('declining is entirely offline and leaves no partial state', () async {
    expect(await run(allow: false), isFalse);
    expect(gets, 0);
    expect(root.listSync(), isEmpty);
  });

  test('verified cache works offline with no second prompt or extra archive entries', () async {
    final values = <double>[];
    expect(await run(progress: values.add), isTrue);
    expect(values.first, 0);
    expect(values.last, 1);
    expect(await run(allow: false), isTrue);
    expect(gets, 1);
    expect(prompts, 1);
    expect(root.listSync(recursive: true).whereType<File>().single.readAsBytesSync(), bytes);
  });

  test('cancelled stream never becomes a usable model', () async {
    expect(
      await run(
        progress: (v) {
          if (v > 0) job.cancel();
        },
      ),
      isFalse,
    );
    expect(await package.ready(root), isFalse);
    expect(root.listSync(), isEmpty);
  });

  test('wrong bytes of the expected size cannot activate the model', () async {
    job = DraftDownload(root, package: package, client: MockClient((_) async => http.Response.bytes(List.filled(zip.length, 0), 200)));
    await expectLater(run(), throwsFormatException);
    expect(root.listSync(), isEmpty);
  });

  test('corruption prompts before replacing, then a fresh download repairs it', () async {
    expect(await run(), isTrue);
    final file = File('${root.path}/fixture/model');
    await file.writeAsBytes([2, 2, 2]);
    expect(await run(allow: false), isFalse);
    expect(await file.readAsBytes(), [2, 2, 2]);
    job = DraftDownload(root, package: package, client: MockClient((_) async => http.Response.bytes(zip, 200)));
    expect(await run(), isTrue);
    expect(await package.ready(root), isTrue);
  });

  test('a failed request leaves nothing installed', () async {
    job = DraftDownload(root, package: package, client: MockClient((_) async => http.Response('missing', 404)));
    await expectLater(run(), throwsFormatException);
    expect(root.listSync(), isEmpty);
  });
}
