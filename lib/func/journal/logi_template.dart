// Dart imports:
import 'dart:convert';

/// Dart mirror of the native Logi chat format in `tools/logi/logi_chat.h`.
///
/// The app never uses this to build model input: the native runtime does that
/// (`Runtime::apply_chat_template` → `glitter::logi_template`). The journal
/// uses this mirror only to render a `text` view of exported examples, and the
/// tests pin it to the same strings the native test asserts.

const String kLogiTemplateId = "logi_template";
const String kDefaultTemplateId = "rwkv_default";
const String kTokenizerId = "rwkv_vocab_v20230424";

const String kLogiTurnEnd = "\x17";
const String kLogiTurnStart = "\x16";
const String kTurnSeparator = "\n\n";

/// Same rule as `glitter::is_logi_gguf`: the file name (not the folder) starts
/// with "logi-" (any case), is longer than 10 characters and ends in ".gguf".
bool isLogiGguf(String path) {
  final int slash = path.lastIndexOf(RegExp(r"[/\\]"));
  final String name = (slash < 0 ? path : path.substring(slash + 1)).toLowerCase();
  return name.startsWith("logi-") && name.length > 10 && name.endsWith(".gguf");
}

/// Native Logi passes the app prompt through only when it begins with "System:".
String logiEffectiveSystem(String? rawPrompt) {
  if (rawPrompt == null) return "";
  if (!rawPrompt.startsWith("System:")) return "";
  return rawPrompt;
}

/// Byte-for-byte mirror of `glitter::logi_template`.
String logiTemplate(String system, List<String> messages, List<String> roles, {required bool addCue}) {
  final StringBuffer out = StringBuffer(system);
  for (int i = 0; i < messages.length; i++) {
    final String role = roles[i];
    out.write("$role:");
    if (messages[i].isNotEmpty) out.write(" ${messages[i]}");
    if (i + 1 < messages.length || addCue) {
      if (role == "Assistant") out.write(kLogiTurnEnd);
      out.write(kTurnSeparator);
    }
  }
  if (addCue && roles.isNotEmpty) out.write(roles.last == "Assistant" ? "User:" : "Assistant:");
  return out.toString();
}

/// Role names used by the runtime for positional history ("user" / "assistant" / "system").
String logiRoleName(String role) {
  switch (role) {
    case "user":
      return "User";
    case "assistant":
      return "Assistant";
    case "system":
      return "System";
  }
  return role;
}

/// Roles of a positional history: the runtime treats even indexes as user and
/// odd indexes as assistant.
List<String> positionalRoles(int length) {
  return [for (int i = 0; i < length; i++) i.isEven ? "user" : "assistant"];
}

/// Template descriptor written into exported examples.
Map<String, Object?> templateDescriptor(String templateId) {
  if (templateId == kLogiTemplateId) {
    return {
      "id": kLogiTemplateId,
      "source": "tools/logi/logi_chat.h (native, applied by rwkv-mobile Runtime::apply_chat_template)",
      "bos": "",
      "eos": kLogiTurnEnd,
      "turn_start_token": kLogiTurnStart,
      "roles": {"system": "System", "user": "User", "assistant": "Assistant"},
      "role_prefix_format": "{Role}: {content}",
      "assistant_turn_end": "$kLogiTurnEnd$kTurnSeparator",
      "turn_separator": kTurnSeparator,
      "system_prompt_rule": "the app System Prompt is prepended only when it starts with 'System:'",
      "exact": true,
    };
  }
  return {
    "id": kDefaultTemplateId,
    "source": "upstream rwkv-mobile default chat template (not mirrored here)",
    "bos": null,
    "eos": kTurnSeparator,
    "roles": {"system": "System", "user": "User", "assistant": "Assistant"},
    "role_prefix_format": "{Role}: {content}",
    "turn_separator": kTurnSeparator,
    "exact": false,
  };
}

/// A rendered training string plus where the target response sits in it.
final class RenderedTraining {
  final String format;
  final bool exact;
  final String prompt;
  final String full;

  /// [start, end) of the response in Unicode code points (Python `str` indexing).
  final List<int> responseSpanCodepoints;

  /// [start, end) of the response in UTF-8 bytes.
  final List<int> responseSpanUtf8Bytes;

  /// [start, end) of the response in UTF-16 code units (Dart / JavaScript).
  final List<int> responseSpanUtf16;

  const RenderedTraining({
    required this.format,
    required this.exact,
    required this.prompt,
    required this.full,
    required this.responseSpanCodepoints,
    required this.responseSpanUtf8Bytes,
    required this.responseSpanUtf16,
  });

  Map<String, Object?> toJson() => {
    "format": format,
    "exact": exact,
    "prompt": prompt,
    "full": full,
    "response_span": {
      "codepoints": responseSpanCodepoints,
      "utf8_bytes": responseSpanUtf8Bytes,
      "utf16": responseSpanUtf16,
      "includes_leading_space": true,
      "includes_eos": true,
    },
  };
}

/// Renders [context] + [response] the way the runtime would have tokenized the
/// turn, with the response (leading space and end-of-turn token included) as a
/// span a trainer can use for response-only loss masking.
RenderedTraining renderTraining({
  required String templateId,
  required String system,
  required List<String> contextContents,
  required List<String> contextRoles,
  required String response,
}) {
  final bool logi = templateId == kLogiTemplateId;
  final List<String> roles = [for (final String r in contextRoles) logiRoleName(r)];
  String prompt;
  if (roles.isEmpty) {
    prompt = "${system}Assistant:";
  } else if (roles.last == "Assistant") {
    // Unusual: the context already ends on an assistant turn. Close that turn
    // and open another assistant turn for the target.
    prompt = "${logiTemplate(system, contextContents, roles, addCue: false)}${logi ? kLogiTurnEnd : ""}${kTurnSeparator}Assistant:";
  } else {
    prompt = logiTemplate(system, contextContents, roles, addCue: true);
    if (!logi) prompt = prompt.replaceAll(kLogiTurnEnd, "");
  }
  final String eos = logi ? kLogiTurnEnd : kTurnSeparator;
  final String responseText = "${response.isEmpty ? "" : " $response"}$eos";
  final String full = "$prompt$responseText";
  final int startCp = prompt.runes.length;
  final int endCp = full.runes.length;
  final int startB = utf8.encode(prompt).length;
  final int endB = utf8.encode(full).length;
  return RenderedTraining(
    format: logi ? kLogiTemplateId : "${kDefaultTemplateId}_approx",
    exact: logi,
    prompt: prompt,
    full: full,
    responseSpanCodepoints: [startCp, endCp],
    responseSpanUtf8Bytes: [startB, endB],
    responseSpanUtf16: [prompt.length, full.length],
  );
}
