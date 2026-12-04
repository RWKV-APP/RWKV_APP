// Project imports:
import 'package:zone/func/journal/logi_template.dart';

/// What the runtime evaluated for one request, rebuilt from exactly what the
/// app sent (`model_input` turns + the SetPrompt string).
///
/// For `Logi-*.gguf` models the native runtime renders the turns with
/// `glitter::logi_template` (tools/logi/logi_chat.h); the Dart mirror in
/// `logi_template.dart` is pinned to that source by SHA-256 in
/// test/journal/logi_template_test.dart, so the text here is exact.
///
/// For other models the upstream template uses model-specific BOS/EOS, role
/// names and reasoning tokens that are not mirrored in Dart, so `text` is
/// null with a reason. `model_input` and `raw_prompt` are still exact.
Map<String, Object?> buildEvaluatedPrompt({
  required String rawPrompt,
  required List<String>? modelInput,
  required String? modelPath,
  required bool remoteRuntime,
  required bool multiRoute,
  required int batchSize,
}) {
  if (modelInput == null) {
    return {
      "template_id": null,
      "text": null,
      "text_null_reason": "model input was not captured for this request",
      "exact": false,
      "add_generation_prompt": null,
    };
  }
  final bool logi = modelPath != null && isLogiGguf(modelPath);
  final String templateId = logi ? kLogiTemplateId : kDefaultTemplateId;
  final bool addGenerationPrompt = modelInput.length.isOdd;
  if (remoteRuntime) {
    return {
      "template_id": null,
      "text": null,
      "text_null_reason": "a remote runtime generated this response; its template is not known on the device",
      "exact": false,
      "add_generation_prompt": addGenerationPrompt,
    };
  }
  if (!logi) {
    return {
      "template_id": templateId,
      "text": null,
      "text_null_reason":
          "non-Logi models use the upstream rwkv-mobile template (model-specific BOS/EOS, role names and reasoning tokens) which is not mirrored in Dart; model_input and raw_prompt are exact",
      "exact": false,
      "add_generation_prompt": addGenerationPrompt,
    };
  }
  final String system = logiEffectiveSystem(rawPrompt);
  final List<String> roles = [for (final String r in positionalRoles(modelInput.length)) logiRoleName(r)];
  final String text = logiTemplate(system, modelInput, roles, addCue: addGenerationPrompt);
  final bool exact = !multiRoute;
  return {
    "template_id": templateId,
    "text": text,
    "text_null_reason": null,
    "exact": exact,
    "exact_reason": exact
        ? "rendered with the Dart mirror of glitter::logi_template from the exact turns sent"
        : "several response-style routes each sent their own variant of these turns; this is the shared base history",
    "system_applied": system,
    "system_dropped": system.isEmpty && rawPrompt.isNotEmpty && rawPrompt != "<EOD>"
        ? "the Logi template only prepends the System Prompt when it starts with 'System:'"
        : null,
    "add_generation_prompt": addGenerationPrompt,
    "batch_size": batchSize,
  };
}

/// One request's entry from the native Glitter token trace (Logi models only),
/// as printed by `Runtime::get_state_cache_info` (tools/logi/runtime.patch):
///
/// ```
/// Glitter native token trace (last two completed single-chat requests)
/// cached prefix IDs: 1 2 3
/// evaluated prefill IDs: 4 5
/// evaluated decode IDs: 6 7
/// last sampled ID: 7
/// ```
final class NativeTokenTrace {
  final List<int> cachedPrefixIds;

  /// Prefill chunks in order (each chunk is one checkpoint interval).
  final List<List<int>> prefillChunks;
  final List<int> decodeIds;
  final int? lastSampledId;

  /// The raw lines this was parsed from.
  final String raw;

  const NativeTokenTrace({
    required this.cachedPrefixIds,
    required this.prefillChunks,
    required this.decodeIds,
    required this.lastSampledId,
    required this.raw,
  });

  List<int> get prefillIds => [for (final List<int> c in prefillChunks) ...c];

  /// True when the request started from a cached state (a non-empty prefix).
  bool get stateCacheReused => cachedPrefixIds.isNotEmpty;

  Map<String, Object?> toJson() => {
    "cached_prefix_ids": cachedPrefixIds,
    "prefill_chunks": prefillChunks,
    "decode_ids": decodeIds,
    "last_sampled_id": lastSampledId,
    "cached_prefix_token_count": cachedPrefixIds.length,
    "prefill_token_count": prefillIds.length,
    "decode_token_count": decodeIds.length,
    "raw": raw,
  };
}

const String kNativeTraceHeader = "Glitter native token trace";

List<int> _ids(String rest) => [
  for (final String p in rest.trim().split(RegExp(r"\s+")))
    if (p.isNotEmpty && int.tryParse(p) != null) int.parse(p),
];

/// Parses every request block in a state-info dump. Oldest first. Returns an
/// empty list when the dump has no Glitter trace (non-Logi model).
List<NativeTokenTrace> parseNativeTokenTraces(String stateInfo) {
  final int header = stateInfo.lastIndexOf(kNativeTraceHeader);
  if (header < 0) return const [];
  final int start = stateInfo.indexOf("\n", header);
  if (start < 0) return const [];
  final List<String> lines = stateInfo.substring(start + 1).split("\n");
  final List<NativeTokenTrace> out = [];
  List<int>? prefix;
  List<List<int>> chunks = [];
  List<int> decode = [];
  final StringBuffer raw = StringBuffer();
  for (final String line in lines) {
    if (line.startsWith("cached prefix IDs:")) {
      prefix = _ids(line.substring("cached prefix IDs:".length));
      chunks = [];
      decode = [];
      raw
        ..clear()
        ..writeln(line);
    } else if (prefix != null && line.startsWith("evaluated prefill IDs:")) {
      chunks.add(_ids(line.substring("evaluated prefill IDs:".length)));
      raw.writeln(line);
    } else if (prefix != null && line.startsWith("evaluated decode IDs:")) {
      decode = _ids(line.substring("evaluated decode IDs:".length));
      raw.writeln(line);
    } else if (prefix != null && line.startsWith("last sampled ID:")) {
      raw.writeln(line);
      out.add(
        NativeTokenTrace(
          cachedPrefixIds: prefix,
          prefillChunks: chunks,
          decodeIds: decode,
          lastSampledId: int.tryParse(line.substring("last sampled ID:".length).trim()),
          raw: raw.toString(),
        ),
      );
      prefix = null;
    }
  }
  return out;
}

/// State-cache facts for a request, from its native trace when there is one.
Map<String, Object?> stateCacheFacts(NativeTokenTrace? trace, {required String? nullReason}) {
  if (trace == null) {
    return {
      "reused": null,
      "prefix_token_count": null,
      "prefill_token_count": null,
      "source": null,
      "null_reason": nullReason,
    };
  }
  return {
    "reused": trace.stateCacheReused,
    "prefix_token_count": trace.cachedPrefixIds.length,
    "prefill_token_count": trace.prefillIds.length,
    "source": "native_token_trace",
    "null_reason": null,
  };
}
