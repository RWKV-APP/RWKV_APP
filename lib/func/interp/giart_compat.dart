// Project imports:
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/gguf_identity.dart';

/// How an artifact relates to the loaded model.
enum GiartMatch {
  /// Same tensor data: the artifact was fit on exactly this model.
  exact,

  /// Same architecture and tokenizer, different weights (a fine-tune or
  /// another quantization). Refused by default; may be tried as "transferred".
  transferable,

  /// Different architecture, tokenizer, size or site: always refused.
  refused,
}

final class GiartVerdict {
  final GiartMatch match;

  /// Plain sentence for the user.
  final String message;

  const GiartVerdict(this.match, this.message);

  bool get usableByDefault => match == GiartMatch.exact;
}

/// Compares an artifact with the loaded model's identity.
///
/// Exact only when the tensor-data SHA-256 the artifact records equals the
/// loaded model's. Anything else is refused unless architecture and
/// tokenizer fingerprints both match, in which case the user may opt in to a
/// "transferred" view. A missing model is refused.
GiartVerdict classifyGiart(GiartInfo a, GgufIdentity? model) {
  if (model == null) {
    return const GiartVerdict(GiartMatch.refused, "Load a local GGUF model first: the artifact is checked against the model's weights.");
  }
  if (a.model.arch != model.arch) {
    return GiartVerdict(GiartMatch.refused, "Fit on a ${a.model.arch} model; the loaded model is ${model.arch}.");
  }
  if (a.model.tokenizerSha256 != model.tokenizerSha256) {
    return const GiartVerdict(GiartMatch.refused, "The loaded model uses a different tokenizer than the one this artifact was fit with.");
  }
  // The full fingerprint also covers per-tensor quantization types and every
  // header hyperparameter, so the same checkpoint converted by another tool
  // (or quantized differently) differs here. When the width and layer count
  // can still be checked, treat that as other weights (transferable, opt-in,
  // with the reconstruction drift shown) rather than refusing outright.
  final bool sameLayout = a.model.archFingerprint == model.archFingerprint;
  if (!sameLayout && (model.nEmbd == null || model.nLayer == null)) {
    return const GiartVerdict(
      GiartMatch.refused,
      "The loaded model's architecture (layers, sizes or tensor layout) differs from the one this artifact was fit on.",
    );
  }
  final int? layer = a.siteLayer;
  if (layer == null) return GiartVerdict(GiartMatch.refused, "Capture site \"${a.site}\" isn't supported (only l_out-N).");
  if (model.nLayer != null && (layer < 0 || layer >= model.nLayer!)) {
    return GiartVerdict(GiartMatch.refused, "Layer $layer doesn't exist in the loaded model (${model.nLayer} layers).");
  }
  if (model.nEmbd != null && model.nEmbd != a.dModel) {
    return GiartVerdict(GiartMatch.refused, "The artifact expects ${a.dModel}-wide residuals; the loaded model's are ${model.nEmbd}.");
  }
  if (sameLayout && a.model.weightsSha256 == model.weightsSha256) {
    return const GiartVerdict(GiartMatch.exact, "Exact match: fit on this model's weights.");
  }
  if (!sameLayout) {
    return const GiartVerdict(
      GiartMatch.transferable,
      "Same tokenizer, width and layer, but this model file was converted or quantized differently from the one the "
      "artifact was fit on (for example the same checkpoint converted separately, or a fine-tune). Refused by default. "
      "You can try it anyway as \"transferred\"; the app then measures how well it reconstructs this model's residuals.",
    );
  }
  return const GiartVerdict(
    GiartMatch.transferable,
    "Fit on different weights of the same architecture and tokenizer (for example the public base model rather than this "
    "fine-tune). Refused by default. You can try it anyway as \"transferred\"; the app then measures how well it "
    "reconstructs this model's residuals.",
  );
}
