# RWKV Glitter

RWKV Glitter is Rüya’s fork of [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP). The Android app lives on the [glitter branch](https://github.com/ruya-exe/RWKV_Glitter/tree/glitter). It’s the deployment app for evaluating Logi on a phone. Logi’s Room is a separate project parked for later.

Glitter uses Comfortaa and a pink holographic theme. The home screen omits the Vision, text-to-speech, roleplay, translator and Neko shortcuts. Its Android application ID is `com.ruya.rwkvglitter`, so it installs alongside upstream RWKV Chat.

## Install

Download the APK from the [Glitter workflow](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) or a [Release](https://github.com/ruya-exe/RWKV_Glitter/releases), then install it on the phone.

Builds are signed with a stable release key once the repo's signing secrets are set, and each build gets a higher version code, so new APKs install as normal updates. The first build with the release key needs one delete and reinstall, because earlier builds were signed with a throwaway debug key. If the secrets are missing, the workflow warns and falls back to a debug key, and that build will not update an existing install.

## Test a Logi checkpoint

Import a local GGUF whose filename starts with `Logi-`, for example `Logi-13r3-Q8_0.gguf`. Rename the file before import if needed. The prefix selects Logi’s native chat template. If the filename does not start with `Logi-`, the Logi profile does not engage and the app uses the stock template instead. Weights are supplied separately. On Android, use the APK from the Glitter workflow for this feature.

The Logi profile does not store a System line. Type Logi’s training System line into **System Prompt**, exactly as trained and starting with `System:`. The profile uses it only when it starts with `System:`; otherwise no System line is sent. The profile also turns reasoning off, so the thinking mode does not matter for a Logi model. (If the profile is off — for example the filename does not start with `Logi-` — set the thinking mode to Off, shown as Silly, so no think tokens are added.)

1. Select **Fixed** decoding and single-response text chat. Start a fresh conversation with the new-chat template empty.
2. Send **Hi Logi!**, wait for the reply, then send **Who is your mom?**.
3. After the second reply, open the chat menu and choose **Export debug panels to TXT**. In the state section, find **Glitter native token trace**. For each turn, read the cached prefix followed by the evaluated prefill IDs. Turn two should contain `24 261` at the previous assistant boundary. The open assistant cue and the user boundary have no 24. The last sampled ID records what ended each generation. A final 24 alone cannot verify the turn-two input.

If the **Glitter native token trace** section is not in the export, the Logi profile never turned on — check that the loaded file’s name starts with `Logi-` and that the APK was built with the native patch.

The export includes chat data. Save it locally or share it with your evaluator. The native trace retains the two most recent completed single-response requests for the loaded Logi model.

## Session exports

Each conversation gets a stable session ID, and each model change inside it starts a new model segment. For new replies the app records the exact turns and prompt it sent, whether the state cache was reused, and the Logi token trace, all tagged with the session and segment. Open the chat menu and choose **Session export** (or the archive button in the State panel) to share or save the current conversation as Markdown or JSON, its debug trace, or a research bundle ZIP with a SHA-256 manifest. **All sessions** is a separate export. Recording is local and can be switched off in the same sheet. In the same sheet, **Capture token probabilities** (off by default) records, for each generated token, its raw model probability, the probability it was actually sampled with, entropy and the top alternatives; tap **Token probs** under a reply to see them. Format: [docs/SESSION_EXPORT_SCHEMA.md](docs/SESSION_EXPORT_SCHEMA.md) (`glitter.session/1.1`).

[Android builds](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [Releases](https://github.com/ruya-exe/RWKV_Glitter/releases) · [License](LICENSE)
