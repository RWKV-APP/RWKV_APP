// Dart imports:
import 'dart:convert';
import 'dart:typed_data';

// Package imports:
import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/func/session/evaluated_prompt.dart';
import 'package:zone/func/session/rwkv_vocab.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/message.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/session.dart';

/// Builders for the `glitter.session/1.0` exports. Pure Dart: the app store
/// feeds them the stored conversation (from the chat database, never from
/// the global runtime log) and the session database rows.
/// See docs/SESSION_EXPORT_SCHEMA.md.

const String kTraceKindNative = "native_token_trace";
const String kTraceKindMeasurements = "measurements";

const String kFileConversationJson = "conversation.json";
const String kFileConversationMd = "conversation.md";
const String kFileDebugTrace = "debug_trace.json";
const String kFileEvaluatedPrompts = "evaluated_prompts.json";
const String kFileManifest = "manifest.json";
const String kTensorDirectory = "tensors/";

/// A stored conversation as read from the chat database.
final class StoredConversation {
  /// `conv.created_at_u_s` (microseconds).
  final int conversationId;
  final String title;
  final int? updatedAtUS;

  /// `conv.data`: the message tree JSON.
  final String treeJson;

  /// Every message of the tree, as stored in the `msg` table.
  final List<Message> messages;

  /// "chat" or "learning".
  final String space;

  const StoredConversation({
    required this.conversationId,
    required this.title,
    required this.updatedAtUS,
    required this.treeJson,
    required this.messages,
    required this.space,
  });
}

final class SessionExportContext {
  final Map<String, Object?> app;
  final DateTime exportedAt;

  /// SHA-256 of model files by [ModelIdentity.key], from the model hash cache.
  final Map<String, String> modelHashes;

  /// Model keys whose hash is being computed in the background right now.
  final Set<String> hashesPending;

  /// When given, native token IDs are decoded and checked against the evaluated prompt.
  final RwkvVocab? vocab;

  const SessionExportContext({
    required this.app,
    required this.exportedAt,
    this.modelHashes = const {},
    this.hashesPending = const {},
    this.vocab,
  });
}

String? isoMs(int? ms) => ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true).toIso8601String();

String? isoUs(int? us) => us == null ? null : DateTime.fromMicrosecondsSinceEpoch(us, isUtc: true).toIso8601String();

/// Stable per-session message UUID (version 5, the session ID as namespace).
String sessionMessageUuid(String sessionId, int localId) => uuidV5(sessionId, "message:$localId");

String sha256Hex(List<int> bytes) => sha256.convert(bytes).toString();

Map<String, Object?> _header(String kind, SessionExportContext ctx) => {
  "schema": kSessionSchemaName,
  "schema_version": kSessionSchemaVersion,
  "kind": kind,
  "exported_at": ctx.exportedAt.toUtc().toIso8601String(),
  "app": ctx.app,
};

/// Splits a stored user message into what the user typed and the hidden tail
/// the app appends (thinking-mode footer).
({String text, String? tail}) splitUserContent(String stored) {
  final int i = stored.indexOf(Config.userMsgModifierSep);
  if (i < 0) return (text: stored, tail: null);
  final String tail = stored.substring(i + Config.userMsgModifierSep.length);
  return (text: stored.substring(0, i), tail: tail);
}

/// Everything the builders need, indexed once.
final class _Index {
  final StoredConversation conv;
  final SessionData? data;
  final SessionExportContext ctx;
  final MsgNode root;
  final List<Message> ordered;
  final List<int> activePath;
  final Map<int, MsgNode> nodes = {};
  final Map<int, List<RequestRecord>> requestsByMessage = {};
  final Map<int, List<String>> consumedBy = {};
  final Map<String, List<TraceRecord>> tracesByRequest = {};
  final Map<String, SegmentRecord> segmentsById = {};

  _Index(this.conv, this.data, this.ctx, this.root, this.ordered, this.activePath) {
    void walk(MsgNode n) {
      nodes[n.id] = n;
      for (final MsgNode c in n.children) {
        walk(c);
      }
    }

    walk(root);
    final SessionData? d = data;
    if (d == null) return;
    for (final SegmentRecord s in d.segments) {
      segmentsById[s.segmentId] = s;
    }
    for (final RequestRecord r in d.requests) {
      if (r.sessionId != d.session.sessionId) continue;
      final int? m = r.responseMessageId;
      if (m != null) requestsByMessage[m] = [...?requestsByMessage[m], r];
      final Object? ids = r.payload["model_input_message_ids"];
      if (ids is List) {
        for (final Object? id in ids) {
          if (id is int) consumedBy[id] = [...?consumedBy[id], r.requestId];
        }
      }
    }
    for (final TraceRecord t in d.traces) {
      if (t.sessionId != d.session.sessionId) continue;
      tracesByRequest[t.requestId] = [...?tracesByRequest[t.requestId], t];
    }
  }

  String? get sessionId => data?.session.sessionId;

  static _Index build(StoredConversation conv, SessionData? data, SessionExportContext ctx) {
    final MsgNode root = MsgNode.fromJson(conv.treeJson, createAtInUS: conv.conversationId);
    final Map<int, Message> byId = {for (final Message m in conv.messages) m.id: m};
    final List<Message> ordered = [];
    void traverse(MsgNode n) {
      final Message? m = byId[n.id];
      if (m != null) ordered.add(m);
      for (final MsgNode c in n.children) {
        traverse(c);
      }
    }

    traverse(root);
    return _Index(conv, data, ctx, root, ordered, root.latestMsgIdsWithoutRoot);
  }
}

String _missingRequestReason(Message m, SessionData? data) {
  if (data == null) {
    return "no session was recorded for this conversation (messages created before session recording existed, or recording was off)";
  }
  if (m.id < data.session.createdAtMs) {
    return "generated before session recording started for this conversation (older app build)";
  }
  return "no request record: written or edited by hand, produced by another tool, or recording was off";
}

Map<String, Object?> _modelJson(ModelIdentity m, SessionExportContext ctx) {
  final String? hash = ctx.modelHashes[m.key];
  final String status = hash != null
      ? "computed"
      : m.remote
      ? "not_applicable_remote"
      : !m.hashable
      ? "unavailable_no_file_stamp"
      : ctx.hashesPending.contains(m.key)
      ? "computing"
      : "not_computed_yet";
  return {...m.toJson(), "sha256": hash, "sha256_status": status};
}

Map<String, Object?> _segmentJson(SegmentRecord s, _Index ix) {
  final List<RequestRecord> reqs = [
    for (final RequestRecord r in ix.data?.requests ?? const <RequestRecord>[])
      if (r.segmentId == s.segmentId) r,
  ];
  final String startConfig = jsonEncode([s.systemPrompt, s.sampling]);
  final bool varies = reqs.any((RequestRecord r) => jsonEncode([r.payload["raw_prompt"], r.payload["sampling"]]) != startConfig);
  return {
    "segment_id": s.segmentId,
    "session_id": s.sessionId,
    "ordinal": s.ordinal,
    "model": _modelJson(s.model, ix.ctx),
    "system_prompt": s.systemPrompt,
    "sampling": s.sampling,
    "config_varies_within_segment": varies,
    "started_at": isoMs(s.startedAtMs),
    "last_activity_at": isoMs(s.lastActivityAtMs),
    "ended_at": isoMs(s.endedAtMs),
    "end_reason": s.endReason,
    "ended_at_null_reason": s.endedAtMs == null ? "segment is still open (the session's latest model)" : null,
    "request_count": reqs.length,
  };
}

Map<String, Object?> _requestSummary(RequestRecord r) => {
  "request_id": r.requestId,
  "session_id": r.sessionId,
  "segment_id": r.segmentId,
  "kind": r.kind.wire,
  "status": r.status.wire,
  "created_at": isoMs(r.createdAtMs),
  "completed_at": isoMs(r.completedAtMs),
  "completed_at_null_reason": r.completedAtMs == null ? "no completion was recorded (still running, failed, or the app closed)" : null,
};

/// (a)/(b) The conversation document: stored messages with speaker, order and timestamps.
Map<String, Object?> buildConversationDocument(StoredConversation conv, SessionData? data, SessionExportContext ctx) {
  final _Index ix = _Index.build(conv, data, ctx);
  final String? sessionId = ix.sessionId;
  final Map<int, int> activePosition = {for (int i = 0; i < ix.activePath.length; i++) ix.activePath[i]: i};
  final List<Map<String, Object?>> messages = [];
  for (int i = 0; i < ix.ordered.length; i++) {
    final Message m = ix.ordered[i];
    final MsgNode? node = ix.nodes[m.id];
    final MsgNode? parent = node?.parent;
    final List<MsgNode> siblings = parent?.children ?? const [];
    final bool user = m.isMine;
    final ({String text, String? tail}) split = user ? splitUserContent(m.content) : (text: m.content, tail: null);
    final List<RequestRecord> reqs = ix.requestsByMessage[m.id] ?? const [];
    final RequestRecord? last = reqs.isEmpty ? null : reqs.last;
    final String? missing = user ? null : (last == null ? _missingRequestReason(m, data) : null);
    messages.add({
      "order": i,
      "local_id": m.id,
      "message_uuid": sessionId == null ? null : sessionMessageUuid(sessionId, m.id),
      "parent_local_id": parent == null || parent.id == 0 ? null : parent.id,
      "role": user ? "user" : "assistant",
      "type": m.type.name,
      "content": split.text,
      "content_stored": m.content,
      "hidden_tail": split.tail == null || split.tail!.isEmpty ? null : split.tail,
      "batch_slots": getIsBatchContent(m.content) ? m.content.split(Config.batchMarker) : null,
      "batch_slot_labels": m.batchSlotLabels,
      "created_at": isoMs(m.id),
      "created_at_ms": m.id,
      "created_at_source": "message_local_id (epoch milliseconds when the message was created)",
      "completed_at": user ? null : isoMs(last?.completedAtMs),
      "on_active_path": activePosition.containsKey(m.id),
      "active_path_position": activePosition[m.id],
      "sibling_count": siblings.isEmpty ? 1 : siblings.length,
      "sibling_index": siblings.isEmpty ? 0 : siblings.indexWhere((MsgNode n) => n.id == m.id),
      "model_name": m.modelName,
      "running_mode": m.runningMode,
      "decode_params_raw": m.rawDecodeParams,
      "paused": m.paused,
      "prefill_speed": m.prefillSpeed,
      "decode_speed": m.decodeSpeed,
      "message_tokens_count": m.messageTokensCount,
      "conversation_tokens_count": m.conversationTokensCount,
      "image_url": m.imageUrl,
      "session_id": sessionId,
      "segment_id": user ? null : last?.segmentId,
      "request_id": user ? null : last?.requestId,
      "requests": [for (final RequestRecord r in reqs) _requestSummary(r)],
      "request_null_reason": user ? "user messages are inputs, not inference requests; see consumed_by_request_ids" : missing,
      "consumed_by_request_ids": user ? (ix.consumedBy[m.id] ?? const <String>[]) : null,
    });
  }
  return {
    ..._header("conversation", ctx),
    "session": sessionId == null
        ? null
        : {
            "session_id": sessionId,
            "created_at": isoMs(data!.session.createdAtMs),
            "created_by": data.session.createdBy,
            "first_app_build": data.session.appBuild,
          },
    "session_null_reason": sessionId == null ? "this conversation has no recorded session" : null,
    "conversation": {
      "local_id": conv.conversationId,
      "title": conv.title,
      "space": conv.space,
      "created_at": isoUs(conv.conversationId),
      "updated_at": isoUs(conv.updatedAtUS),
      "message_count": messages.length,
      "active_path_length": ix.activePath.length,
    },
    "segments": [for (final SegmentRecord s in data?.segments ?? const <SegmentRecord>[]) _segmentJson(s, ix)],
    "active_path": ix.activePath,
    "messages": messages,
  };
}

bool getIsBatchContent(String content) => content.split(Config.batchMarker).length > 1;

String _visibleControls(String s) => s.replaceAll("\x16", r"`\x16`").replaceAll("\x17", r"`\x17`");

/// (a) Markdown, rendered from the conversation document so the two always agree.
String buildConversationMarkdown(Map<String, Object?> doc) {
  final Map<String, Object?> conv = (doc["conversation"] as Map).cast<String, Object?>();
  final Map<String, Object?>? session = (doc["session"] as Map?)?.cast<String, Object?>();
  final List<Map<String, Object?>> segments = [for (final Object? s in doc["segments"] as List) (s as Map).cast<String, Object?>()];
  final List<Map<String, Object?>> messages = [for (final Object? m in doc["messages"] as List) (m as Map).cast<String, Object?>()];
  final Map<String, Map<String, Object?>> segById = {for (final Map<String, Object?> s in segments) s["segment_id"] as String: s};
  final StringBuffer b = StringBuffer()
    ..writeln("# ${conv["title"]}")
    ..writeln()
    ..writeln("- Schema: ${doc["schema"]}/${doc["schema_version"]}")
    ..writeln("- Session: ${session?["session_id"] ?? "none recorded"}")
    ..writeln("- Conversation created: ${conv["created_at"]}")
    ..writeln("- Exported: ${doc["exported_at"]}")
    ..writeln();
  if (segments.isNotEmpty) {
    b
      ..writeln("## Model segments")
      ..writeln()
      ..writeln("| # | Segment | Model file | SHA-256 | Started | Ended |")
      ..writeln("| - | - | - | - | - | - |");
    for (final Map<String, Object?> s in segments) {
      final Map<String, Object?> model = (s["model"] as Map).cast<String, Object?>();
      b.writeln(
        "| ${s["ordinal"]} | ${s["segment_id"]} | ${model["file_name"] ?? model["name"] ?? "unknown"} | "
        "${model["sha256"] ?? model["sha256_status"]} | ${s["started_at"]} | ${s["ended_at"] ?? "open"} |",
      );
    }
    b.writeln();
  }
  b
    ..writeln("## Messages (active path)")
    ..writeln();
  final List<Map<String, Object?>> active = [
    for (final Map<String, Object?> m in messages)
      if (m["on_active_path"] == true) m,
  ]..sort((a, c) => (a["active_path_position"] as int).compareTo(c["active_path_position"] as int));
  String? lastSegment;
  for (final Map<String, Object?> m in active) {
    final String? seg = m["segment_id"] as String?;
    if (seg != null && seg != lastSegment) {
      final Map<String, Object?>? s = segById[seg];
      final Map<String, Object?>? model = (s?["model"] as Map?)?.cast<String, Object?>();
      b
        ..writeln("> Segment ${s?["ordinal"] ?? "?"} ($seg): ${model?["file_name"] ?? model?["name"] ?? "unknown model"}")
        ..writeln();
      lastSegment = seg;
    }
    final String speaker = m["role"] == "user" ? "User" : "Assistant";
    b
      ..writeln("### ${(m["active_path_position"] as int) + 1}. $speaker")
      ..writeln()
      ..writeln("_${m["created_at"]} · local id ${m["local_id"]}${m["model_name"] != null ? " · ${m["model_name"]}" : ""}_")
      ..writeln()
      ..writeln(_visibleControls((m["content"] as String?) ?? ""))
      ..writeln();
  }
  final int others = messages.length - active.length;
  if (others > 0) {
    b
      ..writeln("---")
      ..writeln()
      ..writeln("$others more stored message(s) are on other branches (edits or regenerations); see conversation.json.");
  }
  return b.toString();
}

Map<String, Object?> _decodeCheck(NativeTokenTrace t, String? evaluatedText, String? responseText, RwkvVocab vocab) {
  final ({String text, List<int> unknownIds}) prefix = vocab.decode(t.cachedPrefixIds);
  final ({String text, List<int> unknownIds}) prefill = vocab.decode(t.prefillIds);
  final ({String text, List<int> unknownIds}) decode = vocab.decode(t.decodeIds);
  final String input = prefix.text + prefill.text;
  return {
    "tokenizer": "rwkv_vocab_v20230424",
    "cached_prefix_text": prefix.text,
    "prefilled_text": prefill.text,
    "decoded_response_text": decode.text,
    "unknown_ids": [...prefix.unknownIds, ...prefill.unknownIds, ...decode.unknownIds],
    "input_matches_evaluated_prompt": evaluatedText == null ? null : input == evaluatedText,
    "input_matches_null_reason": evaluatedText == null ? "no exact evaluated prompt text for this request" : null,
    "response_text_at_completion_matches": responseText == null
        ? null
        : responseText.startsWith(decode.text) || decode.text.startsWith(responseText),
  };
}

NativeTokenTrace? _traceOf(TraceRecord t) {
  final Object? raw = t.payload["raw"];
  if (raw is! String) return null;
  final List<NativeTokenTrace> parsed = parseNativeTokenTraces("$kNativeTraceHeader\n$raw");
  return parsed.isEmpty ? null : parsed.last;
}

String? _traceNullReason(RequestRecord r, List<TraceRecord> traces) {
  for (final TraceRecord t in traces) {
    if (t.kind == kTraceKindNative) return null;
  }
  final Object? why = r.completion?["native_trace_null_reason"];
  if (why is String) return why;
  if (r.completedAtMs == null) return "request did not complete, so no trace was captured";
  return "no native token trace was captured for this request";
}

/// (c) This session's debug trace: every request with its measurements and token trace.
Map<String, Object?> buildDebugTraceDocument(StoredConversation conv, SessionData? data, SessionExportContext ctx) {
  final _Index ix = _Index.build(conv, data, ctx);
  final String? sessionId = ix.sessionId;
  final Map<String, TokenProbeRecord> probes = {
    for (final TokenProbeRecord p in sessionTokenProbes(data)) p.requestId: p,
  };
  final List<Map<String, Object?>> requests = [];
  for (final RequestRecord r in data?.requests ?? const <RequestRecord>[]) {
    final List<TraceRecord> traces = ix.tracesByRequest[r.requestId] ?? const [];
    NativeTokenTrace? native;
    for (final TraceRecord t in traces) {
      if (t.kind == kTraceKindNative) native = _traceOf(t) ?? native;
    }
    final Map<String, Object?> evaluated = (r.payload["evaluated_prompt"] as Map? ?? const {}).cast<String, Object?>();
    final String? responseText = r.completion?["response_text_at_completion"] as String?;
    requests.add({
      ..._requestSummary(r),
      "response_message_id": r.responseMessageId,
      "response_message_uuid": r.responseMessageId == null || sessionId == null
          ? null
          : sessionMessageUuid(sessionId, r.responseMessageId!),
      "duration_ms": r.completedAtMs == null ? null : r.completedAtMs! - r.createdAtMs,
      "flags": {
        "batch_size": r.payload["batch_size"],
        "multi_route": r.payload["multi_route"],
        "web_search": r.payload["web_search"],
        "remote_runtime": r.payload["remote_runtime"],
        "state_epoch": r.payload["state_epoch"],
      },
      "measurements": r.completion,
      "state_cache": stateCacheFacts(native, nullReason: _traceNullReason(r, traces)),
      ..._tokenProbeFields(r, probes[r.requestId]),
      "traces": [
        for (final TraceRecord t in traces)
          {
            "trace_id": t.traceId,
            "request_id": t.requestId,
            "session_id": t.sessionId,
            "segment_id": t.segmentId,
            "kind": t.kind,
            "captured_at": isoMs(t.capturedAtMs),
            "payload": t.payload,
            if (t.kind == kTraceKindNative && ctx.vocab != null && _traceOf(t) != null)
              "decoded": _decodeCheck(
                _traceOf(t)!,
                evaluated["exact"] == true ? evaluated["text"] as String? : null,
                responseText,
                ctx.vocab!,
              ),
          },
      ],
    });
  }
  return {
    ..._header("debug_trace", ctx),
    "session_id": sessionId,
    "session_null_reason": sessionId == null ? "this conversation has no recorded session" : null,
    "conversation_local_id": conv.conversationId,
    "segments": [for (final SegmentRecord s in data?.segments ?? const <SegmentRecord>[]) _segmentJson(s, ix)],
    "requests": requests,
    "excluded": [
      "the global runtime log and the state-cache tree are shared by every conversation and are not part of a session export; use Export debug panels for those",
    ],
  };
}

/// The evaluated-prompt records of a session: what was actually fed for each request.
Map<String, Object?> buildEvaluatedPromptsDocument(StoredConversation conv, SessionData? data, SessionExportContext ctx) {
  final _Index ix = _Index.build(conv, data, ctx);
  final String? sessionId = ix.sessionId;
  final List<Map<String, Object?>> records = [];
  for (final RequestRecord r in data?.requests ?? const <RequestRecord>[]) {
    final List<TraceRecord> traces = ix.tracesByRequest[r.requestId] ?? const [];
    NativeTokenTrace? native;
    for (final TraceRecord t in traces) {
      if (t.kind == kTraceKindNative) native = _traceOf(t) ?? native;
    }
    final Map<String, Object?> evaluated = (r.payload["evaluated_prompt"] as Map? ?? const {}).cast<String, Object?>();
    String? prefilled;
    String? prefilledNull = native == null ? _traceNullReason(r, traces) : "token IDs were not decoded (vocabulary unavailable)";
    if (native != null && ctx.vocab != null) {
      prefilled = ctx.vocab!.decode(native.prefillIds).text;
      prefilledNull = null;
    }
    records.add({
      "request_id": r.requestId,
      "session_id": r.sessionId,
      "segment_id": r.segmentId,
      "kind": r.kind.wire,
      "response_message_id": r.responseMessageId,
      "response_message_uuid": r.responseMessageId == null || sessionId == null
          ? null
          : sessionMessageUuid(sessionId, r.responseMessageId!),
      "created_at": isoMs(r.createdAtMs),
      "raw_prompt": r.payload["raw_prompt"],
      "model_input": r.payload["model_input"],
      "model_input_message_ids": r.payload["model_input_message_ids"],
      "sampling": r.payload["sampling"],
      "evaluated_prompt": evaluated,
      "state_cache": stateCacheFacts(native, nullReason: _traceNullReason(r, traces)),
      "prefilled_text": prefilled,
      "prefilled_text_null_reason": prefilledNull,
    });
  }
  final List<Map<String, Object?>> missing = [
    for (final Message m in ix.ordered)
      if (!m.isMine && (ix.requestsByMessage[m.id] ?? const []).isEmpty)
        {
          "local_id": m.id,
          "message_uuid": sessionId == null ? null : sessionMessageUuid(sessionId, m.id),
          "evaluated_prompt": null,
          "reason": _missingRequestReason(m, data),
        },
  ];
  return {
    ..._header("evaluated_prompts", ctx),
    "session_id": sessionId,
    "conversation_local_id": conv.conversationId,
    "records": records,
    "missing": missing,
  };
}

const JsonEncoder _pretty = JsonEncoder.withIndent("  ");

/// The session's token probe captures: only records of this session whose
/// request belongs to it, newest capture per request.
List<TokenProbeRecord> sessionTokenProbes(SessionData? data) {
  if (data == null) return const [];
  final String sid = data.session.sessionId;
  final Map<String, RequestRecord> requests = {
    for (final RequestRecord r in data.requests)
      if (r.sessionId == sid) r.requestId: r,
  };
  final Map<String, TokenProbeRecord> byRequest = {};
  for (final TokenProbeRecord p in data.tokenProbes) {
    final RequestRecord? r = requests[p.requestId];
    if (p.sessionId != sid || r == null || r.segmentId != p.segmentId) continue;
    byRequest[p.requestId] = p;
  }
  return byRequest.values.toList();
}

Map<String, Object?> _tokenProbeFields(RequestRecord r, TokenProbeRecord? p) {
  if (p != null) {
    try {
      return {
        "token_probe": tokenProbeSummary(p),
        "token_probe_null_reason": null,
        ..._residFields(p),
      };
    } on FormatException catch (e) {
      return {"token_probe": null, "token_probe_null_reason": "the stored capture could not be read: ${e.message}"};
    }
  }
  return {
    "token_probe": null,
    "token_probe_null_reason":
        r.completion?["token_probe_null_reason"] as String? ??
        "token probability capture was off for this request (or the request predates schema 1.1)",
  };
}

/// Residual capture summary (schema 1.2) of a request with a token probe.
Map<String, Object?> _residFields(TokenProbeRecord p) {
  final Uint8List? resid = p.resid;
  if (resid == null) {
    return {"resid_capture": null, "resid_capture_null_reason": "SAE residual capture was off for this request"};
  }
  try {
    final ResidCapture c = ResidCapture.parse(resid);
    return {
      "resid_capture": {
        ...c.summary(),
        "tensor_paths": [for (final TensorFile t in buildResidTensors(p, c)) t.path],
      },
      "resid_capture_null_reason": null,
    };
  } on FormatException catch (e) {
    return {"resid_capture": null, "resid_capture_null_reason": "the stored residual capture could not be read: ${e.message}"};
  }
}

/// Binary sidecars of a session (schema 1.1): token probe tensors under
/// `tensors/<request_id>/`. Unreadable captures are skipped.
List<TensorFile> buildSessionTensors(SessionData? data) {
  final List<TensorFile> out = [];
  for (final TokenProbeRecord p in sessionTokenProbes(data)) {
    try {
      out.addAll(buildTokenProbeTensors(p));
    } on FormatException {
      continue;
    }
    final Uint8List? resid = p.resid;
    if (resid == null) continue;
    try {
      out.addAll(buildResidTensors(p, ResidCapture.parse(resid)));
    } on FormatException {
      continue;
    }
  }
  return out;
}

/// The four files of one session, by file name, UTF-8 encoded.
Map<String, Uint8List> buildSessionFiles(StoredConversation conv, SessionData? data, SessionExportContext ctx) {
  final Map<String, Object?> doc = buildConversationDocument(conv, data, ctx);
  Uint8List enc(String s) => Uint8List.fromList(utf8.encode(s));
  return {
    kFileConversationJson: enc(_pretty.convert(doc)),
    kFileConversationMd: enc(buildConversationMarkdown(doc)),
    kFileDebugTrace: enc(_pretty.convert(buildDebugTraceDocument(conv, data, ctx))),
    kFileEvaluatedPrompts: enc(_pretty.convert(buildEvaluatedPromptsDocument(conv, data, ctx))),
  };
}

const Map<String, String> _roles = {
  kFileConversationJson: "conversation",
  kFileConversationMd: "conversation_markdown",
  kFileDebugTrace: "debug_trace",
  kFileEvaluatedPrompts: "evaluated_prompts",
};

const Map<String, String> _mediaTypes = {
  kFileConversationJson: "application/json",
  kFileConversationMd: "text/markdown",
  kFileDebugTrace: "application/json",
  kFileEvaluatedPrompts: "application/json",
};

/// One session inside a bundle.
final class BundleSession {
  final String? sessionId;
  final int conversationId;
  final String title;

  /// Folder inside the ZIP ("" for a single-session bundle).
  final String directory;
  final Map<String, Uint8List> files;

  /// Binary tensor sidecars (listed in `manifest.tensors`, not in `files`).
  final List<TensorFile> tensors;

  const BundleSession({
    required this.sessionId,
    required this.conversationId,
    required this.title,
    required this.directory,
    required this.files,
    this.tensors = const [],
  });
}

/// Fields every entry of `manifest.tensors` carries (schema 1.1 adds
/// `probe_id`, `columns`, `description` and more on token probe entries).
/// Tensors go in separate binary files, never in JSON.
const List<String> kTensorEntryFields = [
  "path",
  "session_id",
  "segment_id",
  "request_id",
  "capture_site",
  "dtype",
  "shape",
  "layout",
  "byte_order",
  "token_range",
  "bytes",
  "sha256",
];

Map<String, Object?> buildManifest({required List<BundleSession> sessions, required String bundleType, required SessionExportContext ctx}) {
  final List<Map<String, Object?>> files = [];
  for (final BundleSession s in sessions) {
    final List<String> names = s.files.keys.toList()..sort();
    for (final String name in names) {
      final Uint8List bytes = s.files[name]!;
      files.add({
        "path": s.directory.isEmpty ? name : "${s.directory}/$name",
        "role": _roles[name] ?? "other",
        "media_type": _mediaTypes[name] ?? "application/octet-stream",
        "session_id": s.sessionId,
        "bytes": bytes.length,
        "sha256": sha256Hex(bytes),
      });
    }
  }
  final List<Map<String, Object?>> tensors = [];
  for (final BundleSession s in sessions) {
    for (final TensorFile t in s.tensors) {
      tensors.add({
        "path": s.directory.isEmpty ? t.path : "${s.directory}/${t.path}",
        ...t.entry,
        "bytes": t.bytes.length,
        "sha256": sha256Hex(t.bytes),
      });
    }
  }
  return {
    ..._header("bundle_manifest", ctx),
    "bundle_type": bundleType,
    "sessions": [
      for (final BundleSession s in sessions)
        {"session_id": s.sessionId, "conversation_local_id": s.conversationId, "title": s.title, "directory": s.directory},
    ],
    "files": files,
    "tensors": tensors,
    "tensor_directory": kTensorDirectory,
    "tensor_entry_fields": kTensorEntryFields,
    "notes": [
      "manifest.json is not listed in files (it cannot hash itself).",
      "tensors lists binary sidecar files (dtype, shape, layout, byte_order, capture_site, sha256); JSON files never hold tensors.",
      "Token probe tensors (capture_site pre_sampler_logits_topk, post_sampler_topk, sampled_token_stats, evaluated_input_ids, generated_ids) live under tensors/<request_id>/ and are only present when token probability capture was on.",
      "Residual tensors (schema 1.2, capture_site l_out-<layer>: resid_l_out-<layer>.f16.bin and resid_tokens.i32.bin) sit next to them only when SAE residual capture was on.",
      "Every record carries its session_id and segment_id; nothing is merged across sessions.",
    ],
  };
}

/// (d)/(e) ZIP of one or more sessions plus manifest.json.
Uint8List buildBundleZip({required List<BundleSession> sessions, required String bundleType, required SessionExportContext ctx}) {
  final Archive archive = Archive();
  for (final BundleSession s in sessions) {
    final List<String> names = s.files.keys.toList()..sort();
    for (final String name in names) {
      archive.addFile(ArchiveFile.bytes(s.directory.isEmpty ? name : "${s.directory}/$name", s.files[name]!));
    }
    for (final TensorFile t in s.tensors) {
      archive.addFile(ArchiveFile.bytes(s.directory.isEmpty ? t.path : "${s.directory}/${t.path}", t.bytes));
    }
  }
  final Map<String, Object?> manifest = buildManifest(sessions: sessions, bundleType: bundleType, ctx: ctx);
  archive.addFile(ArchiveFile.bytes(kFileManifest, utf8.encode(_pretty.convert(manifest))));
  return ZipEncoder().encodeBytes(archive);
}

/// Request payload stored at send time (see docs/SESSION_EXPORT_SCHEMA.md § request).
Map<String, Object?> buildRequestPayload({
  required List<String>? modelInput,
  required List<int?>? modelInputMessageIds,
  required String rawPrompt,
  required Map<String, Object?> sampling,
  required ModelIdentity model,
  required int batchSize,
  required bool multiRoute,
  required bool webSearch,
  required bool remoteRuntime,
  required int stateEpoch,
  required String appBuild,
}) {
  return {
    "model_input": modelInput,
    "model_input_message_ids": modelInputMessageIds,
    "raw_prompt": rawPrompt,
    "sampling": sampling,
    "model": model.toJson(),
    "evaluated_prompt": buildEvaluatedPrompt(
      rawPrompt: rawPrompt,
      modelInput: modelInput,
      modelPath: model.path ?? model.fileName,
      remoteRuntime: remoteRuntime,
      multiRoute: multiRoute,
      batchSize: batchSize,
    ),
    "batch_size": batchSize,
    "multi_route": multiRoute,
    "web_search": webSearch,
    "remote_runtime": remoteRuntime,
    "state_epoch": stateEpoch,
    "app_build": appBuild,
  };
}
