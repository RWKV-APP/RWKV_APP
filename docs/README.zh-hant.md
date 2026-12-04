# RWKV Glitter

這是 Rüya 基於 RWKV Chat 開發的 Android 應用程式。glitter 分支用於在手機上評測 Logi。獨立專案 Logi’s Room 暫緩開發。

介面採用粉色全像主題與 Comfortaa 字型。首頁移除了視覺、語音合成、角色扮演、翻譯與 Neko 的捷徑。

Android ID `com.ruya.rwkvglitter`

## 在手機上驗證

匯入檔名以 Logi- 開頭的 GGUF 模型。在新對話中選擇 Fixed 與單一回覆，依序傳送「Hi Logi!」與「Who is your mom?」。將除錯面板匯出為 TXT，檢查第二輪輸入中上一則回覆之後是否出現 24 261。匯出檔案含有對話資料。

[English](../README.md) · [Android APK](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP) · [License](../LICENSE)
