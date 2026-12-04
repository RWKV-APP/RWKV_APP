# Learning, reward stars and the Training Journal

Continual-learning **data collection** for Logi in RWKV Glitter. Nothing here changes model weights on the device and nothing here changes what is sent to the model. It records what you choose to keep, in a form a trainer can use later.

## 1. How the app works today (architecture note)

Findings from reading the code before building this. File paths are relative to the repo root.

| Area | Where | What matters for the journal |
| --- | --- | --- |
| Chat state and send flow | `lib/store/chat*.dart` (`chat_input_send.dart` `send()`), `lib/store/msg.dart`, `lib/store/conversation.dart` | One global "current conversation" (`P.msg.msgNode` / `P.msg.pool`). Every turn, `send()` rebuilds the **full** history from stored message text (`buildChatHistory`) and hands it to `P.rwkvGeneration.sendMessages`. |
| Persistence | `lib/db/db.dart` (drift, `rwkv_db.sqlite`, schema v8) | Table `conv` (key `created_at_u_s`, microseconds; `data` = JSON message tree) and table `msg` (key `id`, milliseconds). Edits and regenerations create new message IDs on new branches. Each bot message already stores `modelName` and `rawDecodeParams`. |
| Chat template | native: `tools/logi/logi_chat.h`, `tools/logi/runtime.patch` (applied to rwkv-mobile at build time) | The Dart side sends `List<String>` turns (even = user, odd = assistant). `Runtime::apply_chat_template` renders them; for `Logi-*.gguf` files it uses `glitter::logi_template` (no BOS, EOS `\x17`, `User:`/`Assistant:`/`System:` roles, `\n\n` separators) and passes the app's System Prompt through only when it starts with `System:`. |
| Recurrent state | native `match_and_load_state` + `ClearStates` (`lib/store/rwkv_generation.dart`) | The runtime keeps a prefix-keyed cache of states. For each request it reuses the longest cached state whose **token prefix is identical** and prefills the rest. `clearStates()` drops the cache (New chat, model load, some modes). Switching conversations does not clear it. So a response's state is a function of (model, system prompt, the exact history text). |
| Sampling | `lib/store/rwkv_params.dart` | `Argument.temperature/topP/topK/presencePenalty/frequencyPenalty/penaltyDecay/maxLength`; preset name from `decodeParamType` (e.g. Fixed). |
| Model load | `lib/store/rwkv_model.dart` `_loadChat` | Path = `fileInfo.raw` (local file) or `P.remote.locals(fileInfo).targetPath`. Tokenizer `assets/config/chat/rwkv_vocab_v20230424.txt`. No hash is computed at load. |
| State panel / token trace | `lib/widgets/state_panel.dart`, native `get_state_cache_info` | Untouched. |
| Export | `lib/store/conversation.dart` (txt via share sheet / save dialog), `lib/store/data_export.dart` (zip via folder picker) | The journal export reuses the same share sheet (`SharePlus`) and the same folder picker / Android document-tree copy helpers. |

## 2. What was added

| Piece | File |
| --- | --- |
| Data model (areas, rewards, examples, generation records, snapshots) | `lib/model/journal.dart` |
| Journal database (own SQLite file) | `lib/db/journal_db.dart` |
| Reward target rule | `lib/func/journal/reward_target.dart` |
| Star stays out of model input | `lib/func/journal/praise_compose.dart` |
| Chat / Learning slots | `lib/func/journal/chat_space_slots.dart` |
| Snapshot + provenance builder | `lib/func/journal/journal_snapshot.dart` |
| Reward / journal logic (no Flutter) | `lib/func/journal/journal_service.dart` |
| Dart mirror of the Logi template (export rendering only) | `lib/func/journal/logi_template.dart` |
| JSONL / manifest / transcript builder | `lib/func/journal/journal_export.dart` |
| Stable UUIDs | `lib/func/journal/journal_ids.dart` |
| Background model hash | `lib/func/journal/model_hash.dart` |
| App wiring (`P.journal`) | `lib/store/journal.dart` |
| Screens | `lib/page/learning.dart`, `lib/page/journal.dart` |
| Widgets | `lib/widgets/journal/reward_star_toggle.dart`, `message_journal_strip.dart`, `journal_sheets.dart` |
| Tests | `test/journal/*` |

Small hooks in existing files: `chat_input_send.dart` (record each generation; star capture around send), `chat_pause.dart` (note resumed responses), `rwkv_params.dart` (remember the prompt sent with SetPrompt), `rwkv_generation.dart` (count cache clears), `conversation.dart` (Learning sessions are listed separately; tapping a conversation picks its area), `chat_message_actions.dart` (a new Learning session does not clear the native cache), home, router, app bar, composer and message widgets.

### Storage

The journal uses its own file, `glitter_journal.sqlite`, in the same app-support folder as the chat database. The chat database schema stays at version 8 and none of its rows are touched (`test/journal/journal_db_isolation_test.dart`). Journal tables (schema v1): `journal_meta`, `conversation_space`, `generation_record`, `reward_annotation` (unique per target message + source), `journal_example` (unique per target message + type), `model_hash`. Future changes must be additive.

## 3. How to use it

- **Learning**: Home → *Learning*. *New lesson* starts a Learning session; past lessons are listed under *Lessons* (tap to continue, bin icon to delete). The chat page title shows *Learning* while you are in one. Learning sessions do not appear in the ordinary conversation list, and ordinary chats do not appear in Learning.
- **Going back and forth**: leaving Learning parks the open lesson; Home → *Chat* then reopens the chat you had open before (instead of a blank one). Home → *Learning* shows *Continue last lesson* for the parked lesson.
- **Star while praising**: tap the star in the composer (left of send), write your praise ("Good job Logi!"), send. The message text goes to Logi exactly as typed. The reward (value 1.0) is attached to Logi's most recent reply before your message, with your praise message as its source. The star turns itself off after a successful send. If there is no Logi reply yet, or the latest one is still generating / empty / an unchosen batch, no reward is added and a short note says so.
- **Star on a reply**: tap the empty star under any Logi reply to add a direct reward (value 1.0). A filled star means the reply has at least one reward (from praise or a direct tap); tapping it removes that reply's rewards, so the star is a plain on/off switch and never stacks.
- **Long-press a Logi reply** for: reward / remove reward, *Edit reward* (value and optional reason), *Save to Journal*, *Open Training Journal*. A bookmark under the reply shows it is saved.
- **Training Journal** (Home → *Training Journal*, or from Learning): each entry shows its type, reward, a correction marker, and an Included switch. Tap an entry to see its context and Logi's original reply, write a corrected reply, set a reward value / reason / note, make a preference pair (chosen = your correction, rejected = Logi's original, both editable), or delete it. Edits change only the journal copy.
- **Export**: the share icon in the journal. Choose whether to include excluded entries, then *Share files* (Android share sheet) or *Save to folder*. You get three UTF-8 files: `logi-journal-<time>.jsonl`, `logi-journal-<time>.manifest.json`, and `logi-journal-<time>.md` (readable transcript).

### What goes into the journal

Nothing is added automatically from ordinary chatting. Entries come only from explicit actions:

- *Save to Journal* → an `sft` example (included).
- A reward (composer star or message star) → a `reward` example for that reply (included). **Decision**: a reward is an explicit action, so it creates an included entry. Removing the last reward of a reply removes that entry again, unless you edited it in the journal, in which case it is kept and switched to excluded.
- *Make preference pair* → a `preference` example (included).

Separately, the app keeps a small local **generation record** for each reply it asks the model for (the exact turns sent, prompt, model file, sampling, flags). This is provenance only; it is never exported unless that reply becomes a journal entry.

## 4. JSONL schema (v1)

One example per line. Example (wrapped and shortened here, values illustrative; in the file it is one line):

```json
{
  "schema": "glitter.journal.example", "schema_version": 1,
  "id": "6c1f…", "type": "reward", "included": true,
  "created_at": "2026-12-04T03:10:00.000Z", "updated_at": "…", "snapshot_taken_at": "…",
  "conversation": {"id": "uuid-v5", "local_id": 1764817800000000, "space": "chat", "title": "Counting"},
  "system_prompt": "System: …\n\n",
  "raw_prompt": "System: …\n\n",
  "messages": [
    {"role": "user", "content": "Count to three", "message_id": "uuid-v5", "local_message_id": 1764817800001}
  ],
  "response": {"role": "assistant", "message_id": "uuid-v5", "local_message_id": 1764817800002,
               "original": "One, two, three!", "corrected": null, "target": "One, two, three!"},
  "reward": {"value": 1.0, "value_source": "max_of_annotations", "reason": null,
             "annotations": [{"id": "…", "value": 1.0, "reason": null, "source_kind": "praise",
                              "source_message_id": "uuid-v5", "local_source_message_id": 1764817800003,
                              "created_at": "…", "updated_at": "…"}]},
  "preference": null,
  "note": null,
  "text": {"format": "logi_template", "exact": true,
           "prompt": "System: …\n\nUser: Count to three\n\nAssistant:",
           "full": "System: …\n\nUser: Count to three\n\nAssistant: One, two, three!\u0017",
           "response_span": {"codepoints": [48, 66], "utf8_bytes": [48, 66], "utf16": [48, 66],
                             "includes_leading_space": true, "includes_eos": true}},
  "model": {"name": "Logi …", "file_name": "Logi-….gguf", "path": "…", "size": 123, "mtime_ms": 456,
            "backend": "llamacpp", "quantization": null, "catalog_sha256": null,
            "sha256": "…", "hash_status": "computed"},
  "template": {"id": "logi_template", "bos": "", "eos": "\u0017", "turn_start_token": "\u0016",
               "roles": {"system": "System", "user": "User", "assistant": "Assistant"}, "…": "…"},
  "tokenizer": {"id": "rwkv_vocab_v20230424"},
  "sampling": {"source": "generation_record",
               "params": {"preset": "fixed", "temperature": 1.0, "top_p": 0.3, "top_k": 0,
                          "presence_penalty": 0.0, "frequency_penalty": 0.0, "penalty_decay": 0.996,
                          "max_length": 2000, "thinking_mode": "…"}},
  "provenance": {"generation_record": "present", "context_source": "recorded_model_input",
                 "state_model": "full_history_prefill_with_prefix_state_cache",
                 "state_continuous_from_start": true, "state_loaded_from": "prefix_cache_or_fresh_prefill",
                 "state_loaded_from_file": false, "state_cache_epoch": 3,
                 "context_modified_after_generation": false, "web_search_context": false,
                 "batch_generation": false, "multi_route_generation": false, "remote_runtime": false,
                 "continued_after_pause": false, "continuation_count": 0,
                 "response_regenerated": false, "regeneration_siblings": 1,
                 "response_has_decode_params": true,
                 "context_reconstructible": true, "context_reconstructible_reason": "…"}
}
```

Notes for trainers:

- **Response-only loss masking**: use `messages` (structured, with roles) plus `response.target`, or use `text.full` with `text.response_span`. Spans are `[start, end)`; pick the unit your tooling uses (`codepoints` for Python `str`, `utf8_bytes` for byte-level tokenizers, `utf16` for JS/Dart). The span covers the leading space and Logi's end-of-turn `\x17`, matching how the runtime tokenizes `Assistant: …\x17`.
- Logi's format has no visible role labels beyond `User:`/`Assistant:`; roles are kept in `messages[].role` and `template.roles` either way.
- `type`: `sft` (train on `response.target`), `reward` (train or weight with `reward.value`; the trainer decides the weighting), `preference` (`preference.chosen` vs `preference.rejected`; `text.chosen` / `text.rejected` hold both renders).
- `reward.value`: a value set in the journal wins; otherwise the largest annotation value. Several praises for one reply never add up.
- Control characters (`\x16`, `\x17`) are kept as JSON escapes. Stars are never in any text field.
- For non-Logi models `text.format` is `rwkv_default_approx` and `exact` is false.

## 5. Manifest (`*.manifest.json`)

```json
{
  "schema": "glitter.journal.manifest", "schema_version": 1,
  "example_schema": "glitter.journal.example", "example_schema_version": 1,
  "exported_at": "2026-12-04T03:12:00.000Z",
  "app": {"name": "RWKV Glitter", "application_id": "com.ruya.rwkvglitter", "version": "4.9.3",
          "build_number": "1010", "platform": "android"},
  "files": {"examples": "logi-journal-….jsonl", "manifest": "logi-journal-….manifest.json", "transcript": "logi-journal-….md"},
  "encoding": "utf-8",
  "include_excluded": false,
  "counts": {"total": 3, "included": 3, "excluded": 0,
             "by_type": {"sft": 1, "reward": 1, "preference": 1}, "context_reconstructible": 3},
  "training_metadata": {"models": [{"name": "…", "file_name": "Logi-….gguf", "sha256": "…", "examples": 3}],
                        "templates": [{"id": "logi_template", "…": "…"}],
                        "tokenizers": ["rwkv_vocab_v20230424"]},
  "field_definitions": {"type": "…", "messages": "…", "text": "…", "…": "…"},
  "notes": ["Reward stars are metadata only…", "Examples are snapshots…", "Spans are [start, end)…"]
}
```

## 6. Provenance and reconstructibility

How state works here: the runtime re-sends the whole conversation every turn and only reuses a cached state whose token prefix is identical. So the recurrent state behind a reply can be rebuilt by prefilling the system prompt and the exported messages, as long as we know exactly what was sent.

- `generation_record`: `present` when the app recorded the exact turns sent for this reply (everything generated with this build onward). `missing` for older replies, hand-written / edited bot messages, or other tools.
- `context_source`: `recorded_model_input` (the exported `messages` are exactly what the model saw, including any web-search text that was injected) or `rebuilt_from_message_tree` (best effort from current messages).
- `state_continuous_from_start`: the state for the reply was built from the start of the exported prompt (true whenever a record exists and the reply used one prompt).
- `state_loaded_from`: `prefix_cache_or_fresh_prefill`. Cached states are only ever reused for an identical token prefix, which is equivalent to prefilling from scratch. `state_loaded_from_file` is always false: this app does not load states from files or other sessions.
- `state_cache_epoch`: how many times the native cache had been cleared in this app run when the reply was generated. A change between two replies marks a cache reset boundary (a performance event, not a context change).
- `context_modified_after_generation`: messages before the reply were changed after it was generated (the export still holds what the model saw).
- `response_regenerated` / `regeneration_siblings`: the reply has sibling versions from regenerate.
- `continued_after_pause`: the reply was stopped and resumed; the token boundary at the pause may differ slightly from a single pass.
- `batch_generation`: the reply was one slot of a batch with the same prompt.
- `context_reconstructible` + `context_reconstructible_reason`: false when there is no generation record, when several response-style routes used different prompts at once, or when a remote runtime generated it.

Sampling: `sampling.source` is `generation_record` (captured when the reply was requested), `message_decode_params` (the summary the app stored on older replies), or `current_config_at_snapshot` (fallback, flagged).

Model hash: SHA-256 of the model file, computed once in a background isolate after the first journal entry for that file and cached by path + size + mtime. Entries exported before it finishes say `hash_status: "not_computed_yet"` (size and mtime are still there); export again later to get the hash.

IDs: conversation and message UUIDs are version-5 UUIDs derived from a random per-install namespace stored in the journal database and the local IDs, so they stay stable across restarts. Local IDs are exported too.

## 7. Known limitations

- **Not tested on a device.** Everything here was verified with unit tests and a CI build only. The UI (composer star, message star strip, long-press menu, Learning and Journal screens, share/save export) has not been tried on a phone.
- The native state cache is shared by all conversations. Learning keeps its own conversations and does not clear the cache when starting a lesson, but the ordinary Chat's *New chat* (unchanged upstream behavior) still clears the whole cache, which costs a re-prefill on the next Learning turn (no context is lost).
- Replies generated before this build have no generation record: their context is rebuilt from the message tree, the System prompt and sampling are "current at snapshot", and they are marked not reconstructible.
- The System prompt in a record is the prompt the app last sent with SetPrompt; if a prompt change and a send race within milliseconds, the record could hold the previous one.
- `text` rendering is exact only for Logi (`logi_template`); other models get an approximation.
- The app's own *Export data* backup does not include `glitter_journal.sqlite`; export the journal separately.
- Strings are added to all six language files, in English only.
- Desktop: long-press works with a mouse hold; there is no right-click menu.

## 8. Tests

`flutter test test/journal` (also run by the Glitter APK workflow before the build):

- `reward_target_test.dart`: praise goes to the latest Logi reply, including when the last message is the user's, no fallback to older replies, editing case, separate conversations.
- `journal_service_test.dart`: idempotent praise rewards (same praise twice → one reward), direct star toggle with no stacking, edit / remove annotations, restart persistence (close and reopen the database), snapshots unaffected by later chat edits, provenance flags, export validity (every JSONL line parses after a UTF-8 round trip, required fields, manifest counts, non-ASCII and `\x17`, no star characters anywhere).
- `chat_space_slots_test.dart`: Learning and Chat slots never overwrite each other across repeated switches.
- `logi_template_test.dart`: native Logi sources pinned by SHA-256 to the glitter-9 baseline, `Logi-*.gguf` gating, the same prompt goldens as `tools/logi/test_chat.cpp`, a prompt snapshot for a sample conversation, and response spans.
- `journal_db_isolation_test.dart`: chat database stays at schema 8 and keeps its rows.
