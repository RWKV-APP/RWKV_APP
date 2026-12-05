// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// Strings for the SAE feature viewer. English only for now. Always
/// "SAE features", never "neurons".
abstract final class InterpStrings {
  static const String title = "Interp artifacts";
  static const String menuEntry = "Interp artifacts (SAE features)";
  static const String menuHint = "Import .giart files and switch on the layer residual capture";
  static const String capture = "Capture SAE residuals";
  static const String captureHint =
      "For new replies: a read-only copy of one layer's residual stream, so imported SAE features can be shown per token. "
      "Never changes what the model computes or samples. Local only. Turns on token probabilities too.";
  static const String captureUnavailable = "This build's native library can't copy the residual stream";
  static const String import = "Import .giart or examples";
  static const String importing = "Importing…";
  static const String empty = "No artifacts yet. Import a .giart file (and its .giart-examples) from your files.";
  static const String loadedModel = "Loaded model";
  static const String noModel = "No local model loaded";
  static const String notGguf = "Not a GGUF model: SAE features need the llama.cpp runtime";
  static const String hashing = "Computing fingerprint…";
  static const String fingerprintFailed = "Fingerprint failed";
  static const String exact = "Exact";
  static const String transferred = "Transferred";
  static const String refused = "Refused";
  static const String allowTransferred = "Allow on this model";
  static const String allowTransferredHint =
      "Same architecture and tokenizer, other weights. Features may not mean the same thing here; the app shows the "
      "measured reconstruction FVU next to them.";
  static const String examplesAttached = "example snippets";
  static const String noExamples = "no example snippets";
  static const String delete = "Delete";
  static const String deleteTitle = "Delete artifact?";
  static const String deleteBody = "Removes the artifact and its example snippets from app storage. Captures stay.";
  static const String cancel = "Cancel";
  static const String chip = "SAE features";
  static const String nothing = "No residual capture is stored for this reply.";
  static const String noUsable = "No imported artifact can be used for this reply.";
  static const String openArtifacts = "Open Interp artifacts";
  static const String tapHint = "Tap a token for the SAE features active at it.";
  static const String noRow = "no row";
  static const String noRowHint = "Tokens marked “no row” were never fed back (the last token, a stop or a discarded token).";
  static const String misaligned = "The captured rows don't line up with the reply tokens, so features can't be placed.";
  static const String noFeatures = "No feature is active at this token.";
  static const String noExamplesForFeature = "No example snippets for this feature (import the artifact's .giart-examples).";
  static const String examplesNote = "Top-activating snippets from a held-out public corpus. Evidence, not a label.";
  static const String fvuExplain =
      "FVU (fraction of variance unexplained) of the SAE's reconstruction on this reply's rows, in normalized space, "
      "leaving out position 0 as the fit did. Lower is better; “fit” is the held-out FVU recorded with the artifact.";
  static const String positionFvuExplain = "Position FVU: squared reconstruction error over the squared norm at this one token.";

  /// "SAE features · layer 6 residual".
  static String heading(int? layer) => layer == null ? "SAE features · residual" : "SAE features · layer $layer residual";
}

const String kInterpFont = "Comfortaa";

TextStyle interpText(TokenProbeColors c, {double size = 13, Color? color, FontWeight weight = FontWeight.w400}) =>
    TextStyle(fontFamily: kInterpFont, fontSize: size, color: color ?? c.ink, fontWeight: weight, height: 1.3);

/// One line of text that never wraps: it shrinks to fit its box instead.
class InterpOneLine extends StatelessWidget {
  final String text;
  final TextStyle style;
  final AlignmentGeometry alignment;

  const InterpOneLine(this.text, {super.key, required this.style, this.alignment = AlignmentDirectional.centerStart});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Text(text, style: style, maxLines: 1, softWrap: false),
    );
  }
}

/// Small rounded label (Exact / Transferred / Refused). One line; shrinks.
class InterpBadge extends StatelessWidget {
  final String text;
  final Color fill;
  final Color border;
  final Color ink;

  const InterpBadge({super.key, required this.text, required this.fill, required this.border, required this.ink});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: InterpOneLine(
        text,
        style: interpText(c, size: 11, color: ink, weight: FontWeight.w700),
      ),
    );
  }
}

String formatFvu(double? v) => v == null || !v.isFinite ? "—" : v.toStringAsFixed(3);

String formatActivation(double v) => v.isFinite ? v.toStringAsFixed(2) : "—";
