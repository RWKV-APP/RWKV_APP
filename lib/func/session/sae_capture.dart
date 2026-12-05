// Dart imports:
import 'dart:typed_data';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';
import 'package:zone/func/session/token_probe.dart';

/// Residual capture flags (same bits as tools/logi/glitter_probe.h).
abstract final class ResidFlag {
  static const int truncated = 1;
  static const int unannounced = 2;
  static const int badTensor = 4;

  static List<String> names(int flags) => [
    if (flags & truncated != 0) "truncated",
    if (flags & unannounced != 0) "unannounced_rows",
    if (flags & badTensor != 0) "bad_tensor",
  ];
}

const int kResidMagic = 0x44535247; // "GRSD"
const int kResidFormatVersion = 1;
const int kResidHeaderBytes = 48;

/// The residual stream after one block (`l_out-<layer>`), copied by the
/// runtime for every token it evaluated during one chat() call (Phase C-lite).
///
/// Rows are in feed order: first the prefilled (uncached) input tokens, then
/// each generated token that was fed back. The last sampled token is never
/// fed back, so it has no row.
final class ResidCapture {
  final int seq;
  final int layer;
  final int dim;
  final int rows;
  final int flags;
  final int cachedPrefixTokens;
  final int inputTokens;

  /// Token announced for each row (feed order).
  final List<int> tokens;

  /// rows x dim IEEE half floats, row-major.
  final Uint16List data;

  const ResidCapture({
    required this.seq,
    required this.layer,
    required this.dim,
    required this.rows,
    required this.flags,
    required this.cachedPrefixTokens,
    required this.inputTokens,
    required this.tokens,
    required this.data,
  });

  String get site => "l_out-$layer";

  /// Rows and announced tokens line up one to one.
  bool get aligned => flags & (ResidFlag.unannounced | ResidFlag.badTensor) == 0 && rows <= tokens.length;

  int get prefillRows => inputTokens - cachedPrefixTokens;

  static ResidCapture parse(Uint8List bytes) {
    if (bytes.length < kResidHeaderBytes) throw const FormatException("Residual capture: too short");
    final ByteData d = ByteData.sublistView(bytes);
    if (d.getUint32(0, Endian.little) != kResidMagic) throw const FormatException("Residual capture: bad magic");
    final int version = d.getUint32(4, Endian.little);
    if (version != kResidFormatVersion) throw FormatException("Residual capture: unsupported version $version");
    final int seq = d.getUint64(8, Endian.little);
    final int layer = d.getInt32(16, Endian.little);
    final int dim = d.getInt32(20, Endian.little);
    final int rows = d.getInt32(24, Endian.little);
    final int nTok = d.getInt32(28, Endian.little);
    final int flags = d.getUint32(32, Endian.little);
    final int nCached = d.getInt32(36, Endian.little);
    final int nInput = d.getInt32(40, Endian.little);
    if (layer < 0 || dim < 0 || rows < 0 || nTok < 0 || nCached < 0 || nInput < 0 || (rows > 0 && dim == 0)) {
      throw const FormatException("Residual capture: bad header");
    }
    final int need = kResidHeaderBytes + 4 * nTok + 2 * rows * dim;
    if (bytes.length != need) throw FormatException("Residual capture: expected $need bytes, got ${bytes.length}");
    final List<int> tokens = [for (int i = 0; i < nTok; i++) d.getInt32(kResidHeaderBytes + 4 * i, Endian.little)];
    final int off = kResidHeaderBytes + 4 * nTok;
    final Uint16List data = Uint16List(rows * dim);
    for (int i = 0; i < data.length; i++) {
      data[i] = d.getUint16(off + 2 * i, Endian.little);
    }
    return ResidCapture(
      seq: seq,
      layer: layer,
      dim: dim,
      rows: rows,
      flags: flags,
      cachedPrefixTokens: nCached,
      inputTokens: nInput,
      tokens: tokens,
      data: data,
    );
  }

  /// Row [i] as doubles.
  List<double> row(int i) {
    final Float64List out = Float64List(dim);
    final int o = i * dim;
    for (int j = 0; j < dim; j++) {
      out[j] = halfToDouble(data[o + j]);
    }
    return out;
  }

  List<List<double>> allRows() => [for (int i = 0; i < rows; i++) row(i)];

  /// Row of decode step [stepIndex] of [capture] (the token it sampled, once
  /// fed back), or null when that token has no row (the last sampled token,
  /// a stop or discarded token, or misaligned rows).
  int? rowForStep(TokenProbeCapture capture, int stepIndex) {
    if (!aligned || stepIndex < 0 || stepIndex >= capture.steps.length) return null;
    final int r = prefillRows + stepIndex;
    if (r < 0 || r >= rows || r >= tokens.length) return null;
    return tokens[r] == capture.steps[stepIndex].token ? r : null;
  }

  Map<String, Object?> summary() => {
    "site": site,
    "layer": layer,
    "dim": dim,
    "rows": rows,
    "announced_tokens": tokens.length,
    "flags": ResidFlag.names(flags),
    "aligned": aligned,
  };
}

Uint8List _i32(List<int> v) {
  final ByteData b = ByteData(4 * v.length);
  for (int i = 0; i < v.length; i++) {
    b.setInt32(4 * i, v[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

Uint8List _u16(Uint16List v) {
  final ByteData b = ByteData(2 * v.length);
  for (int i = 0; i < v.length; i++) {
    b.setUint16(2 * i, v[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

/// Tensor sidecars for a residual capture (schema 1.2), next to the token
/// probe sidecars of the same request.
List<TensorFile> buildResidTensors(TokenProbeRecord r, ResidCapture c) {
  final String dir = "tensors/${r.requestId}";
  // Position of row 0 in the full sequence (input_ids followed by generated_ids).
  final List<int> range = [c.cachedPrefixTokens, c.cachedPrefixTokens + c.rows];
  Map<String, Object?> base(String dtype, List<int> shape) => {
    "session_id": r.sessionId,
    "segment_id": r.segmentId,
    "request_id": r.requestId,
    "probe_id": r.probeId,
    "capture_site": c.site,
    "dtype": dtype,
    "shape": shape,
    "layout": "row_major",
    "byte_order": "little",
    "token_range": range,
    "layer": c.layer,
    "resid_flags": ResidFlag.names(c.flags),
    "aligned": c.aligned,
  };
  return [
    TensorFile(
      path: "$dir/resid_${c.site}.f16.bin",
      bytes: _u16(c.data),
      entry: {
        ...base("f16", [c.rows, c.dim]),
        "producer": "llama.cpp cb_eval, read-only copy of graph node ${c.site}",
        "description":
            "residual stream after block ${c.layer} for every token the runtime evaluated in this request: the prefilled "
            "(uncached) input tokens, then each generated token fed back; the last sampled token has no row. "
            "token_range indexes input_ids followed by generated_ids.",
      },
    ),
    TensorFile(
      path: "$dir/resid_tokens.i32.bin",
      bytes: _i32(c.tokens),
      entry: {
        ...base("i32", [c.tokens.length]),
        "description": "token fed for each residual row, in order (row i belongs to entry i)",
      },
    ),
  ];
}
