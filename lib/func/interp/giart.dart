// Dart imports:
import 'dart:convert';
import 'dart:typed_data';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';

/// File extension of glitter-interp artifacts. They are GGUF containers but
/// never models, so they are never named `.gguf`.
const String kGiartExtension = "giart";

/// The model an artifact was fit on (`gi.model.*`).
final class GiartModel {
  final String arch;
  final String weightsSha256;
  final String fileSha256;
  final String archFingerprint;
  final String tokenizerSha256;
  final String fileType;

  /// Human label only; never used for matching.
  final String label;

  const GiartModel({
    required this.arch,
    required this.weightsSha256,
    required this.fileSha256,
    required this.archFingerprint,
    required this.tokenizerSha256,
    required this.fileType,
    required this.label,
  });

  Map<String, Object?> toJson() => {
    "arch": arch,
    "weights_sha256": weightsSha256,
    "file_sha256": fileSha256,
    "arch_fingerprint": archFingerprint,
    "tokenizer_sha256": tokenizerSha256,
    "file_type": fileType,
    "label": label,
  };
}

/// Metadata of a `.giart`, read without loading its tensors.
final class GiartInfo {
  final int formatVersion;
  final String kind;
  final String method;
  final GiartModel model;

  /// Capture site, e.g. `l_out-6` (the residual after block 6).
  final String site;
  final List<int> layers;
  final String normalization;
  final String tensorLayout;
  final String captureEngine;

  /// `gi.fit.metrics` (JSON), when present.
  final Map<String, Object?> metrics;

  /// From the tensor shapes.
  final int dModel;
  final int nLatents;

  /// TopK k, from [method].
  final int k;

  const GiartInfo({
    required this.formatVersion,
    required this.kind,
    required this.method,
    required this.model,
    required this.site,
    required this.layers,
    required this.normalization,
    required this.tensorLayout,
    required this.captureEngine,
    required this.metrics,
    required this.dModel,
    required this.nLatents,
    required this.k,
  });

  /// Block index of an `l_out-N` site, or null.
  int? get siteLayer {
    final RegExpMatch? m = RegExp(r"^l_out-(\d+)$").firstMatch(site);
    return m == null ? null : int.parse(m.group(1)!);
  }

  /// Held-out FVU recorded when the artifact was fit (normalized space).
  double? get heldoutFvu {
    final Object? h = metrics["heldout"];
    if (h is Map && h["fvu_normalized_space"] is num) return (h["fvu_normalized_space"] as num).toDouble();
    return null;
  }

  Map<String, Object?> toJson() => {
    "format_version": formatVersion,
    "kind": kind,
    "method": method,
    "model": model.toJson(),
    "site": site,
    "layers": layers,
    "normalization": normalization,
    "tensor_layout": tensorLayout,
    "capture_engine": captureEngine,
    "d_model": dModel,
    "n_latents": nLatents,
    "k": k,
    "heldout_fvu": heldoutFvu,
  };
}

const List<String> _saeTensors = ["gi.enc.W", "gi.enc.b", "gi.dec.W", "gi.dec.b", "gi.norm.mean", "gi.norm.scale"];

/// Reads and checks a `.giart` header. Throws [GgufFormatException] with a
/// plain message when it is not a supported residual SAE artifact.
GiartInfo parseGiartInfo(GgufSource src) {
  final GgufHeader h = parseGgufHeader(src);
  return giartInfoFromHeader(h);
}

GiartInfo giartInfoFromHeader(GgufHeader h) {
  String need(String key) {
    final String? v = h.string(key);
    if (v == null || v.isEmpty) throw GgufFormatException("This artifact has no $key");
    return v;
  }

  if (h.string("general.architecture") != "glitter-interp") {
    throw const GgufFormatException(
      "Not a glitter-interp artifact (general.architecture is not glitter-interp). Model files can't be imported here.",
    );
  }
  final int version = h.integer("gi.format_version") ?? 0;
  if (version != 1) throw GgufFormatException("Unsupported artifact format version $version");
  final String kind = need("gi.kind");
  if (kind != "resid_sae") throw GgufFormatException("Artifact kind \"$kind\" isn't supported yet (only resid_sae)");
  final String method = need("gi.method");
  final RegExpMatch? km = RegExp(r"^topk_sae\(k=(\d+)").firstMatch(method);
  if (km == null) throw GgufFormatException("Only TopK SAEs are supported (method: $method)");
  final int k = int.parse(km.group(1)!);
  final String normalization = need("gi.normalization");
  if (!normalization.startsWith("center+scale")) {
    throw GgufFormatException("Unsupported normalization \"$normalization\"");
  }
  for (final String t in _saeTensors) {
    if (h.tensor(t) == null) throw GgufFormatException("This artifact has no $t tensor");
  }
  // gguf dims are ggml ne order: W_enc [n_latents, d] is stored as ne = [d, n_latents].
  final GgufTensorInfo enc = h.tensor("gi.enc.W")!;
  final GgufTensorInfo dec = h.tensor("gi.dec.W")!;
  if (enc.dims.length != 2 || dec.dims.length != 2) throw const GgufFormatException("SAE weights must be 2-D");
  final int d = enc.dims[0], n = enc.dims[1];
  if (dec.dims[0] != n || dec.dims[1] != d) throw const GgufFormatException("Encoder and decoder shapes disagree");
  if (h.tensor("gi.enc.b")!.elements != n || h.tensor("gi.dec.b")!.elements != d || h.tensor("gi.norm.mean")!.elements != d) {
    throw const GgufFormatException("SAE bias or normalization sizes disagree with the weights");
  }
  if (h.tensor("gi.norm.scale")!.elements != 1) throw const GgufFormatException("gi.norm.scale must be a single value");
  for (final String t in _saeTensors) {
    final int type = h.tensor(t)!.type;
    if (type != GgmlType.f32 && type != GgmlType.f16) throw GgufFormatException("$t must be F32 or F16");
  }
  if (k <= 0 || k > n) throw GgufFormatException("TopK k=$k is out of range");
  Map<String, Object?> metrics = const {};
  try {
    final Object? m = jsonDecode(h.string("gi.fit.metrics") ?? "{}");
    if (m is Map<String, Object?>) metrics = m;
  } on FormatException {
    metrics = const {};
  }
  return GiartInfo(
    formatVersion: version,
    kind: kind,
    method: method,
    model: GiartModel(
      arch: need("gi.model.arch"),
      weightsSha256: need("gi.model.weights_sha256").toLowerCase(),
      fileSha256: (h.string("gi.model.file_sha256") ?? "").toLowerCase(),
      archFingerprint: need("gi.model.arch_fingerprint").toLowerCase(),
      tokenizerSha256: need("gi.model.tokenizer_sha256").toLowerCase(),
      fileType: h.string("gi.model.file_type") ?? "",
      label: h.string("gi.model.label") ?? "",
    ),
    site: need("gi.site"),
    layers: [for (final Object v in h.kv["gi.layers"]?.asList ?? const []) (v as num).toInt()],
    normalization: normalization,
    tensorLayout: h.string("gi.tensor_layout") ?? "",
    captureEngine: h.string("gi.fit.capture_engine") ?? "",
    metrics: metrics,
    dModel: d,
    nLatents: n,
    k: k,
  );
}

/// A loaded TopK residual SAE:
///   x_n = (x - mean) / scale
///   z   = TopK_k(W_enc (x_n - b_dec) + b_enc), negative kept values set to 0
///   x_n_hat = W_dec z + b_dec
/// matching `glitter_interp/sae.py` (top-k is taken on the pre-activations,
/// then ReLU is applied to the kept values).
final class Sae {
  final GiartInfo info;

  /// [n_latents, d] row-major.
  final Float32List encW;
  final Float32List encB;

  /// [d, n_latents] row-major.
  final Float32List decW;
  final Float32List decB;
  final Float32List normMean;
  final double normScale;

  Sae({
    required this.info,
    required this.encW,
    required this.encB,
    required this.decW,
    required this.decB,
    required this.normMean,
    required this.normScale,
  });

  int get d => info.dModel;
  int get n => info.nLatents;
  int get k => info.k;

  static Sae load(Uint8List bytes) {
    final GgufBytesSource src = GgufBytesSource(bytes);
    final GgufHeader h = parseGgufHeader(src);
    final GiartInfo info = giartInfoFromHeader(h);
    Float32List t(String name) => readTensorF32(src, h, h.tensor(name)!);
    final double scale = t("gi.norm.scale")[0];
    if (!(scale > 0) || !scale.isFinite) throw const GgufFormatException("gi.norm.scale must be a positive number");
    return Sae(
      info: info,
      encW: t("gi.enc.W"),
      encB: t("gi.enc.b"),
      decW: t("gi.dec.W"),
      decB: t("gi.dec.b"),
      normMean: t("gi.norm.mean"),
      normScale: scale,
    );
  }

  /// Normalized input.
  Float64List normalize(List<double> x) {
    final Float64List xn = Float64List(d);
    for (int j = 0; j < d; j++) {
      xn[j] = (x[j] - normMean[j]) / normScale;
    }
    return xn;
  }

  /// Encodes one residual row. Returns the active latents (activation > 0),
  /// strongest first, and the reconstruction.
  SaeEncoding encode(List<double> x) {
    final Float64List xn = normalize(x);
    final Float64List centered = Float64List(d);
    for (int j = 0; j < d; j++) {
      centered[j] = xn[j] - decB[j];
    }
    final Float64List pre = Float64List(n);
    for (int i = 0; i < n; i++) {
      double s = encB[i];
      final int row = i * d;
      for (int j = 0; j < d; j++) {
        s += encW[row + j] * centered[j];
      }
      pre[i] = s;
    }
    // Top-k by pre-activation (ties: lower index first), then ReLU.
    final List<int> idx = List<int>.generate(n, (int i) => i);
    idx.sort((int a, int b) {
      final int c = pre[b].compareTo(pre[a]);
      return c != 0 ? c : a.compareTo(b);
    });
    final List<(int, double)> active = [];
    for (int r = 0; r < k; r++) {
      final double v = pre[idx[r]];
      if (v > 0) active.add((idx[r], v));
    }
    final Float64List xhat = Float64List(d);
    for (int j = 0; j < d; j++) {
      double s = decB[j];
      final int row = j * n;
      for (final (int i, double v) in active) {
        s += decW[row + i] * v;
      }
      xhat[j] = s;
    }
    double err = 0, norm = 0;
    for (int j = 0; j < d; j++) {
      final double e = xn[j] - xhat[j];
      err += e * e;
      norm += xn[j] * xn[j];
    }
    return SaeEncoding(active: active, normalized: xn, reconstruction: xhat, squaredError: err, squaredNorm: norm);
  }

  /// FVU over a set of rows, as the pipeline reports it (normalized space):
  /// sum of squared errors / sum of squared deviations from the rows' mean.
  SaeDrift drift(List<List<double>> rows) {
    if (rows.isEmpty) return const SaeDrift(rows: 0, fvu: double.nan, meanL0: double.nan, relativeError: double.nan);
    final Float64List mean = Float64List(d);
    final List<SaeEncoding> enc = [for (final List<double> r in rows) encode(r)];
    for (final SaeEncoding e in enc) {
      for (int j = 0; j < d; j++) {
        mean[j] += e.normalized[j] / rows.length;
      }
    }
    double sse = 0, sst = 0, l0 = 0, rel = 0;
    for (final SaeEncoding e in enc) {
      sse += e.squaredError;
      l0 += e.active.length;
      rel += e.relativeError.isNaN ? 0 : e.relativeError;
      for (int j = 0; j < d; j++) {
        final double c = e.normalized[j] - mean[j];
        sst += c * c;
      }
    }
    return SaeDrift(
      rows: rows.length,
      fvu: sst > 0 ? sse / sst : double.nan,
      meanL0: l0 / rows.length,
      relativeError: rel / rows.length,
    );
  }
}

final class SaeEncoding {
  /// (latent id, activation), strongest first; only activations > 0.
  final List<(int, double)> active;
  final Float64List normalized;
  final Float64List reconstruction;

  /// ||x_n - x_n_hat||^2 and ||x_n||^2 (normalized space).
  final double squaredError;
  final double squaredNorm;

  const SaeEncoding({
    required this.active,
    required this.normalized,
    required this.reconstruction,
    required this.squaredError,
    required this.squaredNorm,
  });

  /// ||x_n - x_n_hat||^2 / ||x_n||^2 for this one position.
  double get relativeError => squaredNorm > 0 ? squaredError / squaredNorm : double.nan;
}

final class SaeDrift {
  final int rows;
  final double fvu;
  final double meanL0;
  final double relativeError;

  const SaeDrift({required this.rows, required this.fvu, required this.meanL0, required this.relativeError});

  Map<String, Object?> toJson() => {
    "rows": rows,
    "fvu": _finite(fvu),
    "mean_l0": _finite(meanL0),
    "mean_relative_error": _finite(relativeError),
  };
}

double? _finite(double v) => v.isFinite ? v : null;
