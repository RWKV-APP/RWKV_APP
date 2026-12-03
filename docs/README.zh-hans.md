# RWKV Glitter

这是 Rüya 基于 RWKV Chat 开发的 Android 应用。glitter 分支用于在手机上评测 Logi。独立项目 Logi’s Room 暂缓开发。

界面采用粉色全息主题和 Comfortaa 字体。首页移除了视觉、语音合成、角色扮演、翻译和 Neko 的快捷按钮。

Android ID `com.ruya.rwkvglitter`

## 在手机上验证

导入文件名以 Logi- 开头的 GGUF 模型。在新对话中选择 Fixed 和单条回复，依次发送「Hi Logi!」和「Who is your mom?」。将调试面板导出为 TXT，检查第二轮输入中上一条回复之后是否出现 24 261。导出文件含有对话数据。

[English](../README.md) · [Android APK](https://github.com/ruya-exe/RWKV_Glitter/actions/workflows/build-glitter-apk.yml) · [RWKV Chat](https://github.com/RWKV-APP/RWKV_APP) · [License](../LICENSE)
