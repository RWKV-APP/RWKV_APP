// Dart imports:
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

// Project imports:
import 'package:zone/func/session/rwkv_vocab.dart';

/// Token probability inspector (Phase A): records written by the native
/// runtime (`tools/logi/glitter_probe.h`), stored per request in
/// `glitter_sessions.sqlite` and exported as binary sidecars.
///
/// Two distributions are kept apart everywhere:
/// - **raw**: softmax of the model's logits, copied before penalties, masks
///   and sampling ("pre_sampler_logits_topk");
/// - **sampled**: the distribution the sampler actually drew from (after
///   penalties, masks, temperature, top-k and top-p, renormalised over the
///   kept tokens) ("post_sampler_topk").
///
/// Pure Dart (no Flutter) so it is unit-tested directly.

const int kProbeMagic = 0x42525047; // "GPRB"
const int kProbeFormatVersion = 1;
const int kProbeHeaderBytes = 88;
const int kProbeDefaultTopK = 20;
const int kProbeMaxTopK = 64;

int probeStepBytes(int k) => 44 + 16 * k;

/// Per-step flags (same bits as glitter_probe.h).
abstract final class ProbeStepFlag {
  static const int emitted = 1;
  static const int stopToken = 2;
  static const int endToken = 4;
  static const int greedy = 8;
  static const int devicePath = 16;
  static const int masked = 32;
  static const int notInNucleus = 64;
  static const int stopSignal = 128;

  static List<String> names(int flags) => [
    if (flags & emitted != 0) "emitted",
    if (flags & stopToken != 0) "stop_token",
    if (flags & endToken != 0) "end_token",
    if (flags & greedy != 0) "greedy",
    if (flags & devicePath != 0) "device_path",
    if (flags & masked != 0) "masked",
    if (flags & notInNucleus != 0) "not_in_nucleus",
    if (flags & stopSignal != 0) "stop_signal",
  ];
}

/// Capture flags.
abstract final class ProbeCaptureFlag {
  static const int penaltiesActive = 1;
  static const int truncated = 2;
}

enum ProbeStatus {
  inProgress("in_progress"),
  completed("completed"),
  stopped("stopped"),
  aborted("aborted");

  final String wire;
  const ProbeStatus(this.wire);

  static ProbeStatus fromCode(int c) => c >= 0 && c < values.length ? values[c] : aborted;
}

final class TokenProbeStep {
  final int token;
  final int flags;

  /// 1-based rank among the raw logits (1 + number strictly greater).
  final int rawRank;

  /// 1-based rank inside the sampling distribution; -1 when outside it.
  final int postRank;
  final int nucleusSize;
  final double rawLogit;
  final double postLogit;
  final double rawProb;
  final double sampledProb;

  /// Nats.
  final double rawEntropy;
  final double postEntropy;

  /// Length K, padded with -1 / 0.
  final List<int> rawIds;
  final List<double> rawProbs;
  final List<int> postIds;
  final List<double> postProbs;

  const TokenProbeStep({
    required this.token,
    required this.flags,
    required this.rawRank,
    required this.postRank,
    required this.nucleusSize,
    required this.rawLogit,
    required this.postLogit,
    required this.rawProb,
    required this.sampledProb,
    required this.rawEntropy,
    required this.postEntropy,
    required this.rawIds,
    required this.rawProbs,
    required this.postIds,
    required this.postProbs,
  });

  bool get emitted => flags & ProbeStepFlag.emitted != 0;
  bool get observed => flags & ProbeStepFlag.devicePath == 0;
}

final class TokenProbeCapture {
  final int seq;
  final ProbeStatus status;
  final int topK;
  final int startedMs;
  final int finishedMs;
  final int vocab;
  final int cachedPrefixTokens;
  final int flags;
  final double temperature;
  final int samplerTopK;
  final double topP;
  final double presencePenalty;
  final double frequencyPenalty;
  final double penaltyDecay;

  /// The full tokenized input; the first [cachedPrefixTokens] came from the state cache.
  final List<int> inputIds;

  /// The runtime's generated IDs (`response_ids_raw`).
  final List<int> generatedIds;
  final List<TokenProbeStep> steps;

  const TokenProbeCapture({
    required this.seq,
    required this.status,
    required this.topK,
    required this.startedMs,
    required this.finishedMs,
    required this.vocab,
    required this.cachedPrefixTokens,
    required this.flags,
    required this.temperature,
    required this.samplerTopK,
    required this.topP,
    required this.presencePenalty,
    required this.frequencyPenalty,
    required this.penaltyDecay,
    required this.inputIds,
    required this.generatedIds,
    required this.steps,
  });

  bool get penaltiesActive => flags & ProbeCaptureFlag.penaltiesActive != 0;
  bool get truncated => flags & ProbeCaptureFlag.truncated != 0;

  /// IDs evaluated by prefill for this request (after the cached prefix).
  List<int> get prefilledIds => inputIds.sublist(math.min(cachedPrefixTokens, inputIds.length));

  /// Steps whose token became part of the reply.
  List<TokenProbeStep> get emittedSteps => [
    for (final s in steps)
      if (s.emitted) s,
  ];

  Map<String, Object?> settingsJson() => {
    "temperature": temperature,
    "temperature_used": temperature.clamp(0.1, 5.0),
    "top_k": samplerTopK,
    "top_p": topP,
    "presence_penalty": presencePenalty,
    "frequency_penalty": frequencyPenalty,
    "penalty_decay": penaltyDecay,
    "penalties_active": penaltiesActive,
  };

  /// Parses a blob written by `glitter::probe::serialize`. Throws
  /// [FormatException] on anything malformed.
  static TokenProbeCapture parse(Uint8List bytes) {
    if (bytes.length < kProbeHeaderBytes) throw const FormatException("token probe: short header");
    final ByteData b = ByteData.sublistView(bytes);
    int i32(int o) => b.getInt32(o, Endian.little);
    double f32(int o) => b.getFloat32(o, Endian.little);
    if (b.getUint32(0, Endian.little) != kProbeMagic) throw const FormatException("token probe: bad magic");
    final int version = b.getUint32(4, Endian.little);
    if (version != kProbeFormatVersion) throw FormatException("token probe: unsupported version $version");
    final int k = i32(20);
    final int nInput = i32(44), nGen = i32(52), nSteps = i32(56);
    if (k < 1 || k > kProbeMaxTopK || nInput < 0 || nGen < 0 || nSteps < 0) {
      throw const FormatException("token probe: bad counts");
    }
    final int expected = kProbeHeaderBytes + 4 * (nInput + nGen) + nSteps * probeStepBytes(k);
    if (bytes.length != expected) throw FormatException("token probe: ${bytes.length} bytes, expected $expected");
    int o = kProbeHeaderBytes;
    List<int> ints(int n) {
      final List<int> out = List<int>.generate(n, (int j) => i32(o + 4 * j), growable: false);
      o += 4 * n;
      return out;
    }

    List<double> floats(int n) {
      final List<double> out = List<double>.generate(n, (int j) => f32(o + 4 * j), growable: false);
      o += 4 * n;
      return out;
    }

    final List<int> input = ints(nInput);
    final List<int> generated = ints(nGen);
    final List<TokenProbeStep> steps = [];
    for (int s = 0; s < nSteps; s++) {
      final List<int> head = ints(5);
      final List<double> stats = floats(6);
      steps.add(
        TokenProbeStep(
          token: head[0],
          flags: head[1],
          rawRank: head[2],
          postRank: head[3],
          nucleusSize: head[4],
          rawLogit: stats[0],
          postLogit: stats[1],
          rawProb: stats[2],
          sampledProb: stats[3],
          rawEntropy: stats[4],
          postEntropy: stats[5],
          rawIds: ints(k),
          rawProbs: floats(k),
          postIds: ints(k),
          postProbs: floats(k),
        ),
      );
    }
    return TokenProbeCapture(
      seq: b.getUint64(8, Endian.little),
      status: ProbeStatus.fromCode(i32(16)),
      topK: k,
      startedMs: b.getInt64(24, Endian.little),
      finishedMs: b.getInt64(32, Endian.little),
      vocab: i32(40),
      cachedPrefixTokens: i32(48),
      flags: b.getUint32(60, Endian.little),
      temperature: f32(64),
      samplerTopK: i32(68),
      topP: f32(72),
      presencePenalty: f32(76),
      frequencyPenalty: f32(80),
      penaltyDecay: f32(84),
      inputIds: input,
      generatedIds: generated,
      steps: steps,
    );
  }

  /// Writes the same format back (used by tests and fixtures).
  Uint8List encode() {
    final int k = topK;
    final ByteData b = ByteData(kProbeHeaderBytes + 4 * (inputIds.length + generatedIds.length) + steps.length * probeStepBytes(k));
    b.setUint32(0, kProbeMagic, Endian.little);
    b.setUint32(4, kProbeFormatVersion, Endian.little);
    b.setUint64(8, seq, Endian.little);
    b.setInt32(16, status.index, Endian.little);
    b.setInt32(20, k, Endian.little);
    b.setInt64(24, startedMs, Endian.little);
    b.setInt64(32, finishedMs, Endian.little);
    b.setInt32(40, vocab, Endian.little);
    b.setInt32(44, inputIds.length, Endian.little);
    b.setInt32(48, cachedPrefixTokens, Endian.little);
    b.setInt32(52, generatedIds.length, Endian.little);
    b.setInt32(56, steps.length, Endian.little);
    b.setUint32(60, flags, Endian.little);
    b.setFloat32(64, temperature, Endian.little);
    b.setInt32(68, samplerTopK, Endian.little);
    b.setFloat32(72, topP, Endian.little);
    b.setFloat32(76, presencePenalty, Endian.little);
    b.setFloat32(80, frequencyPenalty, Endian.little);
    b.setFloat32(84, penaltyDecay, Endian.little);
    int o = kProbeHeaderBytes;
    void i32(int v) {
      b.setInt32(o, v, Endian.little);
      o += 4;
    }

    void f32(double v) {
      b.setFloat32(o, v, Endian.little);
      o += 4;
    }

    inputIds.forEach(i32);
    generatedIds.forEach(i32);
    for (final TokenProbeStep s in steps) {
      for (final int v in [s.token, s.flags, s.rawRank, s.postRank, s.nucleusSize]) {
        i32(v);
      }
      for (final double v in [s.rawLogit, s.postLogit, s.rawProb, s.sampledProb, s.rawEntropy, s.postEntropy]) {
        f32(v);
      }
      for (int j = 0; j < k; j++) {
        i32(j < s.rawIds.length ? s.rawIds[j] : -1);
      }
      for (int j = 0; j < k; j++) {
        f32(j < s.rawProbs.length ? s.rawProbs[j] : 0);
      }
      for (int j = 0; j < k; j++) {
        i32(j < s.postIds.length ? s.postIds[j] : -1);
      }
      for (int j = 0; j < k; j++) {
        f32(j < s.postProbs.length ? s.postProbs[j] : 0);
      }
    }
    return b.buffer.asUint8List();
  }
}

// ---------------------------------------------------------------------------
// Reference math (mirrors glitter_probe.h; used by tests and checks)
// ---------------------------------------------------------------------------

/// logsumexp and entropy (nats) of softmax([logits]). Non-finite logits carry no mass.
({double logZ, double entropy}) probeRawStats(List<double> logits) {
  double m = double.negativeInfinity;
  for (final double v in logits) {
    if (v.isFinite && v > m) m = v;
  }
  if (!m.isFinite) return (logZ: double.nan, entropy: double.nan);
  double z = 0, ez = 0;
  for (final double v in logits) {
    if (!v.isFinite) continue;
    final double d = v - m;
    final double e = math.exp(d);
    z += e;
    ez += e * d;
  }
  return (logZ: m + math.log(z), entropy: math.log(z) - ez / z);
}

/// 1-based rank: 1 + number of entries strictly greater; -1 when out of range.
int probeRank(List<double> logits, int token) {
  if (token < 0 || token >= logits.length) return -1;
  final double v = logits[token];
  int greater = 0;
  for (final double x in logits) {
    if (x > v) greater++;
  }
  return greater + 1;
}

/// Indices of the [k] largest values, by value desc then index asc.
List<int> probeTopIndices(List<double> logits, int k) {
  final List<int> idx = List<int>.generate(logits.length, (int i) => i);
  idx.sort((int a, int b) {
    final int c = logits[b].compareTo(logits[a]);
    return c != 0 ? c : a.compareTo(b);
  });
  return idx.sublist(0, math.min(k, idx.length));
}

/// Entropy (nats) of a probability vector.
double probeEntropy(Iterable<double> probs) {
  double h = 0;
  for (final double p in probs) {
    if (p > 0) h -= p * math.log(p);
  }
  return h;
}

/// The sampling distribution NucleusSampler builds (see glitter_probe.h).
/// Computed in double here, so a token exactly on the top-p boundary may
/// differ from the native float computation.
({List<int> ids, List<double> probs, bool greedy}) probeSamplingDistribution(
  List<double> logits, {
  required double temperature,
  required int topK,
  required double topP,
}) {
  final int n = logits.length;
  final double t = temperature.clamp(0.1, 5.0);
  int k = topK <= 0 || topK > n ? n : topK;
  if (k == 1 || topP.abs() < 1e-4) {
    int best = 0;
    for (int i = 1; i < n; i++) {
      if (logits[i] > logits[best]) best = i;
    }
    return (ids: [best], probs: [1.0], greedy: true);
  }
  final List<int> idx = probeTopIndices(logits, k);
  final double max = logits[idx.first];
  final List<double> p = [for (final int i in idx) math.exp((logits[i] - max) / t)];
  final double sum = p.fold(0.0, (double a, double b) => a + b);
  double cumsum = 0;
  int len = idx.length;
  for (int j = 0; j < idx.length; j++) {
    p[j] /= sum;
    cumsum += p[j];
    if (cumsum >= topP) {
      len = j + 1;
      break;
    }
  }
  final double kept = p.take(len).fold(0.0, (double a, double b) => a + b);
  return (ids: idx.sublist(0, len), probs: [for (int j = 0; j < len; j++) p[j] / kept], greedy: false);
}

// ---------------------------------------------------------------------------
// float16
// ---------------------------------------------------------------------------

/// IEEE 754 half precision bits of [value] (round to nearest even).
int float16Bits(double value) {
  final ByteData f = ByteData(4)..setFloat32(0, value);
  final int x = f.getUint32(0);
  final int sign = (x >> 16) & 0x8000;
  final int exp = (x >> 23) & 0xff;
  int mant = x & 0x7fffff;
  if (exp == 0xff) return sign | 0x7c00 | (mant != 0 ? 0x200 : 0); // inf / NaN
  int e = exp - 127 + 15;
  if (e >= 0x1f) return sign | 0x7c00; // overflow
  if (e <= 0) {
    if (e < -10) return sign; // underflow to zero
    mant |= 0x800000;
    final int shift = 14 - e;
    int half = mant >> shift;
    final int rem = mant & ((1 << shift) - 1);
    final int mid = 1 << (shift - 1);
    if (rem > mid || (rem == mid && (half & 1) == 1)) half++;
    return sign | half;
  }
  int half = (e << 10) | (mant >> 13);
  final int rem = mant & 0x1fff;
  if (rem > 0x1000 || (rem == 0x1000 && (half & 1) == 1)) half++; // may carry into the exponent (correct)
  return sign | half;
}

double float16Value(int bits) {
  final int sign = bits & 0x8000 != 0 ? -1 : 1;
  final int exp = (bits >> 10) & 0x1f;
  final int mant = bits & 0x3ff;
  if (exp == 0) return sign * mant * math.pow(2, -24).toDouble();
  if (exp == 0x1f) return mant == 0 ? sign * double.infinity : double.nan;
  return sign * (1 + mant / 1024) * math.pow(2, exp - 15).toDouble();
}

// ---------------------------------------------------------------------------
// Stored record and export sidecars
// ---------------------------------------------------------------------------

/// One stored capture, attached to a request of one session and segment.
final class TokenProbeRecord {
  final String probeId;
  final String requestId;
  final String sessionId;
  final String segmentId;
  final int? responseMessageId;
  final int capturedAtMs;

  /// App-side facts: native sequence number, response-text match, etc.
  final Map<String, Object?> meta;
  final Uint8List blob;

  /// Residual capture ("GRSD" blob, schema 1.2) of the same request, when
  /// SAE capture was on. See `sae_capture.dart`.
  final Uint8List? resid;

  const TokenProbeRecord({
    required this.probeId,
    required this.requestId,
    required this.sessionId,
    required this.segmentId,
    required this.responseMessageId,
    required this.capturedAtMs,
    required this.meta,
    required this.blob,
    this.resid,
  });

  TokenProbeCapture get capture => TokenProbeCapture.parse(blob);
}

/// One binary tensor file of a bundle.
final class TensorFile {
  /// Path inside the session's directory (`tensors/<request_id>/<name>.bin`).
  final String path;
  final Uint8List bytes;

  /// Manifest entry without `path`, `bytes` and `sha256` (the bundle adds those).
  final Map<String, Object?> entry;

  const TensorFile({required this.path, required this.bytes, required this.entry});
}

Uint8List _i32Bytes(List<int> v) {
  final ByteData b = ByteData(4 * v.length);
  for (int i = 0; i < v.length; i++) {
    b.setInt32(4 * i, v[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

Uint8List _f32Bytes(List<double> v) {
  final ByteData b = ByteData(4 * v.length);
  for (int i = 0; i < v.length; i++) {
    b.setFloat32(4 * i, v[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

Uint8List _f16Bytes(List<double> v) {
  final ByteData b = ByteData(2 * v.length);
  for (int i = 0; i < v.length; i++) {
    b.setUint16(2 * i, float16Bits(v[i]), Endian.little);
  }
  return b.buffer.asUint8List();
}

const List<String> kProbeStatColumns = [
  "raw_prob",
  "sampled_prob",
  "raw_entropy_nats",
  "post_entropy_nats",
  "raw_logit",
  "post_logit",
];

const List<String> kProbeIntColumns = ["token_id", "flags", "raw_rank", "post_rank", "nucleus_size"];

/// Binary sidecars for one capture. Every entry names its session, segment
/// and request; nothing is merged across requests.
List<TensorFile> buildTokenProbeTensors(TokenProbeRecord r) {
  final TokenProbeCapture c = r.capture;
  final int n = c.steps.length, k = c.topK;
  final String dir = "tensors/${r.requestId}";
  Map<String, Object?> base(String captureSite, String dtype, List<int> shape, {String layout = "row_major"}) => {
    "session_id": r.sessionId,
    "segment_id": r.segmentId,
    "request_id": r.requestId,
    "probe_id": r.probeId,
    "capture_site": captureSite,
    "dtype": dtype,
    "shape": shape,
    "layout": layout,
    "byte_order": "little",
  };
  final List<int> topRaw = [for (final s in c.steps) ...s.rawIds];
  final List<double> topRawP = [for (final s in c.steps) ...s.rawProbs];
  final List<int> topPost = [for (final s in c.steps) ...s.postIds];
  final List<double> topPostP = [for (final s in c.steps) ...s.postProbs];
  final List<double> stats = [
    for (final s in c.steps) ...[s.rawProb, s.sampledProb, s.rawEntropy, s.postEntropy, s.rawLogit, s.postLogit],
  ];
  final List<int> ints = [
    for (final s in c.steps) ...[s.token, s.flags, s.rawRank, s.postRank, s.nucleusSize],
  ];
  final List<int> stepRange = [0, n];
  return [
    TensorFile(
      path: "$dir/input_ids.i32.bin",
      bytes: _i32Bytes(c.inputIds),
      entry: {
        ...base("evaluated_input_ids", "i32", [c.inputIds.length]),
        "token_range": [0, c.inputIds.length],
        "cached_prefix_tokens": c.cachedPrefixTokens,
        "description": "full tokenized input; the first cached_prefix_tokens came from the state cache, the rest were prefilled",
      },
    ),
    TensorFile(
      path: "$dir/generated_ids.i32.bin",
      bytes: _i32Bytes(c.generatedIds),
      entry: {
        ...base("generated_ids", "i32", [c.generatedIds.length]),
        "token_range": [0, c.generatedIds.length],
        "description":
            "the runtime's generated IDs (response_ids_raw); a sampled end token 0 is stored as the EOS token the runtime evaluated",
      },
    ),
    TensorFile(
      path: "$dir/step_ints.i32.bin",
      bytes: _i32Bytes(ints),
      entry: {
        ...base("sampled_token_stats", "i32", [n, kProbeIntColumns.length]),
        "token_range": stepRange,
        "columns": kProbeIntColumns,
        "flag_bits": {
          for (final (int bit, String name) in [
            (ProbeStepFlag.emitted, "emitted"),
            (ProbeStepFlag.stopToken, "stop_token"),
            (ProbeStepFlag.endToken, "end_token"),
            (ProbeStepFlag.greedy, "greedy"),
            (ProbeStepFlag.devicePath, "device_path"),
            (ProbeStepFlag.masked, "masked"),
            (ProbeStepFlag.notInNucleus, "not_in_nucleus"),
            (ProbeStepFlag.stopSignal, "stop_signal"),
          ])
            name: bit,
        },
        "description":
            "one row per decode step; ranks are 1-based (1 + count strictly greater); post_rank -1 = outside the sampling distribution",
      },
    ),
    TensorFile(
      path: "$dir/step_stats.f32.bin",
      bytes: _f32Bytes(stats),
      entry: {
        ...base("sampled_token_stats", "f32", [n, kProbeStatColumns.length]),
        "token_range": stepRange,
        "columns": kProbeStatColumns,
        "description":
            "raw_* = softmax of the model logits before penalties and sampling; sampled/post_* = the distribution the sampler drew from; entropies in nats; NaN = not observed (device path)",
      },
    ),
    TensorFile(
      path: "$dir/pre_sampler_topk_ids.i32.bin",
      bytes: _i32Bytes(topRaw),
      entry: {
        ...base("pre_sampler_logits_topk", "i32", [n, k]),
        "token_range": stepRange,
        "description":
            "top-K token IDs of the raw model logits (before penalties, masks, temperature, top-k, top-p), by probability desc; -1 = padding",
      },
    ),
    TensorFile(
      path: "$dir/pre_sampler_topk_probs.f16.bin",
      bytes: _f16Bytes(topRawP),
      entry: {
        ...base("pre_sampler_logits_topk", "f16", [n, k]),
        "token_range": stepRange,
        "description": "softmax over the full vocabulary of the raw model logits, at the IDs of pre_sampler_topk_ids",
      },
    ),
    TensorFile(
      path: "$dir/post_sampler_topk_ids.i32.bin",
      bytes: _i32Bytes(topPost),
      entry: {
        ...base("post_sampler_topk", "i32", [n, k]),
        "token_range": stepRange,
        "description":
            "top-K token IDs of the sampling distribution (penalties, masks, temperature, top-k, top-p, renormalised); -1 = padding",
      },
    ),
    TensorFile(
      path: "$dir/post_sampler_topk_probs.f16.bin",
      bytes: _f16Bytes(topPostP),
      entry: {
        ...base("post_sampler_topk", "f16", [n, k]),
        "token_range": stepRange,
        "description": "probabilities of the sampling distribution at the IDs of post_sampler_topk_ids",
      },
    ),
  ];
}

/// Short JSON summary of a capture for debug_trace.json.
Map<String, Object?> tokenProbeSummary(TokenProbeRecord r, {String directory = ""}) {
  final TokenProbeCapture c = r.capture;
  final String prefix = directory.isEmpty ? "" : "$directory/";
  return {
    "probe_id": r.probeId,
    "request_id": r.requestId,
    "session_id": r.sessionId,
    "segment_id": r.segmentId,
    "captured_at_ms": r.capturedAtMs,
    "status": c.status.wire,
    "top_k": c.topK,
    "steps": c.steps.length,
    "emitted_tokens": c.emittedSteps.length,
    "input_tokens": c.inputIds.length,
    "cached_prefix_tokens": c.cachedPrefixTokens,
    "truncated": c.truncated,
    "sampler": c.settingsJson(),
    "meta": r.meta,
    "tensor_paths": [for (final TensorFile t in buildTokenProbeTensors(r)) "$prefix${t.path}"],
  };
}

// ---------------------------------------------------------------------------
// Display helpers
// ---------------------------------------------------------------------------

/// "42.0%", "1.23%", "3.1e-5"; "—" when not measured.
String formatProbability(double p) {
  if (p.isNaN) return "—";
  if (p == 0) return "0";
  if (p >= 0.001) return "${(p * 100).toStringAsFixed(p >= 0.1 ? 1 : 2)}%";
  return p.toStringAsExponential(1);
}

/// Visible label of one token: whitespace shown, partial UTF-8 as hex.
String probeTokenLabel(RwkvVocab? vocab, int id) {
  if (id < 0) return "";
  if (id == 0) return "⟨end⟩";
  final Uint8List? bytes = vocab?.bytesOf(id);
  if (bytes == null) return "#$id";
  String text;
  try {
    text = const Utf8Decoder().convert(bytes);
  } on FormatException {
    return "⟨${[for (final int b in bytes) b.toRadixString(16).padLeft(2, "0").toUpperCase()].join(" ")}⟩";
  }
  final StringBuffer out = StringBuffer();
  for (final int r in text.runes) {
    if (r == 0x20) {
      out.write("·");
    } else if (r == 0x0a) {
      out.write("↵");
    } else if (r == 0x09) {
      out.write("⇥");
    } else if (r < 0x20 || r == 0x7f) {
      out.write("⟨0x${r.toRadixString(16).padLeft(2, "0")}⟩");
    } else {
      out.writeCharCode(r);
    }
  }
  return out.toString();
}

/// Checks that the capture's emitted tokens decode to the stored reply.
/// Null when no vocabulary is available.
bool? probeMatchesResponse(TokenProbeCapture c, RwkvVocab? vocab, String responseText) {
  if (vocab == null) return null;
  String norm(String s) => s.replaceAll("\u0017", "").trim();
  final String decoded = vocab.decode([for (final s in c.emittedSteps) s.token]).text;
  return norm(decoded) == norm(responseText);
}
