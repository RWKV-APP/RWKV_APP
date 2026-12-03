# RWKV Glitter

Rüya が RWKV Chat から派生させた Android アプリです。Logi の実機評価には glitter ブランチを使います。Logi’s Room は別のプロジェクトとして保留中です。

ピンクのホログラム風テーマと Comfortaa を採用。ホームから画像認識、音声合成、ロールプレイ、翻訳、Neko のボタンを外しました。

Android ID `com.ruya.rwkvglitter`

## 端末での確認

ファイル名が Logi- で始まる GGUF をインポートします。新しいチャットで Fixed と単一応答を選び、「Hi Logi!」「Who is your mom?」を順に送ります。デバッグパネルを TXT に書き出し、2 回目の入力で直前の応答の後に 24 261 があることを確認します。出力には会話の内容が含まれます。

[English](../README.md) · [Android APK](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP) · [License](../LICENSE)
