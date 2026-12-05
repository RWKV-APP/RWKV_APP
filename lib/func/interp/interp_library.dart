// Dart imports:
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

// Package imports:
import 'package:crypto/crypto.dart';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/session/sae_capture.dart';

/// File extension of an artifact's example sidecar (gzip JSON, see
/// tools/interp/make_giart_examples.py).
const String kGiartExamplesExtension = "giart-examples";

/// Most residual rows the "measured FVU" of a capture uses (evenly spaced).
const int kDriftMaxRows = 512;

/// One imported `.giart`, stored in app storage as `<sha256>.giart`.
final class InterpArtifact {
  /// SHA-256 of the artifact file (its id; the examples sidecar names it).
  final String sha256;
  final String path;

  /// Name the file had when it was imported (display only).
  final String fileName;
  final int sizeBytes;
  final int importedAtMs;
  final GiartInfo info;

  /// Examples sidecar for this artifact, when one was imported.
  final String? examplesPath;

  const InterpArtifact({
    required this.sha256,
    required this.path,
    required this.fileName,
    required this.sizeBytes,
    required this.importedAtMs,
    required this.info,
    required this.examplesPath,
  });

  /// "layer 6", from the capture site `l_out-6`.
  String get layerLabel => info.siteLayer == null ? info.site : "layer ${info.siteLayer}";
}

/// Top-activating public-corpus snippets of one feature. No labels.
final class FeatureExample {
  final double activation;
  final String left;
  final String token;
  final String right;

  const FeatureExample(this.activation, this.left, this.token, this.right);
}

final class FeatureExamples {
  /// Fraction of held-out tokens where the feature fired.
  final double frequency;
  final List<FeatureExample> top;

  const FeatureExamples(this.frequency, this.top);
}

/// A parsed `.giart-examples` sidecar.
final class InterpExamples {
  final String giartSha256;
  final String weightsSha256;
  final String site;
  final int nLatents;
  final String note;
  final List<FeatureExamples> features;

  const InterpExamples({
    required this.giartSha256,
    required this.weightsSha256,
    required this.site,
    required this.nLatents,
    required this.note,
    required this.features,
  });

  FeatureExamples? of(int feature) => feature >= 0 && feature < features.length ? features[feature] : null;

  /// Reads the gzip JSON. Throws [FormatException] when it is not an examples sidecar.
  static InterpExamples parse(List<int> bytes) {
    final Object? doc;
    try {
      doc = jsonDecode(utf8.decode(gzip.decode(bytes)));
    } catch (_) {
      throw const FormatException("Not a .giart-examples file (expected gzip-compressed JSON)");
    }
    if (doc is! Map || doc["format"] != "glitter-interp-examples") {
      throw const FormatException("Not a .giart-examples file");
    }
    if (doc["format_version"] != 1) throw FormatException("Unsupported examples format version ${doc["format_version"]}");
    final Object? a = doc["artifact"];
    final Object? feats = doc["features"];
    if (a is! Map || feats is! List) throw const FormatException("Examples file has no artifact or features");
    final String sha = "${a["giart_sha256"] ?? ""}".toLowerCase();
    if (!RegExp(r"^[0-9a-f]{64}$").hasMatch(sha)) throw const FormatException("Examples file names no artifact SHA-256");
    final List<FeatureExamples> out = [];
    for (final Object? f in feats) {
      if (f is! Map) throw const FormatException("Examples file has a malformed feature");
      final List<FeatureExample> top = [];
      for (final Object? e in (f["t"] as List?) ?? const []) {
        if (e is! List || e.length != 4) throw const FormatException("Examples file has a malformed snippet");
        top.add(FeatureExample((e[0] as num).toDouble(), "${e[1]}", "${e[2]}", "${e[3]}"));
      }
      out.add(FeatureExamples(((f["f"] as num?) ?? 0).toDouble(), top));
    }
    final int n = (a["n_latents"] as num?)?.toInt() ?? out.length;
    if (n != out.length) throw FormatException("Examples file lists ${out.length} features but says $n");
    return InterpExamples(
      giartSha256: sha,
      weightsSha256: "${a["weights_sha256"] ?? ""}".toLowerCase(),
      site: "${a["site"] ?? ""}",
      nLatents: n,
      note: "${doc["note"] ?? ""}",
      features: out,
    );
  }
}

/// Key of the per-model-file identity cache: the file's path, size and mtime.
/// A changed file gets a new key, so a stale identity is never reused.
String identityCacheKey(String path, int size, int mtimeMs) => "$path|$size|$mtimeMs";

/// What the viewer may do with an artifact for one model identity.
///
/// Exact: always. Transferable (same architecture and tokenizer, other
/// weights): only after the user opted in for this artifact. Refused: never.
bool giartUsable(GiartVerdict v, {required bool optedIn}) => v.match == GiartMatch.exact || (v.match == GiartMatch.transferable && optedIn);

/// [classifyGiart] for one stored capture: the capture's own recorded model
/// identity, plus its layer and width.
GiartVerdict classifyForCapture(GiartInfo a, GgufIdentity? captureModel, ResidCapture c) {
  if (captureModel == null) {
    return const GiartVerdict(
      GiartMatch.refused,
      "The model identity of this capture is unknown (its fingerprint was still being computed). Open the reply again "
      "once the loaded model shows a fingerprint, or capture a new reply.",
    );
  }
  final GiartVerdict v = classifyGiart(a, captureModel);
  if (v.match == GiartMatch.refused) return v;
  if (a.siteLayer != c.layer) {
    return GiartVerdict(GiartMatch.refused, "This reply captured layer ${c.layer}; the artifact reads layer ${a.siteLayer}.");
  }
  if (a.dModel != c.dim) {
    return GiartVerdict(GiartMatch.refused, "The capture has ${c.dim}-wide rows; the artifact expects ${a.dModel}.");
  }
  return v;
}

/// Rows the measured FVU uses: every row but the one at absolute position 0
/// (excluded when the artifact was fit, like a BOS position), evenly
/// thinned to at most [max].
List<int> driftRows(ResidCapture c, {int max = kDriftMaxRows}) {
  final int first = c.cachedPrefixTokens == 0 ? 1 : 0;
  if (c.rows <= first) return const [];
  return [for (final int i in sampleRows(c.rows - first, max)) i + first];
}

/// FVU of [sae] on the [driftRows] of [c] (normalized space).
SaeDrift driftOnCapture(Sae sae, ResidCapture c) => sae.drift([for (final int i in driftRows(c)) c.row(i)]);

/// Evenly spaced row indices, at most [max] of them.
List<int> sampleRows(int rows, int max) {
  if (rows <= max) return [for (int i = 0; i < rows; i++) i];
  return [for (int i = 0; i < max; i++) (i * rows) ~/ max];
}

/// The model identity a capture recorded (`meta.model_identity`), or the
/// cached identity of the file it was captured on.
GgufIdentity? identityOfCaptureMeta(Map<String, Object?> meta, Map<String, GgufIdentity> cache) {
  final Object? m = meta["model_identity"];
  if (m is! Map) return null;
  final Object? id = m["identity"];
  if (id is Map) {
    try {
      return GgufIdentity.fromJson(id.cast<String, Object?>());
    } catch (_) {
      // Fall through to the cache.
    }
  }
  final Object? key = m["cache_key"];
  return key is String ? cache[key] : null;
}

/// Persistent state of the artifact library: `index.json` next to the files.
final class InterpIndex {
  /// sha256 -> {file_name, imported_at_ms}.
  final Map<String, Map<String, Object?>> artifacts;

  /// Artifacts the user allowed on transferred models.
  final Set<String> transferredOptIn;

  /// identityCacheKey -> identity.
  final Map<String, GgufIdentity> identities;

  /// SAE residual capture; off by default.
  bool captureEnabled;

  InterpIndex({required this.artifacts, required this.transferredOptIn, required this.identities, this.captureEnabled = false});

  factory InterpIndex.empty() => InterpIndex(artifacts: {}, transferredOptIn: {}, identities: {});

  Map<String, Object?> toJson() => {
    "format": "glitter-interp-library",
    "format_version": 1,
    "capture_enabled": captureEnabled,
    "artifacts": artifacts,
    "transferred_opt_in": transferredOptIn.toList()..sort(),
    "identities": {for (final MapEntry<String, GgufIdentity> e in identities.entries) e.key: e.value.toJson()},
  };

  static InterpIndex fromJson(Object? j) {
    if (j is! Map) return InterpIndex.empty();
    final Map<String, GgufIdentity> ids = {};
    final Object? rawIds = j["identities"];
    if (rawIds is Map) {
      for (final MapEntry<Object?, Object?> e in rawIds.entries) {
        try {
          ids["${e.key}"] = GgufIdentity.fromJson((e.value as Map).cast<String, Object?>());
        } catch (_) {
          continue;
        }
      }
    }
    final Object? arts = j["artifacts"];
    return InterpIndex(
      artifacts: {
        if (arts is Map)
          for (final MapEntry<Object?, Object?> e in arts.entries)
            if (e.value is Map) "${e.key}": (e.value as Map).cast<String, Object?>(),
      },
      transferredOptIn: {for (final Object? s in (j["transferred_opt_in"] as List?) ?? const []) "$s"},
      identities: ids,
      captureEnabled: j["capture_enabled"] == true,
    );
  }
}

/// Artifact files in one directory of app storage. GGUF model files are
/// never written here or anywhere else; only artifacts are copied in.
final class InterpLibrary {
  final Directory dir;
  InterpIndex index = InterpIndex.empty();

  InterpLibrary(this.dir);

  File get _indexFile => File("${dir.path}/index.json");

  String giartPath(String sha) => "${dir.path}/$sha.$kGiartExtension";
  String examplesPath(String sha) => "${dir.path}/$sha.$kGiartExamplesExtension";

  Future<void> load() async {
    await dir.create(recursive: true);
    try {
      index = InterpIndex.fromJson(jsonDecode(await _indexFile.readAsString()));
    } catch (_) {
      index = InterpIndex.empty();
    }
  }

  Future<void> save() async {
    await dir.create(recursive: true);
    final File tmp = File("${_indexFile.path}.tmp");
    await tmp.writeAsString(jsonEncode(index.toJson()), flush: true);
    await tmp.rename(_indexFile.path);
  }

  /// Every stored artifact whose header still parses, newest import first.
  Future<List<InterpArtifact>> list() async {
    final List<InterpArtifact> out = [];
    for (final MapEntry<String, Map<String, Object?>> e in index.artifacts.entries) {
      final File f = File(giartPath(e.key));
      if (!await f.exists()) continue;
      try {
        final GiartInfo info = await Isolate.run(() => _infoOf(f.path));
        final File ex = File(examplesPath(e.key));
        out.add(
          InterpArtifact(
            sha256: e.key,
            path: f.path,
            fileName: "${e.value["file_name"] ?? "${e.key.substring(0, 12)}.$kGiartExtension"}",
            sizeBytes: await f.length(),
            importedAtMs: (e.value["imported_at_ms"] as num?)?.toInt() ?? 0,
            info: info,
            examplesPath: await ex.exists() ? ex.path : null,
          ),
        );
      } on FormatException {
        continue;
      }
    }
    out.sort((InterpArtifact a, InterpArtifact b) => b.importedAtMs.compareTo(a.importedAtMs));
    return out;
  }

  /// Imports one picked file: a `.giart` or a `.giart-examples`. Returns a
  /// short sentence for the user. Throws [FormatException] with a plain
  /// reason when the file is refused. [source] is only read.
  Future<String> importFile(String source, String displayName, {required int nowMs}) async {
    final String lower = displayName.toLowerCase();
    if (lower.endsWith(".gguf")) {
      throw const FormatException("That's a model file (.gguf). Only .giart artifacts and .giart-examples can be imported here.");
    }
    final List<int> head = await File(source).openRead(0, 4).fold<List<int>>(<int>[], (List<int> a, List<int> b) => a..addAll(b));
    final bool isGguf = head.length == 4 && head[0] == 0x47 && head[1] == 0x47 && head[2] == 0x55 && head[3] == 0x46;
    final bool isGzip = head.length >= 2 && head[0] == 0x1f && head[1] == 0x8b;
    if (isGguf) {
      final ({String sha, GiartInfo info}) r = await Isolate.run(() {
        final GiartInfo info = _infoOf(source);
        return (sha: _sha256Sync(source), info: info);
      });
      await dir.create(recursive: true);
      final String target = giartPath(r.sha);
      final String name = lower.endsWith(".$kGiartExtension") ? displayName : "$displayName.$kGiartExtension";
      await File(source).copy("$target.tmp");
      await File("$target.tmp").rename(target);
      index.artifacts[r.sha] = {"file_name": name, "imported_at_ms": nowMs};
      await save();
      return "Imported ${r.info.site} SAE (${r.info.nLatents} features, k=${r.info.k})";
    }
    if (isGzip) {
      final InterpExamples ex = InterpExamples.parse(await File(source).readAsBytes());
      await dir.create(recursive: true);
      final String target = examplesPath(ex.giartSha256);
      await File(source).copy("$target.tmp");
      await File("$target.tmp").rename(target);
      final bool paired = index.artifacts.containsKey(ex.giartSha256);
      return paired
          ? "Imported example snippets for ${ex.site} (${ex.nLatents} features)"
          : "Imported example snippets; import their .giart too (they belong to artifact ${ex.giartSha256.substring(0, 12)})";
    }
    throw const FormatException("Not a .giart artifact or a .giart-examples file");
  }

  Future<void> delete(String sha) async {
    for (final String p in [giartPath(sha), examplesPath(sha)]) {
      final File f = File(p);
      if (await f.exists()) await f.delete();
    }
    index.artifacts.remove(sha);
    index.transferredOptIn.remove(sha);
    await save();
  }
}

GiartInfo _infoOf(String path) {
  final RandomAccessFile f = File(path).openSync(mode: FileMode.read);
  try {
    return parseGiartInfo(GgufFileSource(f));
  } finally {
    f.closeSync();
  }
}

String _sha256Sync(String path) {
  final RandomAccessFile f = File(path).openSync(mode: FileMode.read);
  try {
    final _Sink s = _Sink();
    final ByteConversionSink sink = sha256.startChunkedConversion(s);
    while (true) {
      final List<int> b = f.readSync(4 << 20);
      if (b.isEmpty) break;
      sink.add(b);
    }
    sink.close();
    return s.value.toString();
  } finally {
    f.closeSync();
  }
}

class _Sink implements Sink<Digest> {
  Digest? value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}
