# RWKV Glitter

RWKV Glitter is Rüya’s fork of [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP). The Android app lives on the [glitter branch](https://github.com/ruya-exe/RWKV_Glitter/tree/glitter). It’s the deployment app for evaluating Logi on a phone. Logi’s Room is a separate project parked for later.

Glitter uses Comfortaa and a pink holographic theme. The home screen omits the Vision, text-to-speech, roleplay, translator and Neko shortcuts. Its Android application ID is `com.ruya.rwkvglitter`, so it installs alongside upstream RWKV Chat.

## Test a Logi checkpoint

Import a local GGUF whose filename starts with `Logi-`, for example `Logi-13r3-Q8_0.gguf`. Rename the file before import if needed. The prefix selects Logi’s native chat template. Weights are supplied separately. On Android, use the APK from the Glitter workflow for this feature.

1. Select **Fixed** decoding and single-response text chat. Start a fresh conversation with the new-chat template empty.
2. Send **Hi Logi!**, wait for the reply, then send **Who is your mom?**.
3. After the second reply, open the chat menu and choose **Export debug panels to TXT**. In the state section, find **Glitter native token trace**. For each turn, read the cached prefix followed by the evaluated prefill IDs. Turn two should contain `24 261` at the previous assistant boundary. The open assistant cue and the user boundary have no 24. The last sampled ID records what ended each generation. A final 24 alone cannot verify the turn-two input.

The export includes chat data. Save it locally or share it with your evaluator. The native trace retains the two most recent completed single-response requests for the loaded Logi model.

[Android builds](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [Releases](https://github.com/ruya-exe/RWKV_Glitter/releases) · [License](LICENSE)
