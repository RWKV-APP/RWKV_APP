# Session export schema — `glitter.session/1.2`

Session recording and research exports for RWKV Glitter. Written so a separate research app (Nursery) can import a bundle without guessing. Everything here is **optional and local**: recording can be turned off, nothing is uploaded, and exports only leave the device when you share or save them.

- Schema name: `glitter.session`
- Schema version: `1.2` (string, `MAJOR.MINOR`). 1.1 added token probability captures (§5) as binary sidecars in `manifest.tensors`, plus `token_probe` / `token_probe_null_reason` on each request in `debug_trace.json`. 1.2 adds the layer residual capture for the SAE feature viewer (§5.5): two more sidecars per captured request (`capture_site` `l_out-<layer>`) and `resid_capture` / `resid_capture_null_reason` next to `token_probe`. Nothing from 1.0 or 1.1 changed meaning; older readers can ignore the additions.
- Every JSON document starts with `schema`, `schema_version`, `kind`, `exported_at`, `app`.

## 1. How the app works (what this builds on)

| Area | Where | What matters here |
| --- | --- | --- |
| Conversations | `lib/db/db.dart` (`rwkv_db.sqlite`, drift schema **8**, unchanged) | Table `conv` (key `created_at_u_s`, microseconds; `data` = message tree JSON) and `msg` (key `id` = creation time in ms). Edits and regenerations add new messages on new branches; the tree's `latest` links give the active path. |
| Send flow | `lib/store/chat_input_send.dart` `send()` | Every turn re-sends the full history (`List<String>`, even = user, odd = assistant) to `P.rwkvGeneration.sendMessages`. |
| Prompt assembly | native `Runtime::apply_chat_template`; for `Logi-*.gguf`, `glitter::logi_template` (`tools/logi/logi_chat.h`), mirrored in `lib/func/journal/logi_template.dart` and pinned by SHA-256 in `test/journal/logi_template_test.dart` | The System Prompt (sent with `SetPrompt`) is prepended for Logi only when it starts with `System:`. |
| State cache | native `match_and_load_state` | Reuses the longest cached state whose token prefix is identical, prefills the rest. The cache is **shared by all conversations** and is cleared by New chat / model load. |
| Token trace | `tools/logi/runtime.patch` (PR #1), shown in the State panel | For Logi models the runtime keeps the last two completed single-chat requests: cached prefix IDs, evaluated prefill IDs (per checkpoint chunk), evaluated decode IDs, last sampled ID. |
| Token probability inspector (1.1) | `tools/logi/glitter_probe.h` + `runtime.patch` hooks in `Runtime::chat`; `lib/func/session/token_probe*.dart` | Off by default. When on, each decode step of a single-chat request records the raw logits' statistics (copied before penalties and sampling) and the distribution the sampler actually drew from. Read-only: sampling results are identical with it on or off. |
| SAE feature viewer (1.2) | `glitter_probe.h` residual copy via llama.cpp `cb_eval`; `lib/func/session/sae_capture.dart`, `lib/func/interp/*`, `lib/store/interp.dart`, `lib/widgets/interp/*` | Off by default. When on (with token probabilities), the runtime copies the residual stream after one block (`l_out-6` for the shipped artifact) for every token it evaluates. A pure copy: the callback reads the node after it is computed and never writes to it. Imported `.giart` SAEs turn the rows into per-token features on the phone. |
| Global runtime history | `P.rwkvDebug.rawRuntimeLog` / `rawStateInfo`, *Export debug panels* | One log for the whole app run, mixed across conversations. **Not** used by session exports. |
| Journal | `lib/db/journal_db.dart` (`glitter_journal.sqlite`), `docs/LEARNING_JOURNAL.md` | Unchanged. Session exports reuse its model-hash cache (SHA-256 by path + size + mtime, computed in a background isolate). |

## 2. Storage

Session data lives in its own SQLite file, `glitter_sessions.sqlite` (schema v3; v1 → v2 only adds the `token_probe` table, v2 → v3 only adds the nullable `token_probe.resid` column), next to the chat database. The chat database stays at version 8 and the journal is untouched (`test/session/session_db_isolation_test.dart`). Future changes must be additive (new tables or nullable columns in a new `_migrateTo<N>` step).

| Table | Key | Holds |
| --- | --- | --- |
| `session_meta` | `key` | `recording_enabled` |
| `session` | `conversation_id` (unique `session_id`) | One row per conversation |
| `segment` | `segment_id` (unique `session_id, ordinal`) | Model segments |
| `request` | `request_id` | One row per inference request |
| `trace` | `trace_id` | Debug measurements per request (native token trace) |
| `token_probe` | `probe_id` | Token probability capture per request (binary blob, format in §5.2), with its `request_id`, `session_id`, `segment_id`, response message ID and app-side checks |

Deleting a conversation deletes its session rows.

## 3. Identity

- **Session**: one per conversation. `session_id` is a random UUID (v4) created the first time the conversation sends a request (or is first exported) and persisted, so it never changes. `conversation.local_id` is the chat database key.
- **Segment**: a run of requests in one session on the same model file. A new segment (own UUID v4, `ordinal` 1, 2, …) starts whenever the model changes; switching back to an earlier model starts another new segment. "Same model" means same path + size + mtime (local files) or same name (remote runtime). The ended segment gets `ended_at` = its last activity and `end_reason: "model_changed"`. An open segment has `ended_at: null` with `ended_at_null_reason`.
  - System prompt and sampling changes do **not** split a segment. The segment stores the values at its start; every request stores its own; `config_varies_within_segment` is true when any request differs from the start.
- **Request**: UUID v4. `kind` is `response`, `continuation` (a paused reply resumed) or `cache_warmup_prefill` (the app's silent max-length-0 prefill after each reply).
- **Message**: `local_id` (creation time, ms) plus `message_uuid` = UUID v5 of `"message:<local_id>"` in the namespace `session_id`.
- Every request, trace, token probe and assistant message carries `session_id` and `segment_id`. Records of another session are never included, even when mistakenly passed to the exporter (`test/session/session_service_test.dart`).

## 4. Files

A session export produces these documents; the bundle ZIP holds all of them plus `manifest.json`.

| File | `kind` | Content |
| --- | --- | --- |
| `conversation.json` | `conversation` | Session, conversation, segments, active path, every stored message |
| `conversation.md` | — | Human-readable transcript of the active path, rendered from `conversation.json` |
| `debug_trace.json` | `debug_trace` | Every request of the session with measurements, state-cache facts and traces |
| `evaluated_prompts.json` | `evaluated_prompts` | What was actually fed for each request, plus messages that have none |
| `manifest.json` | `bundle_manifest` | File list with SHA-256, app version, tensor sidecars (1.1) |
| `tensors/<request_id>/*.bin` | — | Token probe sidecars (1.1) and residual sidecars (1.2), only for requests captured with those switches on; listed in `manifest.tensors`, not in `files` |

Single exports from the sheet are named `glitter-session-<first 8 of session id>-<local time>.md|.json|.debug-trace.json|.zip`. *All sessions* is a separate ZIP (`glitter-all-sessions-<time>.zip`) with one folder per session: `sessions/<session_id>/<file>`.

### 4.1 `conversation.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.2", "kind": "conversation",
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
  "schema": "glitter.session", "schema_version": "1.2", "kind": "debug_trace",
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
                       "native_trace_null_reason": null, "token_probe_null_reason": null},
      "token_probe": {"probe_id": "…", "request_id": "…", "session_id": "…", "segment_id": "…",
                      "captured_at_ms": 1764817801900, "status": "completed", "top_k": 20, "steps": 8,
                      "emitted_tokens": 7, "input_tokens": 40, "cached_prefix_tokens": 31, "truncated": false,
                      "sampler": {"temperature": 1.0, "temperature_used": 1.0, "top_k": 0, "top_p": 0.3,
                                  "presence_penalty": 0.0, "frequency_penalty": 0.0, "penalty_decay": 0.996,
                                  "penalties_active": false},
                      "meta": {"native_seq": 12, "native_seq_at_send": 11, "native_latest_seq_at_read": 12,
                               "response_text_match": true, "response_text_match_null_reason": null,
                               "generated_ids_match_native_trace": true, "generated_ids_match_null_reason": null},
                      "tensor_paths": ["tensors/<request_id>/input_ids.i32.bin", "…"]},
      "token_probe_null_reason": null,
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
- `token_probe` (1.1) summarises the request's token probability capture; `tensor_paths` are relative to the session's directory in the bundle. When it is null, `token_probe_null_reason` says why (capture off, remote runtime, batch or multi-route request, the runtime had no finished capture, or the request predates 1.1).
- `resid_capture` (1.2) summarises the request's residual capture (`site`, `layer`, `dim`, `rows`, `announced_tokens`, `flags`, `aligned`, `tensor_paths`). When it is null, `resid_capture_null_reason` says why (SAE residual capture was off, or the stored blob could not be read). It is only present on requests that have a `token_probe`.
- `decoded` is present when the app could load its tokenizer vocabulary. `input_matches_evaluated_prompt` compares the decoded cached + prefilled IDs with `evaluated_prompt.text` byte for byte: a `false` here is a real discrepancy worth investigating.

### 4.3 `evaluated_prompts.json`

```json
{
  "schema": "glitter.session", "schema_version": "1.2", "kind": "evaluated_prompts",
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
  "schema": "glitter.session", "schema_version": "1.2", "kind": "bundle_manifest",
  "exported_at": "…", "app": {…},
  "bundle_type": "session|all_sessions",
  "sessions": [{"session_id": "…", "conversation_local_id": 1764817800000000, "title": "…", "directory": ""}],
  "files": [
    {"path": "conversation.json", "role": "conversation", "media_type": "application/json",
     "session_id": "…", "bytes": 4210, "sha256": "…"}
  ],
  "tensors": [
    {"path": "tensors/<request_id>/pre_sampler_topk_probs.f16.bin", "session_id": "…", "segment_id": "…",
     "request_id": "…", "probe_id": "…", "capture_site": "pre_sampler_logits_topk", "dtype": "f16",
     "shape": [8, 20], "layout": "row_major", "byte_order": "little", "token_range": [0, 8],
     "description": "…", "bytes": 320, "sha256": "…"}
  ],
  "tensor_directory": "tensors/",
  "tensor_entry_fields": ["path", "session_id", "segment_id", "request_id", "capture_site", "dtype", "shape",
                          "layout", "byte_order", "token_range", "bytes", "sha256"],
  "notes": ["manifest.json is not listed in files (it cannot hash itself).", "…"]
}
```

`role` is one of `conversation`, `conversation_markdown`, `debug_trace`, `evaluated_prompts`. `sha256` is of the exact bytes in the ZIP. All text files are UTF-8; control characters are JSON escapes.

## 5. Tensors

Large tensors (states, activations, logits) are **never** inlined in JSON. They are separate binary files under `tensors/`, each listed in `manifest.tensors` with the fields in `tensor_entry_fields`:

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

Importers must accept an empty `tensors` array and ignore unknown fields. Entries may carry extra fields (`probe_id`, `columns`, `flag_bits`, `cached_prefix_tokens`, `description`).

### 5.1 Token probability sidecars (1.1)

Written for each request captured with *Capture token probabilities* on. One row per **decode step** (every token the sampler picked, including a final stop or end token that is not shown in the reply; see the `emitted` flag). K = the "alternatives kept per token" setting (default 20, max 64). All little-endian, row-major.

| File | `capture_site` | dtype | shape | Content |
| --- | --- | --- | --- | --- |
| `input_ids.i32.bin` | `evaluated_input_ids` | i32 | `[n_input]` | Full tokenized input of the request. The first `cached_prefix_tokens` (entry field) came from the state cache; the rest were prefilled. |
| `generated_ids.i32.bin` | `generated_ids` | i32 | `[n_generated]` | The runtime's generated IDs (`response_ids_raw`). A sampled end token 0 appears as the EOS token the runtime then evaluated. |
| `step_ints.i32.bin` | `sampled_token_stats` | i32 | `[n_steps, 5]` | Columns `token_id, flags, raw_rank, post_rank, nucleus_size`. Ranks are 1-based (1 + number of tokens with a strictly higher value, so ties share a rank). `post_rank` −1 = outside the sampling distribution. `nucleus_size` = tokens with non-zero sampling probability. |
| `step_stats.f32.bin` | `sampled_token_stats` | f32 | `[n_steps, 6]` | Columns `raw_prob, sampled_prob, raw_entropy_nats, post_entropy_nats, raw_logit, post_logit`. NaN = not observed. |
| `pre_sampler_topk_ids.i32.bin` | `pre_sampler_logits_topk` | i32 | `[n_steps, K]` | Top-K IDs of the raw model logits, by probability desc (ties by ID asc); −1 = padding. |
| `pre_sampler_topk_probs.f16.bin` | `pre_sampler_logits_topk` | f16 | `[n_steps, K]` | Softmax over the **full vocabulary** of the raw logits at those IDs. |
| `post_sampler_topk_ids.i32.bin` | `post_sampler_topk` | i32 | `[n_steps, K]` | Top-K IDs of the sampling distribution; −1 = padding (when fewer than K tokens were kept). |
| `post_sampler_topk_probs.f16.bin` | `post_sampler_topk` | f16 | `[n_steps, K]` | Sampling probabilities at those IDs. |

Definitions:

- **Raw** (`raw_*`, `pre_sampler_logits_topk`): `softmax(logits)` of the logits the model produced for this step, copied in `Runtime::chat` **before** `apply_penalties`, the thinking-tag / language masks and sampling. Temperature is not applied. Entropy in nats over the whole vocabulary. Computed in double precision on the device.
- **Sampling-adjusted** (`sampled_prob`, `post_*`, `post_sampler_topk`): the distribution `NucleusSampler::sample` drew from, rebuilt from the logits it read (after presence/frequency penalties and masks): temperature clamped to [0.1, 5], the top-k logits (k ≤ 0 = whole vocabulary), softmax with temperature, cut where the cumulative probability first reaches top-p, renormalised over the kept tokens. Greedy settings (top-k 1 or top-p ≈ 0) give probability 1 to the argmax. The native test (`tools/logi/test_probe.cpp`) feeds the same random draws to the pinned sampler and checks that this rebuilt distribution predicts its pick exactly (1,800 cases).
- `post_logit` − `raw_logit` is the penalty or mask applied to the picked token.
- Step flags (`step_ints` column 2; also as `flag_bits` in the entry): 1 `emitted` (became part of the reply), 2 `stop_token` (completed a stop sequence, not shown), 4 `end_token` (token 0), 8 `greedy`, 16 `device_path` (picked by a device sampler; nothing observed, stats NaN; not used by the llama.cpp CPU backend), 32 `masked` (thinking-tag / language masks were active, first three steps), 64 `not_in_nucleus` (would mean the rebuilt distribution disagrees with the sampler; should never be set), 128 `stop_signal` (user stop arrived after this token was sampled; discarded).
- f16 top-K probabilities keep about 3 significant digits; the picked token's own probabilities are f32 in `step_stats`.

### 5.2 Native capture blob

`glitter_sessions.sqlite` → `token_probe.blob` stores the runtime's record verbatim (`glitter::probe::serialize`, mirrored by `TokenProbeCapture.parse`). Little-endian:

- Header, 88 bytes: `u32 magic 0x42525047 ("GPRB")`, `u32 version (1)`, `u64 seq`, `i32 status (0 in progress, 1 completed, 2 stopped, 3 aborted)`, `i32 K`, `i64 started_ms`, `i64 finished_ms`, `i32 vocab`, `i32 n_input`, `i32 n_cached`, `i32 n_generated`, `i32 n_steps`, `u32 flags (1 penalties active, 2 truncated)`, `f32 temperature`, `i32 top_k`, `f32 top_p`, `f32 presence`, `f32 frequency`, `f32 decay`.
- `i32 input_ids[n_input]`, `i32 generated_ids[n_generated]`.
- `n_steps` × (44 + 16K bytes): `i32 token, u32 flags, i32 raw_rank, i32 post_rank, i32 nucleus_size, f32 raw_logit, post_logit, raw_prob, sampled_prob, raw_entropy, post_entropy, i32 raw_ids[K], f32 raw_probs[K], i32 post_ids[K], f32 post_probs[K]`.

Exports never contain the blob itself, only the sidecars above. `test/session/fixtures/token_probe_golden.bin` is a blob written by the native code; both the native and the Dart tests check it.

### 5.3 How capture works (and what it costs)

- Switch: *Session export* sheet → *Capture token probabilities* (needs *Record sessions on this device*). Off by default. While off the app never calls the native inspector, and the runtime pays one relaxed atomic read per request.
- Native side: a process-wide switch and a ring buffer of the last 4 captures (one per `Runtime::chat` call with `max_length > 0`; the silent cache-warm-up prefill is not captured), at most 8,192 steps each. C API (exported from `librwkv_mobile.so`): `glitter_probe_abi_version`, `glitter_probe_set_config(enabled, top_k)`, `glitter_probe_get_config`, `glitter_probe_latest_seq`, `glitter_probe_fetch(seq, buf, cap)` (returns the blob size; copies when `cap` is large enough; −1 when gone). A capture can be fetched while it is still generating (status 0).
- App side: when a reply is sent the app notes the newest sequence number; when it completes it reads the next capture (waiting up to 3 s for it to finish), checks that the emitted tokens decode to the stored reply (`meta.response_text_match`) and, for Logi models, that `generated_ids` equals the native token trace's decode IDs (`meta.generated_ids_match_native_trace`), then stores it under the request's session and segment.
- Cost while on: per generated token, one 256 KB copy of the logits plus two passes and a sort of the top-k logits (top-k 0 sorts the whole 65,536-token vocabulary). Not measured on a phone yet.
- Captures are deleted with their conversation.

### 5.4 Note for Nursery

- Bump your reader to accept `schema_version` `1.2` (and `1.1`). Everything in 1.0 is unchanged.
- `manifest.tensors` is no longer always empty. Read entries by `capture_site`, not by file name; check `bytes` and `sha256`; interpret with `dtype`, `shape`, `layout` and `byte_order`. Unknown capture sites and extra fields must be ignored.
- Join sidecars to records with `request_id` (and `session_id` / `segment_id`). `debug_trace.json` → `requests[].token_probe.tensor_paths` lists the files of each request.
- Keep the two distributions separate: `pre_sampler_logits_topk` is the model; `post_sampler_topk` is the model after this app's sampling settings and penalties.
- Residual sidecars (1.2) have `capture_site` `l_out-<layer>`; join them with `token_range` to `input_ids` followed by `generated_ids`.

### 5.5 Residual sidecars and the SAE feature viewer (1.2)

Written for each request captured with *Capture SAE residuals* on (Interp artifacts screen; it also switches on token probabilities, which it rides on). All little-endian, row-major.

| File | `capture_site` | dtype | shape | Content |
| --- | --- | --- | --- | --- |
| `resid_l_out-<L>.f16.bin` | `l_out-<L>` | f16 | `[rows, d_model]` | The residual stream after block L for every token the runtime evaluated in this request, in feed order: the prefilled (uncached) input tokens, then each generated token that was fed back. The last sampled token is never fed back, so it has no row. |
| `resid_tokens.i32.bin` | `l_out-<L>` | i32 | `[n_announced]` | The token fed for each row (row i belongs to entry i). |

Entry fields: `token_range` `[start, end)` indexes the request's full sequence (`input_ids` followed by `generated_ids`); `layer`; `resid_flags` (`truncated` = more than 4,096 rows, `unannounced_rows` = a row arrived without a token, `bad_tensor` = an unexpected node shape); `aligned` (rows and tokens line up one to one).

Native blob (`token_probe.resid`, `glitter::probe::serialize_resid`, mirrored by `ResidCapture.parse`), 48-byte header: `u32 magic 0x44535247 ("GRSD")`, `u32 version (1)`, `u64 seq`, `i32 layer`, `i32 dim`, `i32 rows`, `i32 n_tokens`, `u32 flags`, `i32 n_cached`, `i32 n_input`, `u32 reserved`; then `i32 tokens[n_tokens]`, then `rows × dim` half floats. C API: `glitter_probe_set_resid_layer(layer)` (−1 = off), `glitter_probe_get_resid_layer`, `glitter_probe_fetch_resid(seq, buf, cap)`. `test/session/fixtures/resid_golden.bin` is checked by the native and the Dart tests.

Each capture's `meta.model_identity` records the model file it came from (`file_name`, a path + size + mtime `cache_key`) and, when it was known by then, that file's identity (`weights_sha256`, `arch_fingerprint`, `tokenizer_sha256`, computed exactly as the glitter-interp pipeline's `gguf_identity`). The model file is only read.

**Artifacts.** `.giart` files are glitter-interp GGUF containers (`general.architecture = glitter-interp`, never named `.gguf`); the viewer supports `gi.kind = resid_sae` with a TopK method: `x_n = (x − gi.norm.mean) / gi.norm.scale`, `z = TopK_k(W_enc (x_n − b_dec) + b_enc)` with negative kept values set to 0, `x̂_n = W_dec z + b_dec` (`W_enc [n_latents, d]`, `W_dec [d, n_latents]`). `.giart-examples` is gzip JSON (`tools/interp/make_giart_examples.py`) keyed to its artifact by the artifact file's SHA-256: the strongest held-out public-corpus snippets per feature. Features are never named. Both are imported with the system file picker into app storage (`<app support>/interp/<sha256>.giart`).

**Compatibility.** An artifact is checked against the capture's own model identity:

- *Exact*: the recorded `gi.model.weights_sha256` equals the model's tensor-data SHA-256. Shown by default.
- *Transferred*: same arch, architecture fingerprint and tokenizer, other weights (a fine-tune, another quantization). Refused by default; the user can opt in per artifact. The viewer then shows a permanent *Transferred* badge and the FVU it measures on that reply's rows.
- *Refused*: different arch, tokenizer, architecture fingerprint, width or layer, or an unknown identity. Always refused, with the reason shown.

**FVU.** In normalized space, as the pipeline reports it: Σ‖x_n − x̂_n‖² / Σ‖x_n − mean(x_n)‖² over the reply's rows (at most 512, evenly spaced), leaving out absolute position 0 as the fit did. The token sheet also shows the *position FVU* of one token, ‖x_n − x̂_n‖² / ‖x_n‖².

## 6. Versioning

- Additive changes (new optional fields, new `kind`s, new `sha256_status` values) bump the minor version (`1.2`). Readers of `1.x` must ignore unknown fields.
- Removing or changing the meaning of a field bumps the major version (`2.0`).
- `null` always comes with a sibling `*_null_reason` (or `null_reason`) when the absence has a cause the app knows.

## 7. Using it in the app

Chat page → ⋮ menu → *Session export*, or the archive button in the State panel. *Interp artifacts (SAE features)* in that sheet opens the artifact screen: the residual capture switch, the loaded model's fingerprint, and the imported artifacts with their compatibility. Replies with a residual capture get an *SAE features* chip: tap it, tap a token for its active features (id, activation, position FVU), tap a feature for its example snippets. The sheet shows the current session ID (tap to copy), the number of segments and recorded requests, the *Record sessions on this device* switch, and *Share* / *Save to folder* (Android share sheet or the system folder picker). Exports: conversation as Markdown, as JSON, this session's debug trace, the research bundle (ZIP), and, separately, all sessions (ZIP). Exports are refused (with a short note) while a reply is still generating.

## 8. Known limitations

- **Not tested on a device.** Verified with unit tests and a CI build only. This includes the token probability inspector (1.1): its native hooks are compiled and its math is tested against the pinned sampler on the CI host, but it has not run on a phone. The same holds for the residual capture and the SAE feature viewer (1.2): the capture was checked on a desktop llama.cpp build of the same commit (bit-identical logits with it on and off, every prefill row present) and the viewer with widget tests at 360 dp.
- Token probabilities cover `Runtime::chat` single-chat requests only (not batch or multi-route replies, not a remote runtime, not completion mode). A paused-and-resumed reply has one capture per request.
- The raw distribution is the logits handed to the sampler at the start of a step. In the rare case that a request's whole prompt is already in the state cache, those logits come from the cache, which can hold logits that were penalised by the previous reply's last step (upstream behaviour).
- Exact ties on the top-p boundary may be ordered differently from the sampler's heap; this only changes which tied token is listed as kept.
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
- `token_probe_test.dart` (1.1): the native golden blob parses and re-encodes byte for byte; its raw and sampling statistics match the Dart reference math (entropy, rank, top-K, rebuilt distribution); entropy, rank, tie, temperature-clamp and top-p edge cases; float16 encoding; captures are stored under their request's session and segment, never leak across sessions (also when handed to the exporter), and are deleted with their conversation; malformed blobs are refused; a schema-1 database migrates additively; bundle sidecars match `manifest.tensors` (dtype × shape = bytes, SHA-256, capture sites, IDs) and decode back to the capture; with capture off the bundle is unchanged (no tensors, reason given).
- `sae_capture_test.dart` (1.2): the native residual golden blob parses (header, tokens, half floats); malformed blobs are refused; decode steps map to rows only where the fed token matches; a v2 database gains the `resid` column; bundle residual sidecars match `manifest.tensors` and `debug_trace.json`; with capture off nothing is written.
- `test/interp/*` (1.2): a small `.giart` fixture parses; the TopK encoder matches a numpy reference; the model identity matches the glitter-interp pipeline; exact / transferred / refused gating and opt-in; import, pairing and deletion in app storage; widget no-overflow tests at 360 dp, text scale 1.0 and 1.3, light and dark.
- Native (run by `tools/logi/build_android.sh` before the Android build): `tools/logi/test_probe.cpp` — math against long-double references, exact agreement with the pinned `NucleusSampler` on 1,800 random cases, the recorder (disabled path records nothing; the logits are left byte-identical; in-progress, aborted and evicted captures), and the golden blob.
