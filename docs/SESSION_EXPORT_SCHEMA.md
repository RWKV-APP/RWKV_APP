# Session export schema — `glitter.session/1.0`

Session recording and research exports for RWKV Glitter. Written so a separate research app (Nursery) can import a bundle without guessing. Everything here is **optional and local**: recording can be turned off, nothing is uploaded, and exports only leave the device when you share or save them.

- Schema name: `glitter.session`
- Schema version: `1.0` (string, `MAJOR.MINOR`)
- Every JSON document starts with `schema`, `schema_version`, `kind`, `exported_at`, `app`.

## 1. How the app works (what this builds on)

| Area | Where | What matters here |
| --- | --- | --- |
| Conversations | `lib/db/db.dart` (`rwkv_db.sqlite`, drift schema **8**, unchanged) | Table `conv` (key `created_at_u_s`, microseconds; `data` = message tree JSON) and `msg` (key `id` = creation time in ms). Edits and regenerations add new messages on new branches; the tree's `latest` links give the active path. |
| Send flow | `lib/store/chat_input_send.dart` `send()` | Every turn re-sends the full history (`List<String>`, even = user, odd = assistant) to `P.rwkvGeneration.sendMessages`. |
| Prompt assembly | native `Runtime::apply_chat_template`; for `Logi-*.gguf`, `glitter::logi_template` (`tools/logi/logi_chat.h`), mirrored in `lib/func/journal/logi_template.dart` and pinned by SHA-256 in `test/journal/logi_template_test.dart` | The System Prompt (sent with `SetPrompt`) is prepended for Logi only when it starts with `System:`. |
| State cache | native `match_and_load_state` | Reuses the longest cached state whose token prefix is identical, prefills the rest. The cache is **shared by all conversations** and is cleared by New chat / model load. |
| Token trace | `tools/logi/runtime.patch` (PR #1), shown in the State panel | For Logi models the runtime keeps the last two completed single-chat requests: cached prefix IDs, evaluated prefill IDs (per checkpoint chunk), evaluated decode IDs, last sampled ID. |
| Global runtime history | `P.rwkvDebug.rawRuntimeLog` / `rawStateInfo`, *Export debug panels* | One log for the whole app run, mixed across conversations. **Not** used by session exports. |
| Journal | `lib/db/journal_db.dart` (`glitter_journal.sqlite`), `docs/LEARNING_JOURNAL.md` | Unchanged. Session exports reuse its model-hash cache (SHA-256 by path + size + mtime, computed in a background isolate). |

## 2. Storage

Session data lives in its own SQLite file, `glitter_sessions.sqlite` (schema v1), next to the chat database. The chat database stays at version 8 and the journal is untouched (`test/session/session_db_isolation_test.dart`). Future changes must be additive (new tables or nullable columns in a new `_migrateTo<N>` step).

| Table | Key | Holds |
| --- | --- | --- |
| `session_meta` | `key` | `recording_enabled` |
| `session` | `conversation_id` (unique `session_id`) | One row per conversation |
| `segment` | `segment_id` (unique `session_id, ordinal`) | Model segments |
| `request` | `request_id` | One row per inference request |
| `trace` | `trace_id` | Debug measurements per request (native token trace) |

Deleting a conversation deletes its session rows.

## 3. Identity

- **Session**: one per conversation. `session_id` is a random UUID (v4) created the first time the conversation sends a request (or is first exported) and persisted, so it never changes. `conversation.local_id` is the chat database key.
- **Segment**: a run of requests in one session on the same model file. A new segment (own UUID v4, `ordinal` 1, 2, …) starts whenever the model changes; switching back to an earlier model starts another new segment. "Same model" means same path + size + mtime (local files) or same name (remote runtime). The ended segment gets `ended_at` = its last activity and `end_reason: "model_changed"`. An open segment has `ended_at: null` with `ended_at_null_reason`.
  - System prompt and sampling changes do **not** split a segment. The segment stores the values at its start; every request stores its own; `config_varies_within_segment` is true when any request differs from the start.
- **Request**: UUID v4. `kind` is `response`, `continuation` (a paused reply resumed) or `cache_warmup_prefill` (the app's silent max-length-0 prefill after each reply).
- **Message**: `local_id` (creation time, ms) plus `message_uuid` = UUID v5 of `"message:<local_id>"` in the namespace `session_id`.
- Every request, trace and assistant message carries `session_id` and `segment_id`. Records of another session are never included, even when mistakenly passed to the exporter (`test/session/session_service_test.dart`).

## 4. Files

A session export produces these documents; the bundle ZIP holds all of them plus `manifest.json`.

| File | `kind` | Content |
| --- | --- | --- |
| `conversation.json` | `conversation` | Session, conversation, segments, active path, every stored message |
| `conversation.md` | — | Human-readable transcript of the active path, rendered from `conversation.json` |
| `debug_trace.json` | `debug_trace` | Every request of the session with measurements, state-cache facts and traces |
| `evaluated_prompts.json` | `evaluated_prompts` | What was actually fed for each request, plus messages that have none |
| `manifest.json` | `bundle_manifest` | File list with SHA-256, app version, reserved tensor slot |

Single exports from the sheet are named `glitter-session-<first 8 of session id>-<local time>.md|.json|.debug-trace.json|.zip`. *All sessions* is a separate ZIP (`glitter-all-sessions-<time>.zip`) with one folder per session: `sessions/<session_id>/<file>`.

### 4.1 `conversation.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.0", "kind": "conversation",
  "exported_at": "2026-12-04T12:00:00.000Z",
  "app": {"name": "RWKV Glitter", "application_id": "com.ruya.rwkvglitter", "version": "4.9.3", "build_number": "1013", "platform": "android"},
  "session": {"session_id": "…", "created_at": "…", "created_by": "request|export", "first_app_build": "1013"},
  "session_null_reason": null,
  "conversation": {"local_id": 1764817800000000, "title": "…", "space": "chat|learning",
                   "created_at": "…", "updated_at": "…", "message_count": 5, "active_path_length": 4},
  "segments": [ /* see 4.4 */ ],
  "active_path": [1764817800001, 1764817800002, 1764817800010, 1764817800011],
  "messages": [
    {
      "order": 0, "local_id": 1764817800001, "message_uuid": "…", "parent_local_id": null,
      "role": "user", "type": "text",
      "content": "Hi Logi!", "content_stored": "Hi Logi!<separator><footer>", "hidden_tail": null,
      "batch_slots": null, "batch_slot_labels": null,
      "created_at": "…", "created_at_ms": 1764817800001,
      "created_at_source": "message_local_id (epoch milliseconds when the message was created)",
      "completed_at": null,
      "on_active_path": true, "active_path_position": 0, "sibling_count": 1, "sibling_index": 0,
      "model_name": null, "running_mode": null, "decode_params_raw": null, "paused": false,
      "prefill_speed": null, "decode_speed": null, "message_tokens_count": null, "conversation_tokens_count": null,
      "image_url": null,
      "session_id": "…", "segment_id": null, "request_id": null, "requests": [],
      "request_null_reason": "user messages are inputs, not inference requests; see consumed_by_request_ids",
      "consumed_by_request_ids": ["…"]
    }
  ]
}
```

- `messages` are the **stored** rows of the conversation's tree, in tree order (parents before children, siblings in creation order), read from the chat database at export time — never rebuilt from logs.
- `content` is what the user typed (user) or the stored reply (assistant). `content_stored` is the raw stored value: user messages carry a hidden separator plus the thinking-mode footer (`hidden_tail`); Logi replies keep `\u0017`.
- `on_active_path` / `active_path_position` mark the branch shown in the app; other branches (edits, regenerations) are included with `on_active_path: false`.
- `completed_at` comes from the request record; it is null for user messages, for replies without a request, and for requests that never completed.
- For assistant messages, `requests` lists every request that targeted the message (a paused then resumed reply has two). `request_id` / `segment_id` are the newest. When there is none, `request_null_reason` says why:
  - `no session was recorded for this conversation …`
  - `generated before session recording started for this conversation (older app build)` (message created before the session row)
  - `no request record: written or edited by hand, produced by another tool, or recording was off`

### 4.2 `debug_trace.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.0", "kind": "debug_trace",
  "session_id": "…", "conversation_local_id": 1764817800000000,
  "segments": [ … ],
  "requests": [
    {
      "request_id": "…", "session_id": "…", "segment_id": "…", "kind": "response", "status": "completed",
      "created_at": "…", "completed_at": "…", "completed_at_null_reason": null, "duration_ms": 1830,
      "response_message_id": 1764817800002, "response_message_uuid": "…",
      "flags": {"batch_size": 1, "multi_route": false, "web_search": false, "remote_runtime": false, "state_epoch": 3},
      "measurements": {"response_text_at_completion": "…", "response_chars": 17,
                       "prefill_speed_tokens_per_s": 210.5, "decode_speed_tokens_per_s": 38.2,
                       "peak_decode_speed_tokens_per_s": 41.0, "state_epoch_at_completion": 3,
                       "native_trace_null_reason": null},
      "state_cache": {"reused": true, "prefix_token_count": 31, "prefill_token_count": 9,
                      "source": "native_token_trace", "null_reason": null},
      "traces": [
        {"trace_id": "…", "request_id": "…", "session_id": "…", "segment_id": "…",
         "kind": "native_token_trace", "captured_at": "…",
         "payload": {"cached_prefix_ids": [..], "prefill_chunks": [[..]], "decode_ids": [..], "last_sampled_id": 23,
                     "cached_prefix_token_count": 31, "prefill_token_count": 9, "decode_token_count": 7, "raw": "…"},
         "decoded": {"tokenizer": "rwkv_vocab_v20230424", "cached_prefix_text": "…", "prefilled_text": "…",
                     "decoded_response_text": "…", "unknown_ids": [],
                     "input_matches_evaluated_prompt": true, "input_matches_null_reason": null,
                     "response_text_at_completion_matches": true}}
      ]
    }
  ],
  "excluded": ["the global runtime log and the state-cache tree are shared by every conversation …"]
}
```

- `status`: `sent` (no completion seen: still running, failed, or the app closed), `completed`, `paused`, `finalized_after_interrupt`.
- `state_epoch`: how many times the native cache had been cleared in this app run (shared with the journal).
- Speeds are tokens per second as reported by the runtime at completion (the same values stored on the message).
- `state_cache.reused` is true when the request started from a cached prefix. It is null (with `null_reason`) when there is no native trace: non-Logi models, batch or multi-route requests, a remote runtime, requests that did not complete, or a trace that had not changed since the previous capture.
- The cached prefix may have been computed during another conversation; it is equivalent by construction (identical token prefix).
- `decoded` is present when the app could load its tokenizer vocabulary. `input_matches_evaluated_prompt` compares the decoded cached + prefilled IDs with `evaluated_prompt.text` byte for byte: a `false` here is a real discrepancy worth investigating.

### 4.3 `evaluated_prompts.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.0", "kind": "evaluated_prompts",
  "session_id": "…", "conversation_local_id": 1764817800000000,
  "records": [
    {
      "request_id": "…", "session_id": "…", "segment_id": "…", "kind": "response",
      "response_message_id": 1764817800002, "response_message_uuid": "…", "created_at": "…",
      "raw_prompt": "System: …\n\n",
      "model_input": ["Hi Logi!"],
      "model_input_message_ids": [1764817800001],
      "sampling": {"preset": "fixed", "temperature": 1.0, "top_p": 0.3, "top_k": 0, "…": "…"},
      "evaluated_prompt": {
        "template_id": "logi_template", "exact": true, "exact_reason": "…",
        "text": "System: …\n\nUser: Hi Logi!\n\nAssistant:",
        "text_null_reason": null, "system_applied": "System: …\n\n", "system_dropped": null,
        "add_generation_prompt": true, "batch_size": 1
      },
      "state_cache": {"reused": false, "prefix_token_count": 0, "prefill_token_count": 14, "source": "native_token_trace", "null_reason": null},
      "prefilled_text": "System: …\n\nUser: Hi Logi!\n\nAssistant:",
      "prefilled_text_null_reason": null
    }
  ],
  "missing": [
    {"local_id": 1764800000002, "message_uuid": "…", "evaluated_prompt": null,
     "reason": "generated before session recording started for this conversation (older app build)"}
  ]
}
```

- `model_input` is exactly the list of turns the app sent to the runtime (after web-search injection and thinking footers), **separate** from the visible messages. `model_input_message_ids` maps each turn to its message, or null when they could not be matched one-to-one.
- `raw_prompt` is the string the app last sent with `SetPrompt` (`<EOD>` when there is no System Prompt).
- `evaluated_prompt.text` is the full text the runtime tokenized, template tokens included. It is exact for `Logi-*.gguf` single-route requests. It is null with `text_null_reason` for other models (their upstream template is model-specific and not mirrored in Dart) and for a remote runtime. Multi-route (response style) requests have `exact: false`: each route sent its own variant of the base history.
- `prefilled_text` is the part that was actually prefilled for this request (everything after the reused cache prefix), decoded from the native trace.
- `missing` lists assistant messages without any request record and why.

### 4.4 Segments (in `conversation.json` and `debug_trace.json`)

```json
{
  "segment_id": "…", "session_id": "…", "ordinal": 1,
  "model": {"name": "…", "file_name": "Logi-….gguf", "path": "…", "size": 123, "mtime_ms": 456,
            "backend": "llamacpp", "quantization": null, "catalog_sha256": null, "remote": false,
            "sha256": "…", "sha256_status": "computed"},
  "system_prompt": "System: …\n\n", "sampling": {…}, "config_varies_within_segment": false,
  "started_at": "…", "last_activity_at": "…", "ended_at": "…", "end_reason": "model_changed",
  "ended_at_null_reason": null, "request_count": 4
}
```

`sha256_status`: `computed`, `computing` (started by this export; export again later), `not_computed_yet`, `unavailable_no_file_stamp` (file moved or changed since), `not_applicable_remote`. Hashes are started in the background when a segment begins, using the journal's cache (path + size + mtime).

### 4.5 `manifest.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.0", "kind": "bundle_manifest",
  "exported_at": "…", "app": {…},
  "bundle_type": "session|all_sessions",
  "sessions": [{"session_id": "…", "conversation_local_id": 1764817800000000, "title": "…", "directory": ""}],
  "files": [
    {"path": "conversation.json", "role": "conversation", "media_type": "application/json",
     "session_id": "…", "bytes": 4210, "sha256": "…"}
  ],
  "tensors": [],
  "tensor_directory": "tensors/",
  "tensor_entry_fields": ["path", "session_id", "segment_id", "request_id", "capture_site", "dtype", "shape",
                          "layout", "byte_order", "token_range", "bytes", "sha256"],
  "notes": ["manifest.json is not listed in files (it cannot hash itself).", "…"]
}
```

`role` is one of `conversation`, `conversation_markdown`, `debug_trace`, `evaluated_prompts`. `sha256` is of the exact bytes in the ZIP. All text files are UTF-8; control characters are JSON escapes.

## 5. Reserved: tensors (future)

Large tensors (states, activations, logits) will **never** be inlined in JSON. A later version will write them as separate binary files under `tensors/` and list each in `manifest.tensors` with the fields in `tensor_entry_fields`:

| Field | Meaning |
| --- | --- |
| `path` | e.g. `tensors/<request_id>/state_layer03.bin` |
| `session_id`, `segment_id`, `request_id` | Which request it belongs to (never mixed) |
| `capture_site` | Where it was captured, e.g. `state_after_prefill`, `logits_at_step` |
| `dtype` | `f32`, `f16`, `bf16`, `i32`, … |
| `shape` | e.g. `[24, 64, 64]` |
| `layout` | `row_major` (C order) unless stated |
| `byte_order` | `little` |
| `token_range` | `[start, end)` token positions covered |
| `bytes`, `sha256` | Size and hash of the file |

Importers must accept an empty `tensors` array and ignore unknown fields.

## 6. Versioning

- Additive changes (new optional fields, new `kind`s, new `sha256_status` values) bump the minor version (`1.1`). Readers of `1.x` must ignore unknown fields.
- Removing or changing the meaning of a field bumps the major version (`2.0`).
- `null` always comes with a sibling `*_null_reason` (or `null_reason`) when the absence has a cause the app knows.

## 7. Using it in the app

Chat page → ⋮ menu → *Session export*, or the archive button in the State panel. The sheet shows the current session ID (tap to copy), the number of segments and recorded requests, the *Record sessions on this device* switch, and *Share* / *Save to folder* (Android share sheet or the system folder picker). Exports: conversation as Markdown, as JSON, this session's debug trace, the research bundle (ZIP), and, separately, all sessions (ZIP). Exports are refused (with a short note) while a reply is still generating.

## 8. Known limitations

- **Not tested on a device.** Verified with unit tests and a CI build only.
- Replies from before this release have no request, evaluated prompt, segment, completion time or trace; they are listed with reasons.
- The native token trace exists only for `Logi-*.gguf` models and single-chat requests. It is read from the runtime right after each reply. A trace identical to the previous capture is dropped and marked; in the unlikely case that another traced request finished before the read, the decode check (`input_matches_evaluated_prompt: false`) exposes the mismatch.
- `evaluated_prompt.text` is null for non-Logi models.
- The System Prompt in a record is the one the app last sent with SetPrompt (same caveat as the journal).
- Message `created_at` comes from the message ID (its creation time); the app stores no separate edit time.
- The ⋮ menu is only shown to users above the basic user level (same as the State panel); the State panel button is the other way in.
- Strings are English only.
- Session data is not part of the app's *Export data* backup.

## 9. Tests

`flutter test test/session` (run by the Glitter APK workflow):

- `session_service_test.dart`: session ID stability and persistence across database restarts; segment split on model change (including switching back and file replacement); settings changes flagged, not split; interleaved conversations never leak into each other's exports; deletion forgets only that session; completion picks the newest request.
- `session_export_test.dart`: JSON and Markdown exports match the stored messages (speaker, order, timestamps, branches) from a real schema-8 chat database; bundle ZIP manifest bytes and SHA-256 match every file; all-sessions bundle keeps sessions in separate folders; old-data null handling; Logi evaluated prompt text and non-Logi null reasons.
- `native_trace_test.dart`: the runtime vocabulary parses completely; native token trace parsing; decoded IDs match the evaluated prompt.
- `session_db_isolation_test.dart`: chat database stays at schema 8 with its rows; journal untouched.
