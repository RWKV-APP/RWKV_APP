// Dart imports:
import 'dart:convert';

// Project imports:
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/func/journal/journal_service.dart';
import 'package:zone/func/journal/logi_template.dart';
import 'package:zone/model/journal.dart';

const int kJournalExampleSchemaVersion = 1;
const int kJournalManifestSchemaVersion = 1;

/// Key used to look up a cached model hash.
String modelHashKey(Map<String, Object?> model) => "${model["path"]}|${model["size"]}|${model["mtime_ms"]}";

final class JournalExportBundle {
  final List<String> lines;
  final Map<String, Object?> manifest;
  final String transcript;

  const JournalExportBundle({required this.lines, required this.manifest, required this.transcript});

  /// The JSONL file body: one example per line, UTF-8, trailing newline.
  String get jsonl => lines.isEmpty ? "" : "${lines.join("\n")}\n";

  String get manifestJson => const JsonEncoder.withIndent("  ").convert(manifest);
}

String _iso(int ms) => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true).toIso8601String();

Map<String, Object?> _modelWithHash(Map<String, Object?> model, Map<String, String> hashes) {
  final String? hash = hashes[modelHashKey(model)];
  final bool hasFile = model["path"] != null && model["size"] != null;
  return {
    ...model,
    "sha256": hash,
    "hash_status": hash != null ? "computed" : (hasFile ? "not_computed_yet" : "unavailable"),
  };
}

/// One JSONL record for [e].
Map<String, Object?> journalExampleRecord({
  required JournalExample e,
  required List<RewardAnnotation> annotations,
  required String namespace,
  required Map<String, String> modelHashes,
}) {
  final JournalSnapshot s = e.snapshot;
  final List<Map<String, Object?>> messages = [
    for (final JournalContextMessage m in s.context)
      {
        "role": m.role,
        "content": m.content,
        "message_id": m.messageId == null ? null : messageUuid(namespace, m.messageId!),
        "local_message_id": m.messageId,
      },
  ];
  final List<String> contents = [for (final JournalContextMessage m in s.context) m.content];
  final List<String> roles = [for (final JournalContextMessage m in s.context) m.role];
  final String system = s.systemPrompt ?? "";

  Map<String, Object?>? preference;
  final Map<String, Object?> text;
  if (e.type == JournalExampleType.preference) {
    final String chosen = e.chosen ?? "";
    final String rejected = e.rejected ?? s.originalResponse;
    preference = {"chosen": chosen, "rejected": rejected, "complete": chosen.trim().isNotEmpty && rejected.trim().isNotEmpty};
    text = {
      "chosen": renderTraining(templateId: s.templateId, system: system, contextContents: contents, contextRoles: roles, response: chosen).toJson(),
      "rejected": renderTraining(templateId: s.templateId, system: system, contextContents: contents, contextRoles: roles, response: rejected).toJson(),
    };
  } else {
    text = renderTraining(templateId: s.templateId, system: system, contextContents: contents, contextRoles: roles, response: e.targetResponse).toJson();
  }

  final double? rewardValue = JournalService.effectiveRewardValue(e, annotations);
  final Map<String, Object?>? reward = (e.type == JournalExampleType.reward || annotations.isNotEmpty || e.rewardValue != null)
      ? {
          "value": rewardValue,
          "value_source": e.rewardValue != null ? "journal_edit" : (annotations.isEmpty ? null : "max_of_annotations"),
          "reason": e.rewardReason,
          "annotations": [
            for (final RewardAnnotation a in annotations)
              {
                "id": a.id,
                "value": a.value,
                "reason": a.reason,
                "source_kind": a.sourceKind.name,
                "source_message_id": a.sourceMessageId == null ? null : messageUuid(namespace, a.sourceMessageId!),
                "local_source_message_id": a.sourceMessageId,
                "created_at": _iso(a.createdAtMs),
                "updated_at": _iso(a.updatedAtMs),
              },
          ],
        }
      : null;

  return {
    "schema": "glitter.journal.example",
    "schema_version": kJournalExampleSchemaVersion,
    "id": e.id,
    "type": e.type.name,
    "included": e.included,
    "created_at": _iso(e.createdAtMs),
    "updated_at": _iso(e.updatedAtMs),
    "snapshot_taken_at": _iso(s.takenAtMs),
    "conversation": {
      "id": conversationUuid(namespace, e.conversationId),
      "local_id": e.conversationId,
      "space": s.space.name,
      "title": s.conversationTitle,
    },
    "system_prompt": s.systemPrompt,
    "raw_prompt": s.rawPrompt,
    "messages": messages,
    "response": {
      "role": "assistant",
      "message_id": messageUuid(namespace, e.targetMessageId),
      "local_message_id": e.targetMessageId,
      "original": s.originalResponse,
      "corrected": e.correctedResponse,
      "target": e.targetResponse,
    },
    "reward": reward,
    "preference": preference,
    "note": e.note,
    "text": text,
    "model": _modelWithHash(s.model, modelHashes),
    "template": templateDescriptor(s.templateId),
    "tokenizer": {"id": s.tokenizerId},
    "sampling": {"source": s.samplingSource, "params": s.sampling},
    "provenance": s.provenance,
  };
}

const Map<String, String> kJournalFieldDefinitions = {
  "schema / schema_version": "Record kind and version of this line's layout.",
  "id": "Stable UUID of the journal example.",
  "type": "sft (saved or corrected exchange), reward (response with reward annotations) or preference (chosen/rejected pair).",
  "included": "Whether the example was marked for training in the journal. Exports contain only included examples unless include_excluded is true.",
  "conversation.id": "Stable UUID of the source conversation (derived from a per-install namespace and the local conversation key).",
  "conversation.space": "chat (ordinary Chat) or learning (Learning sessions).",
  "system_prompt": "The System line the model actually used. For Logi only a prompt starting with 'System:' is passed through.",
  "raw_prompt": "The prompt string the app had sent to the runtime (SetPrompt).",
  "messages": "Ordered context before the response, as structured turns with roles. Content is the exact model input when a generation record exists.",
  "messages[].message_id": "Stable UUID of the stored message this turn came from, or null when it could not be mapped.",
  "response.original": "Logi's response as generated (snapshot).",
  "response.corrected": "Optional correction written in the journal.",
  "response.target": "What to train on: corrected if present, otherwise original.",
  "reward.value": "Reward value for the response. A value set in the journal wins; otherwise the largest annotation value (annotations never add up).",
  "reward.annotations": "Each reward annotation with its source (praise message UUID or direct star). Stars are metadata only and never appear in any text.",
  "preference": "chosen / rejected responses for the same context (preference examples only).",
  "text": "Rendered training string(s) in the model's chat format. response_span gives [start, end) of the response in code points, UTF-8 bytes and UTF-16 units for response-only loss masking. The span includes the leading space and the end-of-turn token.",
  "model": "Source checkpoint: name, file name, path, size, mtime and sha256 when computed.",
  "template": "Chat template id and its BOS/EOS/role strings.",
  "tokenizer.id": "Tokenizer vocabulary id.",
  "sampling": "Sampling parameters and where they were captured (generation_record, message_decode_params or current_config_at_snapshot).",
  "provenance": "State/context provenance; see context_reconstructible and context_reconstructible_reason.",
};

/// Builds the JSONL lines, manifest and human-readable transcript.
JournalExportBundle buildJournalExport({
  required List<JournalExample> examples,
  required Map<int, List<RewardAnnotation>> rewardsByTarget,
  required String namespace,
  required bool includeExcluded,
  required Map<String, Object?> app,
  required DateTime exportedAt,
  required Map<String, String> modelHashes,
  required String fileBaseName,
}) {
  final List<JournalExample> chosen = [
    for (final JournalExample e in examples)
      if (includeExcluded || e.included) e,
  ]..sort((JournalExample a, JournalExample b) => a.createdAtMs.compareTo(b.createdAtMs));

  final List<String> lines = <String>[];
  final Map<String, int> byType = {for (final JournalExampleType t in JournalExampleType.values) t.name: 0};
  final Map<String, Map<String, Object?>> models = {};
  final Set<String> templates = {};
  final Set<String> tokenizers = {};
  int included = 0;
  int reconstructible = 0;
  final StringBuffer md = StringBuffer();
  md.writeln("# Training Journal transcript");
  md.writeln();
  md.writeln("Exported ${exportedAt.toUtc().toIso8601String()}. Human-readable copy of $fileBaseName.jsonl.");
  md.writeln();

  for (final JournalExample e in chosen) {
    final List<RewardAnnotation> annotations = rewardsByTarget[e.targetMessageId] ?? const <RewardAnnotation>[];
    final Map<String, Object?> record = journalExampleRecord(e: e, annotations: annotations, namespace: namespace, modelHashes: modelHashes);
    lines.add(jsonEncode(record));
    byType[e.type.name] = (byType[e.type.name] ?? 0) + 1;
    if (e.included) included++;
    if (e.snapshot.provenance["context_reconstructible"] == true) reconstructible++;
    final Map<String, Object?> model = record["model"] as Map<String, Object?>;
    final String key = "${model["file_name"] ?? model["name"]}|${model["sha256"]}";
    final Map<String, Object?> entry = models[key] ?? {"name": model["name"], "file_name": model["file_name"], "sha256": model["sha256"], "examples": 0};
    entry["examples"] = (entry["examples"] as int) + 1;
    models[key] = entry;
    templates.add(e.snapshot.templateId);
    tokenizers.add(e.snapshot.tokenizerId);

    md.writeln("## ${e.type.name} · ${e.included ? "included" : "excluded"} · ${_iso(e.createdAtMs)}");
    md.writeln();
    final String? system = e.snapshot.systemPrompt;
    if (system != null && system.trim().isNotEmpty) {
      md.writeln("**System:** ${system.trim()}");
      md.writeln();
    }
    for (final JournalContextMessage m in e.snapshot.context) {
      md.writeln("**${m.role == "user" ? "User" : "Logi"}:** ${m.content}");
      md.writeln();
    }
    if (e.type == JournalExampleType.preference) {
      md.writeln("**Chosen:** ${e.chosen ?? ""}");
      md.writeln();
      md.writeln("**Rejected:** ${e.rejected ?? e.snapshot.originalResponse}");
      md.writeln();
    } else {
      md.writeln("**Logi:** ${e.snapshot.originalResponse}");
      md.writeln();
      final String? corrected = e.correctedResponse;
      if (corrected != null && corrected.trim().isNotEmpty) {
        md.writeln("**Corrected:** $corrected");
        md.writeln();
      }
    }
    final double? value = JournalService.effectiveRewardValue(e, annotations);
    if (value != null) {
      md.writeln("Reward: $value${e.rewardReason == null ? "" : " (${e.rewardReason})"}");
      md.writeln();
    }
  }

  final Map<String, Object?> manifest = {
    "schema": "glitter.journal.manifest",
    "schema_version": kJournalManifestSchemaVersion,
    "example_schema": "glitter.journal.example",
    "example_schema_version": kJournalExampleSchemaVersion,
    "exported_at": exportedAt.toUtc().toIso8601String(),
    "app": app,
    "files": {"examples": "$fileBaseName.jsonl", "manifest": "$fileBaseName.manifest.json", "transcript": "$fileBaseName.md"},
    "encoding": "utf-8",
    "include_excluded": includeExcluded,
    "counts": {
      "total": lines.length,
      "included": included,
      "excluded": lines.length - included,
      "by_type": byType,
      "context_reconstructible": reconstructible,
    },
    "training_metadata": {
      "models": models.values.toList(),
      "templates": [for (final String t in templates) templateDescriptor(t)],
      "tokenizers": tokenizers.toList(),
    },
    "field_definitions": kJournalFieldDefinitions,
    "notes": [
      "Reward stars are metadata only. They are never part of model input or of any training text.",
      "Examples are snapshots: editing or deleting chat messages later does not change them.",
      "Spans are [start, end) offsets into text.full (or text.chosen.full / text.rejected.full).",
    ],
  };

  return JournalExportBundle(lines: lines, manifest: manifest, transcript: md.toString());
}
