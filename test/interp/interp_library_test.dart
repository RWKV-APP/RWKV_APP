// Dart imports:
import 'dart:convert';
import 'dart:io';

// Package imports:
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/interp_library.dart';

const String kDir = "test/interp/fixtures";

void main() {
  late Directory tmp;
  late InterpLibrary lib;

  setUp(() async {
    tmp = Directory.systemTemp.createTempSync("interp-lib-");
    lib = InterpLibrary(Directory("${tmp.path}/interp"));
    await lib.load();
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  String sha(String path) => sha256.convert(File(path).readAsBytesSync()).toString();

  test("imports a .giart into app storage under its SHA-256, never as .gguf, and leaves the source alone", () async {
    final String src = "$kDir/tiny_sae.giart";
    final String before = sha(src);
    final String msg = await lib.importFile(src, "tiny_sae.giart", nowMs: 1000);
    expect(msg, contains("l_out-6"));
    expect(sha(src), before);
    final List<InterpArtifact> list = await lib.list();
    expect(list, hasLength(1));
    final InterpArtifact a = list.single;
    expect(a.sha256, before);
    expect(a.path.endsWith(".giart"), isTrue);
    expect(a.fileName, "tiny_sae.giart");
    expect(a.examplesPath, isNull);
    for (final FileSystemEntity e in lib.dir.listSync()) {
      expect(e.path.toLowerCase().endsWith(".gguf"), isFalse, reason: e.path);
    }
  });

  test("pairs an examples sidecar with its artifact, in either import order", () async {
    final String exMsg = await lib.importFile("$kDir/tiny_sae.giart-examples", "tiny_sae.giart-examples", nowMs: 1);
    expect(exMsg, contains("import their .giart too"));
    await lib.importFile("$kDir/tiny_sae.giart", "picked.bin", nowMs: 2);
    final InterpArtifact a = (await lib.list()).single;
    expect(a.examplesPath, isNotNull);
    expect(a.fileName, "picked.bin.giart");
  });

  test("model files and junk are refused with a reason", () async {
    await expectLater(lib.importFile("$kDir/tiny_model.gguf", "model.gguf", nowMs: 1), throwsA(isA<FormatException>()));
    // Same bytes under another name: refused by content.
    await expectLater(
      lib.importFile("$kDir/tiny_model.gguf", "model.giart", nowMs: 1),
      throwsA(isA<FormatException>().having((FormatException e) => e.message, "message", contains("Model files can't be imported"))),
    );
    final File junk = File("${tmp.path}/junk.giart")..writeAsStringSync("hello");
    await expectLater(lib.importFile(junk.path, "junk.giart", nowMs: 1), throwsA(isA<FormatException>()));
    expect(await lib.list(), isEmpty);
  });

  test("delete removes the artifact, its examples and its opt-in", () async {
    await lib.importFile("$kDir/tiny_sae.giart", "tiny_sae.giart", nowMs: 1);
    await lib.importFile("$kDir/tiny_sae.giart-examples", "x.giart-examples", nowMs: 2);
    final InterpArtifact a = (await lib.list()).single;
    lib.index.transferredOptIn.add(a.sha256);
    await lib.delete(a.sha256);
    expect(await lib.list(), isEmpty);
    expect(lib.index.transferredOptIn, isEmpty);
    expect(File(lib.examplesPath(a.sha256)).existsSync(), isFalse);
  });

  test("capture is off by default; opt-ins and the per-file identity cache persist", () async {
    expect(lib.index.captureEnabled, isFalse);
    final GgufIdentity id = ggufIdentitySync("$kDir/tiny_model.gguf");
    lib.index
      ..captureEnabled = true
      ..transferredOptIn.add("abc")
      ..identities[identityCacheKey("/m.gguf", 10, 20)] = id;
    await lib.save();
    final InterpLibrary again = InterpLibrary(lib.dir);
    await again.load();
    expect(again.index.captureEnabled, isTrue);
    expect(again.index.transferredOptIn, {"abc"});
    expect(again.index.identities["/m.gguf|10|20"]!.toJson(), id.toJson());
    // A broken index starts empty rather than failing.
    File("${lib.dir.path}/index.json").writeAsStringSync("{nope");
    await again.load();
    expect(again.index.captureEnabled, isFalse);
    expect(jsonEncode(again.index.toJson()), contains("glitter-interp-library"));
  });
}
