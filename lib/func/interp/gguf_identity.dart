// Dart imports:
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

// Package imports:
import 'package:crypto/crypto.dart';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';

/// The identity of a GGUF model file, computed exactly as the glitter-interp
/// pipeline does (`glitter_interp/gguf_rwkv7.py: gguf_identity`), so an
/// artifact's `gi.model.*` keys can be checked against the loaded model.
final class GgufIdentity {
  final String arch;

  /// sha256 over the concatenated raw tensor bytes (each tensor's n_bytes)
  /// in GGUF tensor-info order; excludes metadata, tensor infos and padding.
  final String weightsSha256;

  /// sha256 of a JSON summary of the architecture: arch, its hyperparameters,
  /// vocabulary size, and every tensor's name, shape and type.
  final String archFingerprint;

  /// sha256 over the token list (4-byte little-endian length + bytes per token).
  final String tokenizerSha256;
  final int nVocab;
  final int? nLayer;
  final int? nEmbd;
  final String? fileType;

  const GgufIdentity({
    required this.arch,
    required this.weightsSha256,
    required this.archFingerprint,
    required this.tokenizerSha256,
    required this.nVocab,
    required this.nLayer,
    required this.nEmbd,
    required this.fileType,
  });

  Map<String, Object?> toJson() => {
    "arch": arch,
    "weights_sha256": weightsSha256,
    "arch_fingerprint": archFingerprint,
    "tokenizer_sha256": tokenizerSha256,
    "n_vocab": nVocab,
    "n_layer": nLayer,
    "n_embd": nEmbd,
    "file_type": fileType,
  };

  static GgufIdentity fromJson(Map<String, Object?> j) => GgufIdentity(
    arch: j["arch"] as String,
    weightsSha256: j["weights_sha256"] as String,
    archFingerprint: j["arch_fingerprint"] as String,
    tokenizerSha256: j["tokenizer_sha256"] as String,
    nVocab: (j["n_vocab"] as num).toInt(),
    nLayer: (j["n_layer"] as num?)?.toInt(),
    nEmbd: (j["n_embd"] as num?)?.toInt(),
    fileType: j["file_type"] as String?,
  );
}

const Map<int, String> _fileTypes = {0: "F32", 1: "F16", 7: "Q8_0", 2: "Q4_0", 3: "Q4_1", 8: "Q5_0", 9: "Q5_1"};

class _DigestSink implements Sink<Digest> {
  Digest? value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}

/// Computes the identity of the GGUF at [path] in a background isolate
/// (a 200 MB model takes about a second on a phone). Never writes to the file.
Future<GgufIdentity> ggufIdentityOfFile(String path) => Isolate.run(() => ggufIdentitySync(path));

GgufIdentity ggufIdentitySync(String path) {
  final RandomAccessFile f = File(path).openSync(mode: FileMode.read);
  try {
    final GgufFileSource src = GgufFileSource(f);
    final Map<String, List<Uint8List>> raw = {};
    final GgufHeader h = parseGgufHeader(src, rawArrays: const {"tokenizer.ggml.tokens"}, rawStringArrays: raw);

    // Weights: every tensor's bytes, in tensor-info order.
    final _DigestSink ws = _DigestSink();
    final ByteConversionSink wsIn = sha256.startChunkedConversion(ws);
    const int chunk = 4 << 20;
    for (final GgufTensorInfo t in h.tensors) {
      final int? n = t.nBytes;
      if (n == null) throw GgufFormatException("Unknown tensor type ${t.type} for ${t.name}");
      int done = 0;
      f.setPositionSync(h.dataOffset + t.offset);
      while (done < n) {
        final int want = n - done < chunk ? n - done : chunk;
        final Uint8List b = f.readSync(want);
        if (b.length != want) throw const GgufFormatException("GGUF: short read while hashing");
        wsIn.add(b);
        done += want;
      }
    }
    wsIn.close();

    final List<Uint8List> tokens = raw["tokenizer.ggml.tokens"] ?? const [];
    return identityFromHeader(h, tokens, ws.value.toString());
  } finally {
    f.closeSync();
  }
}

/// Everything but the weights hash, from a parsed header and its raw token list.
GgufIdentity identityFromHeader(GgufHeader h, List<Uint8List> tokens, String weightsSha256) {
  final String arch = h.string("general.architecture") ?? "None";
  final _DigestSink ts = _DigestSink();
  final ByteConversionSink tsIn = sha256.startChunkedConversion(ts);
  final ByteData len = ByteData(4);
  for (final Uint8List t in tokens) {
    len.setUint32(0, t.length, Endian.little);
    tsIn.add(len.buffer.asUint8List());
    tsIn.add(t);
  }
  tsIn.close();

  final Map<String, Object?> hp = {};
  for (final MapEntry<String, GgufValue> e in h.kv.entries) {
    if (e.key.startsWith("$arch.")) hp[e.key.substring(arch.length + 1)] = e.value.value;
  }
  final Map<String, Object?> fp = {
    "arch": arch,
    "hparams": hp,
    "n_vocab": tokens.length,
    "tensors": [
      for (final GgufTensorInfo t in h.tensors) [t.name, t.dims, GgmlType.name(t.type)],
    ],
  };
  final String afp = sha256.convert(utf8.encode(pythonJsonDumps(fp))).toString();
  final int? ft = h.integer("general.file_type");
  return GgufIdentity(
    arch: arch,
    weightsSha256: weightsSha256,
    archFingerprint: afp,
    tokenizerSha256: ts.value.toString(),
    nVocab: tokens.length,
    nLayer: h.integer("$arch.block_count"),
    nEmbd: h.integer("$arch.embedding_length"),
    fileType: ft == null ? null : (_fileTypes[ft] ?? "$ft"),
  );
}

/// `json.dumps(v, sort_keys=True)` as CPython writes it: ", " and ": "
/// separators, ASCII-only escapes and `repr` floats.
String pythonJsonDumps(Object? v) {
  final StringBuffer sb = StringBuffer();
  void w(Object? x) {
    if (x == null) {
      sb.write("null");
    } else if (x is bool) {
      sb.write(x ? "true" : "false");
    } else if (x is int) {
      sb.write(x);
    } else if (x is double) {
      sb.write(pythonFloatRepr(x));
    } else if (x is String) {
      sb.write(_pyString(x));
    } else if (x is List) {
      sb.write("[");
      for (int i = 0; i < x.length; i++) {
        if (i > 0) sb.write(", ");
        w(x[i]);
      }
      sb.write("]");
    } else if (x is Map) {
      final List<String> keys = [for (final Object? k in x.keys) k.toString()]..sort();
      sb.write("{");
      for (int i = 0; i < keys.length; i++) {
        if (i > 0) sb.write(", ");
        sb.write(_pyString(keys[i]));
        sb.write(": ");
        w(x[keys[i]]);
      }
      sb.write("}");
    } else {
      sb.write(_pyString(x.toString()));
    }
  }

  w(v);
  return sb.toString();
}

String _pyString(String s) {
  final StringBuffer sb = StringBuffer('"');
  for (final int u in s.codeUnits) {
    switch (u) {
      case 0x22:
        sb.write(r'\"');
      case 0x5c:
        sb.write(r'\\');
      case 0x0a:
        sb.write(r'\n');
      case 0x0d:
        sb.write(r'\r');
      case 0x09:
        sb.write(r'\t');
      case 0x08:
        sb.write(r'\b');
      case 0x0c:
        sb.write(r'\f');
      default:
        if (u < 0x20 || u > 0x7e) {
          sb.write(r'\u');
          sb.write(u.toRadixString(16).padLeft(4, "0"));
        } else {
          sb.writeCharCode(u);
        }
    }
  }
  sb.write('"');
  return sb.toString();
}

/// CPython's `repr(float)`: the shortest round-trip digits, positional when
/// the decimal exponent is in [-4, 16), otherwise `d.ddde±XX`.
String pythonFloatRepr(double x) {
  if (x.isNaN) return "NaN";
  if (x.isInfinite) return x > 0 ? "Infinity" : "-Infinity";
  if (x == 0) return (1 / x).isNegative ? "-0.0" : "0.0";
  final String e = x.abs().toStringAsExponential(); // shortest digits, e.g. "9.999999747378752e-6"
  final int ei = e.indexOf("e");
  final String mant = e.substring(0, ei);
  final int exp = int.parse(e.substring(ei + 1));
  final String digits = mant.replaceAll(".", "");
  final String sign = x < 0 ? "-" : "";
  if (exp >= -4 && exp < 16) {
    String s;
    if (exp >= 0) {
      if (digits.length <= exp + 1) {
        s = "${digits.padRight(exp + 1, "0")}.0";
      } else {
        s = "${digits.substring(0, exp + 1)}.${digits.substring(exp + 1)}";
      }
    } else {
      s = "0.${"0" * (-exp - 1)}$digits";
    }
    return "$sign$s";
  }
  final String m = digits.length == 1 ? digits : "${digits[0]}.${digits.substring(1)}";
  final String es = exp < 0 ? "-" : "+";
  return "$sign${m}e$es${exp.abs().toString().padLeft(2, "0")}";
}
