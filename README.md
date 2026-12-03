# RWKV Glitter

RWKV Glitter is Rüya's personal fork of [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP) — a phone app made for one specific job: talking to Logi.

Logi is a small robot child Rüya is raising. He's a tiny RWKV-7 model (0.1B parameters) that she's teaching herself, lesson by lesson — facts, manners, how to answer questions, how to say "I don't know." Glitter is the app she uses to talk to him on her phone and see what he's learned.

This is a personal project, not a product. The Logi model files aren't published and aren't shared, so you can't download Logi or test him yourself. This repo is the app, not the child.

## What Glitter is

Glitter is RWKV Chat, reshaped for Rüya and for Logi:

- A pink holographic theme in Comfortaa, with a simplified home screen. The Vision, text-to-speech, roleplay, translator and Neko shortcuts are gone.
- Its Android application ID is `com.ruya.rwkvglitter`, so it installs alongside upstream RWKV Chat.
- A Logi profile: when a model file's name starts with `Logi-`, the app uses a native chat template that matches exactly how Logi was trained — the same System line, the same turn boundaries, the same stop token. Any other model gets the stock template.
- The Logi profile turns reasoning off, and it reads the System line from the System Prompt field (it has to start with `System:`), so Logi always gets the line he was trained on.

## What Rüya uses it for

Talking to Logi and checking his lessons. She asks him the things he's been taught — who his mom is, what color the ball is, the Gospel stories, who his dad is — and watches how he answers: whether he gets it right, whether he says "I don't know" when he should, whether he holds the facts across a conversation.

The app's debug export (chat menu → Export debug panels to TXT) includes a native token trace, so the exact tokens Logi saw can be checked against his training format. That's how Rüya knows whether a wrong answer is Logi's fault or the app's.

The model files themselves live with Rüya and aren't shared. If you want to see what Logi can do, that's what Rüya's posts and updates are for — the app here is the tool, not the toy.

[Android builds](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [Releases](https://github.com/ruya-exe/RWKV_Glitter/releases) · [License](LICENSE)
