// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_Hant locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'zh_Hant';

  static String m0(completed, total, passed, failed, invalid) =>
      "已完成 ${completed}/${total} · 通過 ${passed} · 失敗 ${failed} · 無效 ${invalid}";

  static String m1(current, total, name) =>
      "正在執行 ${current}/${total} · ${name}";

  static String m2(tools) => "工具：${tools}";

  static String m3(turn, title) => "第 ${turn} 輪 · ${title}";

  static String m4(dlls) =>
      "缺少執行時 DLL：${dlls}\n請使用完整的 Albatross bundle，並確保 lib 資料夾與程式在同一目錄下";

  static String m5(error) => "錯誤: ${error}";

  static String m6(error) => "API 伺服器啟動失敗: ${error}";

  static String m7(port) => "API 伺服器已在連接埠 ${port} 啟動";

  static String m8(count) => "並行 × ${count}";

  static String m9(count) => "每次推理將生成 ${count} 則訊息";

  static String m10(count) => "每次生成 ${count} 條結果";

  static String m11(count) => "並行推理：${count} 則輸出";

  static String m12(index) => "已選擇第 ${index} 則輸出";

  static String m13(batch) => "Batch ${batch}";

  static String m14(first, last, count) =>
      "Batch ${first}-${last}（共 ${count} 次）";

  static String m15(batch) => "Batch ${batch}";

  static String m16(count) => "最高支援 Batch ${count}";

  static String m17(batch, current, total) =>
      "Batch ${batch} · ${current}/${total}";

  static String m18(current, total, speed) =>
      "${current}/${total} · ${speed} t/s";

  static String m19(speed) => "Decode 峰值: ${speed} t/s";

  static String m20(progress, speed) => "${progress}% · ${speed} t/s";

  static String m21(prefillSpeed, decodeSpeed) =>
      "Prefill ${prefillSpeed} t/s · Decode ${decodeSpeed} t/s";

  static String m22(current, total, phase) => "${current}/${total} · ${phase}";

  static String m23(demoName) => "歡迎探索 ${demoName}";

  static String m24(maxLength) => "對話名稱不能超過${maxLength}個字元";

  static String m25(length) => "ctx ${length}";

  static String m26(modelName) => "目前模型: ${modelName}";

  static String m27(current, total) => "目前進度: ${current}/${total}";

  static String m28(current, total) => "目前測試項 (${current}/${total})";

  static String m29(count) => "確定要刪除 ${count} 個對話嗎？";

  static String m30(path) => "訊息記錄會儲存在該資料夾下\n ${path}";

  static String m31(error) => "刪除檔案失敗：${error}";

  static String m32(successCount, failCount) =>
      "${successCount} 個檔案已移動，${failCount} 個失敗";

  static String m33(value) => "Frequency Penalty: ${value}";

  static String m34(port) => "HTTP 服務 (連接埠: ${port})";

  static String m35(flag, nameCN, nameEN) =>
      "模仿 ${flag} ${nameCN}(${nameEN}) 的聲音";

  static String m36(fileName) => "模仿 ${fileName}";

  static String m37(count) => "匯入成功：已匯入 ${count} 個檔案";

  static String m38(commitId) => "推理引擎版本：${commitId}";

  static String m39(percent) => "載入${percent}%";

  static String m40(folderName) => "本機資料夾：${folderName}";

  static String m41(memUsed, memFree) => "已用記憶體：${memUsed}，剩餘記憶體：${memFree}";

  static String m42(count) => "${count} 則訊息正在佇列中";

  static String m43(text) => "模型輸出: ${text}";

  static String m44(socName) => "暫未支持您的芯片 ${socName} 的 NPU 加速";

  static String m45(takePhoto) => "點擊 ${takePhoto}。RWKV 將翻譯圖片中的文本。";

  static String m46(error) => "空資料夾建立失敗：${error}";

  static String m47(os) => "目前作業系統(${os})不支援開啟資料夾的操作。";

  static String m48(name) => "瞭解 ${name}";

  static String m49(path) => "路徑：${path}";

  static String m50(value) => "Penalty Decay: ${value}";

  static String m51(index) => "請選擇要為第 ${index} 條消息設定的取樣和懲罰參數";

  static String m52(percent) => "預填充進度 ${percent}";

  static String m53(value) => "Presence Penalty: ${value}";

  static String m54(count) => "點一下產生，RWKV 會順著你選好的開頭，幫你想出最多 ${count} 個問題。";

  static String m55(count) => "排隊中: ${count}";

  static String m56(count) => "當前模型不支援 ${count} 種表達風格";

  static String m57(count) => "同時回答 ${count} 個隨機問題";

  static String m58(count) => "預製問題不足，無法發起 ${count} 個隨機問題";

  static String m59(count) => "已選擇 ${count}";

  static String m60(text) => "來源文字: ${text}";

  static String m61(text) => "目標文字: ${text}";

  static String m62(value) => "Temperature: ${value}";

  static String m63(footer) => "推理${footer}-英";

  static String m64(footer) => "推理${footer}-英長";

  static String m65(footer) => "推理${footer}-英短";

  static String m66(footer) => "推理${footer}-快";

  static String m67(footer) => "推理${footer}-中";

  static String m68(footer) => "推理${footer}-高";

  static String m69(footer) => "推理${footer}-傻";

  static String m70(value) => "Top P: ${value}";

  static String m71(count) => "總測試項: ${count}";

  static String m72(model) => "官方雲端 ${model}";

  static String m73(error) => "Web Demo 失敗：${error}";

  static String m74(count, backend) => "${count} 個頁面 · ${backend}";

  static String m75(index) => "網頁 ${index}";

  static String m76(label) => "${label} 原始碼";

  static String m77(tokens, bytes) => "${tokens} tokens，${bytes} bytes";

  static String m78(index) => "平行對話 ${index}";

  static String m79(index) => "第 ${index} 次模型呼叫";

  static String m80(port) => "WebSocket 服務 (連接埠: ${port})";

  static String m81(id) => "視窗 ${id}";

  static String m82(buildArchitecture, operatingSystemArchitecture, url) =>
      "目前應用程式 Build Architecture 為 ${buildArchitecture}，但 Windows Operating System 為 ${operatingSystemArchitecture}。\n\n請前往官方下載頁下載相符架構的可執行檔：\n${url}";

  static String m83(buildArchitecture, operatingSystemArchitecture, url) =>
      "偵測到架構不相符：目前應用程式 Build Architecture 為 ${buildArchitecture}，但 Windows Operating System 為 ${operatingSystemArchitecture}。請前往官方下載頁下載相符版本：${url}";

  static String m84(count) => "${count} 個分頁";

  static String m85(modelName) => "您目前正在使用 ${modelName}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("關於"),
    "according_to_the_following_audio_file":
        MessageLookupByLibrary.simpleMessage("根據: "),
    "accuracy": MessageLookupByLibrary.simpleMessage("準確率"),
    "adapting_more_inference_chips": MessageLookupByLibrary.simpleMessage(
      "我們正在持續適配更多的推理芯片，敬請期待。",
    ),
    "add_local_folder": MessageLookupByLibrary.simpleMessage("新增本機資料夾"),
    "advance_settings": MessageLookupByLibrary.simpleMessage("進階設定"),
    "agent_eval_active_model_unknown": MessageLookupByLibrary.simpleMessage(
      "Agent 能力評測無法識別目前聊天模型",
    ),
    "agent_eval_assisted_pass": MessageLookupByLibrary.simpleMessage("輔助後通過"),
    "agent_eval_case": MessageLookupByLibrary.simpleMessage("案例"),
    "agent_eval_completed": m0,
    "agent_eval_export": MessageLookupByLibrary.simpleMessage("匯出報告"),
    "agent_eval_export_title": MessageLookupByLibrary.simpleMessage(
      "匯出 Agent 能力評測報告",
    ),
    "agent_eval_fail": MessageLookupByLibrary.simpleMessage("失敗"),
    "agent_eval_invalid": MessageLookupByLibrary.simpleMessage("無效"),
    "agent_eval_mode": MessageLookupByLibrary.simpleMessage("評分模式"),
    "agent_eval_mode_assisted": MessageLookupByLibrary.simpleMessage("輔助"),
    "agent_eval_mode_assisted_description":
        MessageLookupByLibrary.simpleMessage("允許帶稽核記錄的宿主修復，用於診斷，同時報告嚴格分和輔助分。"),
    "agent_eval_mode_strict": MessageLookupByLibrary.simpleMessage("嚴格"),
    "agent_eval_mode_strict_description": MessageLookupByLibrary.simpleMessage(
      "按模型原始行為評分。宿主修復、型別轉換、截斷或強制工具呼叫都會導致嚴格評分失敗。",
    ),
    "agent_eval_no_report": MessageLookupByLibrary.simpleMessage(
      "尚無可用的 Agent 能力評測報告",
    ),
    "agent_eval_repeats": MessageLookupByLibrary.simpleMessage("重複次數"),
    "agent_eval_run_all": MessageLookupByLibrary.simpleMessage("執行全部"),
    "agent_eval_running": m1,
    "agent_eval_sandbox_description": MessageLookupByLibrary.simpleMessage(
      "評測檔案僅保存在記憶體中。檔案執行、測試、AWK、權限和排程均為確定性模擬。Lua 在可終止的獨立 Isolate 中執行，限時 2 秒，無法存取網路、宿主檔案、系統命令、模組或除錯 API。這裡提供程序隔離，不提供嚴格的記憶體配額。",
    ),
    "agent_eval_sandbox_title": MessageLookupByLibrary.simpleMessage("受限評測沙箱"),
    "agent_eval_strict_pass": MessageLookupByLibrary.simpleMessage("通過"),
    "agent_eval_tools": m2,
    "agent_eval_turn": m3,
    "agent_local_approval_title": MessageLookupByLibrary.simpleMessage(
      "Agent 要求修改真實檔案",
    ),
    "agent_local_approve": MessageLookupByLibrary.simpleMessage("批准一次"),
    "agent_local_chat_cancelled": MessageLookupByLibrary.simpleMessage(
      "本機檔案操作已取消。",
    ),
    "agent_local_chat_failed": MessageLookupByLibrary.simpleMessage(
      "本機檔案操作失敗。",
    ),
    "agent_local_chat_running": MessageLookupByLibrary.simpleMessage(
      "正在處理你要求的本機檔案操作…",
    ),
    "agent_local_content": MessageLookupByLibrary.simpleMessage("預計寫入內容"),
    "agent_local_description": MessageLookupByLibrary.simpleMessage(
      "Agent 可以讀取所選資料夾中的真實 UTF-8 文字檔。每次建立、修改或刪除都會暫停並等待你的批准。",
    ),
    "agent_local_final_answer": MessageLookupByLibrary.simpleMessage(
      "Agent 結果",
    ),
    "agent_local_no_workspace": MessageLookupByLibrary.simpleMessage("尚未選擇工作區"),
    "agent_local_operation_create": MessageLookupByLibrary.simpleMessage("建立"),
    "agent_local_operation_delete": MessageLookupByLibrary.simpleMessage("刪除"),
    "agent_local_operation_update": MessageLookupByLibrary.simpleMessage("修改"),
    "agent_local_path": MessageLookupByLibrary.simpleMessage("相對路徑"),
    "agent_local_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "範例：建立 RWKV-Agent-Test.txt，讀取它，修改內容，然後回報已驗證的結果。",
    ),
    "agent_local_prompt_required": MessageLookupByLibrary.simpleMessage(
      "請先輸入本機檔案任務",
    ),
    "agent_local_reject": MessageLookupByLibrary.simpleMessage("拒絕"),
    "agent_local_run": MessageLookupByLibrary.simpleMessage("執行本機 Agent"),
    "agent_local_select_workspace": MessageLookupByLibrary.simpleMessage(
      "選擇 Agent 工作區",
    ),
    "agent_local_select_workspace_first": MessageLookupByLibrary.simpleMessage(
      "請先選擇並授權工作區",
    ),
    "agent_local_title": MessageLookupByLibrary.simpleMessage("真實本機檔案（Debug）"),
    "agent_local_windows_debug_only": MessageLookupByLibrary.simpleMessage(
      "真實本機 Agent 檔案操作僅可在 Windows Debug App 使用",
    ),
    "agent_local_workspace_authorized": MessageLookupByLibrary.simpleMessage(
      "已為目前 App 工作階段授權工作區",
    ),
    "agent_local_workspace_failed": MessageLookupByLibrary.simpleMessage(
      "無法授權所選工作區",
    ),
    "agent_test": MessageLookupByLibrary.simpleMessage("Agent 能力評測"),
    "albatross_backend_unsupported": MessageLookupByLibrary.simpleMessage(
      "目前 Albatross 後端暫不支援此功能",
    ),
    "albatross_binary": MessageLookupByLibrary.simpleMessage("程式"),
    "albatross_binary_compile_hint": MessageLookupByLibrary.simpleMessage(
      "Binary 可能需要根據你的機器環境自行編譯。我們推薦你使用本機 AI Agent 編譯對應的 Binary。",
    ),
    "albatross_binary_config_missing": MessageLookupByLibrary.simpleMessage(
      "缺少 Albatross 程式下載設定",
    ),
    "albatross_binary_required": MessageLookupByLibrary.simpleMessage(
      "請先選擇 Albatross 程式",
    ),
    "albatross_binary_tokenizer_source": MessageLookupByLibrary.simpleMessage(
      "Binary 和 Tokenizer 來源",
    ),
    "albatross_chat": MessageLookupByLibrary.simpleMessage("Albatross Chat"),
    "albatross_chat_description": MessageLookupByLibrary.simpleMessage(
      "使用本機 Albatross CUDA 後端聊天",
    ),
    "albatross_checking_service": MessageLookupByLibrary.simpleMessage("檢查中"),
    "albatross_compatibility_ok": MessageLookupByLibrary.simpleMessage(
      "CUDA 後端可用",
    ),
    "albatross_compatibility_warning": MessageLookupByLibrary.simpleMessage(
      "尚未確認 CUDA 相容性",
    ),
    "albatross_connected": MessageLookupByLibrary.simpleMessage(
      "已連線 Albatross",
    ),
    "albatross_connecting": MessageLookupByLibrary.simpleMessage("連線中"),
    "albatross_copy_all_logs": MessageLookupByLibrary.simpleMessage("複製全部日誌"),
    "albatross_cuda_not_detected": MessageLookupByLibrary.simpleMessage(
      "尚未偵測到 CUDA 資訊",
    ),
    "albatross_download_binary": MessageLookupByLibrary.simpleMessage("下載程式"),
    "albatross_download_tokenizer": MessageLookupByLibrary.simpleMessage(
      "下載詞表",
    ),
    "albatross_drop_files": MessageLookupByLibrary.simpleMessage(
      "拖入 exe、PTH、詞表或模型資料夾",
    ),
    "albatross_early_stage_notice": MessageLookupByLibrary.simpleMessage(
      "Albatross 目前處於非常早期的迭代開發階段。頁面展示與可用功能會持續調整，部分平台暫時僅提供設定、查看和日誌等輔助能力。",
    ),
    "albatross_endpoint": MessageLookupByLibrary.simpleMessage("服務位址"),
    "albatross_enter_chat": MessageLookupByLibrary.simpleMessage("進入聊天"),
    "albatross_exit_code": MessageLookupByLibrary.simpleMessage("退出碼"),
    "albatross_export_logs_txt": MessageLookupByLibrary.simpleMessage(
      "匯出日誌為 .txt",
    ),
    "albatross_external_service": MessageLookupByLibrary.simpleMessage("外部服務"),
    "albatross_host": MessageLookupByLibrary.simpleMessage("Host"),
    "albatross_last_error": MessageLookupByLibrary.simpleMessage("最近錯誤"),
    "albatross_launch_command": MessageLookupByLibrary.simpleMessage("啟動命令"),
    "albatross_launch_config": MessageLookupByLibrary.simpleMessage("啟動設定"),
    "albatross_launch_config_hint": MessageLookupByLibrary.simpleMessage(
      "Host 和連接埠會用於連接本機 Albatross 服務，執行中不可修改",
    ),
    "albatross_launched_by_app": MessageLookupByLibrary.simpleMessage(
      "由 RWKV Chat 啟動",
    ),
    "albatross_missing_runtime_dlls": m4,
    "albatross_model": MessageLookupByLibrary.simpleMessage("模型"),
    "albatross_model_management": MessageLookupByLibrary.simpleMessage(
      "PTH 模型",
    ),
    "albatross_model_required": MessageLookupByLibrary.simpleMessage(
      "請先選擇 PTH 模型",
    ),
    "albatross_no_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "沒有已下載的 PTH 模型",
    ),
    "albatross_no_logs": MessageLookupByLibrary.simpleMessage("暫無日誌"),
    "albatross_no_pth_candidates": MessageLookupByLibrary.simpleMessage(
      "暫無可用 PTH 模型，可選擇本機 PTH 檔案",
    ),
    "albatross_not_connected": MessageLookupByLibrary.simpleMessage(
      "未連線 Albatross",
    ),
    "albatross_not_selected": MessageLookupByLibrary.simpleMessage("未選擇"),
    "albatross_open_resource_failed": MessageLookupByLibrary.simpleMessage(
      "無法開啟資源連結",
    ),
    "albatross_parameter_hint": MessageLookupByLibrary.simpleMessage(
      "Albatross 目前沿用聊天頁的取樣參數",
    ),
    "albatross_parameters": MessageLookupByLibrary.simpleMessage("執行參數"),
    "albatross_pick_binary": MessageLookupByLibrary.simpleMessage("選擇程式"),
    "albatross_pick_model_folder": MessageLookupByLibrary.simpleMessage(
      "選擇模型資料夾",
    ),
    "albatross_pick_pth": MessageLookupByLibrary.simpleMessage("選擇 PTH"),
    "albatross_pick_tokenizer": MessageLookupByLibrary.simpleMessage("選擇詞表"),
    "albatross_port": MessageLookupByLibrary.simpleMessage("連接埠"),
    "albatross_preflight_failed": MessageLookupByLibrary.simpleMessage(
      "請檢查已高亮的 Albatross 設定區域",
    ),
    "albatross_probe_service": MessageLookupByLibrary.simpleMessage("檢查服務"),
    "albatross_pth_source": MessageLookupByLibrary.simpleMessage("PTH 檔案來源"),
    "albatross_refresh_cuda_info": MessageLookupByLibrary.simpleMessage(
      "重新整理 CUDA 資訊",
    ),
    "albatross_restart_runtime": MessageLookupByLibrary.simpleMessage(
      "重新啟動 Runtime",
    ),
    "albatross_runtime_assets": MessageLookupByLibrary.simpleMessage(
      "Runtime、詞表與 PTH 模型",
    ),
    "albatross_runtime_assets_hint": MessageLookupByLibrary.simpleMessage(
      "請從本機選擇程式、詞表和 PTH 模型",
    ),
    "albatross_runtime_logs": MessageLookupByLibrary.simpleMessage("執行日誌"),
    "albatross_runtime_management": MessageLookupByLibrary.simpleMessage(
      "Runtime 管理",
    ),
    "albatross_select_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "選擇已下載 PTH",
    ),
    "albatross_select_this_model": MessageLookupByLibrary.simpleMessage(
      "選擇此模型",
    ),
    "albatross_selected_model": MessageLookupByLibrary.simpleMessage("已選擇"),
    "albatross_service_not_running": MessageLookupByLibrary.simpleMessage(
      "Albatross 服務未執行",
    ),
    "albatross_start_chat": MessageLookupByLibrary.simpleMessage("啟動並進入聊天"),
    "albatross_stop_runtime": MessageLookupByLibrary.simpleMessage(
      "停止 Runtime",
    ),
    "albatross_system_info": MessageLookupByLibrary.simpleMessage("目前電腦"),
    "albatross_tokenizer": MessageLookupByLibrary.simpleMessage("詞表"),
    "albatross_tokenizer_config_missing": MessageLookupByLibrary.simpleMessage(
      "缺少 Albatross 詞表下載設定",
    ),
    "albatross_tokenizer_required": MessageLookupByLibrary.simpleMessage(
      "請先選擇詞表",
    ),
    "albatross_use_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "使用已下載 PTH",
    ),
    "all": MessageLookupByLibrary.simpleMessage("全部"),
    "all_done": MessageLookupByLibrary.simpleMessage("全部完成"),
    "all_prompt": MessageLookupByLibrary.simpleMessage("全部提示詞"),
    "all_the_same": MessageLookupByLibrary.simpleMessage("全部相同"),
    "allow_background_downloads": MessageLookupByLibrary.simpleMessage(
      "允許背景下載",
    ),
    "already_using_this_directory": MessageLookupByLibrary.simpleMessage(
      "已在使用此目錄",
    ),
    "analysing_result": MessageLookupByLibrary.simpleMessage("正在分析搜尋結果"),
    "api_server": MessageLookupByLibrary.simpleMessage("API 伺服器"),
    "api_server_active_request_no": MessageLookupByLibrary.simpleMessage(
      "目前請求: 無",
    ),
    "api_server_active_request_stopped": MessageLookupByLibrary.simpleMessage(
      "已停止目前請求",
    ),
    "api_server_active_request_yes": MessageLookupByLibrary.simpleMessage(
      "目前請求: 有",
    ),
    "api_server_android_foreground_hint": MessageLookupByLibrary.simpleMessage(
      "請保持 App 在前景，並讓電腦與手機連接同一 Wi-Fi",
    ),
    "api_server_chat_empty_hint": MessageLookupByLibrary.simpleMessage(
      "傳送一則訊息來測試 API",
    ),
    "api_server_chat_error": m5,
    "api_server_chat_input_hint": MessageLookupByLibrary.simpleMessage(
      "輸入訊息...",
    ),
    "api_server_chat_test": MessageLookupByLibrary.simpleMessage("對話測試"),
    "api_server_curl_hint": MessageLookupByLibrary.simpleMessage("使用範例"),
    "api_server_description": MessageLookupByLibrary.simpleMessage(
      "啟動 OpenAI 相容的本機伺服器",
    ),
    "api_server_docs": MessageLookupByLibrary.simpleMessage("API 文件"),
    "api_server_failed_to_start": m6,
    "api_server_logs": MessageLookupByLibrary.simpleMessage("請求日誌"),
    "api_server_no_active_request": MessageLookupByLibrary.simpleMessage(
      "目前沒有進行中的請求",
    ),
    "api_server_no_lan_address": MessageLookupByLibrary.simpleMessage(
      "未偵測到可供電腦存取的區域網路位址",
    ),
    "api_server_no_model": MessageLookupByLibrary.simpleMessage("未載入模型"),
    "api_server_open_dashboard": MessageLookupByLibrary.simpleMessage("開啟控制面板"),
    "api_server_port": MessageLookupByLibrary.simpleMessage("連接埠"),
    "api_server_request_count": MessageLookupByLibrary.simpleMessage("請求數"),
    "api_server_running": MessageLookupByLibrary.simpleMessage("伺服器執行中"),
    "api_server_select_model_first": MessageLookupByLibrary.simpleMessage(
      "請先選擇一個聊天模型",
    ),
    "api_server_send": MessageLookupByLibrary.simpleMessage("傳送"),
    "api_server_start": MessageLookupByLibrary.simpleMessage("啟動伺服器"),
    "api_server_started_on_port": m7,
    "api_server_starting": MessageLookupByLibrary.simpleMessage("伺服器啟動中"),
    "api_server_stop": MessageLookupByLibrary.simpleMessage("停止伺服器"),
    "api_server_stopped": MessageLookupByLibrary.simpleMessage("伺服器已停止"),
    "api_server_url": MessageLookupByLibrary.simpleMessage("伺服器位址"),
    "app_is_already_up_to_date": MessageLookupByLibrary.simpleMessage("已是最新版本"),
    "appearance": MessageLookupByLibrary.simpleMessage("外觀"),
    "appearance_mode": MessageLookupByLibrary.simpleMessage("外觀模式"),
    "application_cache_cleared": MessageLookupByLibrary.simpleMessage(
      "快取已清除，重新啟動應用後完整生效",
    ),
    "application_internal_test_group": MessageLookupByLibrary.simpleMessage(
      "應用程式內測群",
    ),
    "application_language": MessageLookupByLibrary.simpleMessage("應用語言"),
    "application_mode": MessageLookupByLibrary.simpleMessage("應用程式模式"),
    "application_settings": MessageLookupByLibrary.simpleMessage("應用程式設定"),
    "apply": MessageLookupByLibrary.simpleMessage("套用"),
    "are_you_sure_you_want_to_delete_this_model":
        MessageLookupByLibrary.simpleMessage("確定要刪除這個模型嗎？"),
    "ask": MessageLookupByLibrary.simpleMessage("提問"),
    "ask_me_anything": MessageLookupByLibrary.simpleMessage("隨意向我提問..."),
    "assistant": MessageLookupByLibrary.simpleMessage("RWKV:"),
    "auto": MessageLookupByLibrary.simpleMessage("自動"),
    "auto_detect": MessageLookupByLibrary.simpleMessage("自動偵測"),
    "back_to_chat": MessageLookupByLibrary.simpleMessage("返回聊天"),
    "background_color": MessageLookupByLibrary.simpleMessage("背景顏色"),
    "balanced": MessageLookupByLibrary.simpleMessage("均衡"),
    "batch_completion": MessageLookupByLibrary.simpleMessage("並行續寫"),
    "batch_completion_settings": MessageLookupByLibrary.simpleMessage("並行續寫設定"),
    "batch_inference": MessageLookupByLibrary.simpleMessage("並行推理"),
    "batch_inference_button": m8,
    "batch_inference_count": MessageLookupByLibrary.simpleMessage("並行推理數量"),
    "batch_inference_count_detail": m9,
    "batch_inference_count_detail_2": m10,
    "batch_inference_detail": MessageLookupByLibrary.simpleMessage(
      "開啟並行推理後，RWKV 可以同時生成多個答案",
    ),
    "batch_inference_enable_or_not": MessageLookupByLibrary.simpleMessage(
      "開啟或關閉並行推理",
    ),
    "batch_inference_running": m11,
    "batch_inference_selected": m12,
    "batch_inference_settings": MessageLookupByLibrary.simpleMessage("並行推理設定"),
    "batch_inference_short": MessageLookupByLibrary.simpleMessage("並行"),
    "batch_inference_width": MessageLookupByLibrary.simpleMessage("訊息顯示寬度"),
    "batch_inference_width_2": MessageLookupByLibrary.simpleMessage("結果顯示寬度"),
    "batch_inference_width_detail": MessageLookupByLibrary.simpleMessage(
      "並行推理每則訊息寬度",
    ),
    "batch_inference_width_detail_2": MessageLookupByLibrary.simpleMessage(
      "每條結果的寬度",
    ),
    "beginner": MessageLookupByLibrary.simpleMessage("新手模式"),
    "below_are_your_local_folders": MessageLookupByLibrary.simpleMessage(
      "以下是您本機的資料夾",
    ),
    "benchmark": MessageLookupByLibrary.simpleMessage("基準測試"),
    "benchmark_batch": m13,
    "benchmark_batch_not_supported_by_model":
        MessageLookupByLibrary.simpleMessage("模型不支援"),
    "benchmark_batch_plan_range": m14,
    "benchmark_batch_plan_single": MessageLookupByLibrary.simpleMessage(
      "Batch 1",
    ),
    "benchmark_batch_result": m15,
    "benchmark_batch_supported_up_to": m16,
    "benchmark_batch_waiting_for_backend": MessageLookupByLibrary.simpleMessage(
      "等待後端能力資訊",
    ),
    "benchmark_best_bw": MessageLookupByLibrary.simpleMessage("最佳頻寬"),
    "benchmark_best_decode": MessageLookupByLibrary.simpleMessage("最佳 Decode"),
    "benchmark_best_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "最佳 Decode / Batch",
    ),
    "benchmark_best_flops": MessageLookupByLibrary.simpleMessage("最佳 FLOPS"),
    "benchmark_current": MessageLookupByLibrary.simpleMessage("目前測試"),
    "benchmark_current_batch": m17,
    "benchmark_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "Decode / Batch",
    ),
    "benchmark_decode_progress_speed": m18,
    "benchmark_info_app_version": MessageLookupByLibrary.simpleMessage("應用版本"),
    "benchmark_info_backend": MessageLookupByLibrary.simpleMessage("後端"),
    "benchmark_info_build_mode": MessageLookupByLibrary.simpleMessage("建置模式"),
    "benchmark_info_cpu_name": MessageLookupByLibrary.simpleMessage("CPU"),
    "benchmark_info_device_model": MessageLookupByLibrary.simpleMessage("裝置型號"),
    "benchmark_info_file_size": MessageLookupByLibrary.simpleMessage("檔案大小"),
    "benchmark_info_gpu_name": MessageLookupByLibrary.simpleMessage("GPU"),
    "benchmark_info_os": MessageLookupByLibrary.simpleMessage("作業系統"),
    "benchmark_info_os_version": MessageLookupByLibrary.simpleMessage("系統版本"),
    "benchmark_info_soc_brand": MessageLookupByLibrary.simpleMessage("SoC 品牌"),
    "benchmark_info_soc_name": MessageLookupByLibrary.simpleMessage("SoC 名稱"),
    "benchmark_info_total_memory": MessageLookupByLibrary.simpleMessage("總記憶體"),
    "benchmark_info_total_vram": MessageLookupByLibrary.simpleMessage("總顯存"),
    "benchmark_peak_decode": m19,
    "benchmark_plan": MessageLookupByLibrary.simpleMessage("測試計畫"),
    "benchmark_progress": MessageLookupByLibrary.simpleMessage("基準測試進度"),
    "benchmark_progress_speed": m20,
    "benchmark_result": MessageLookupByLibrary.simpleMessage("基準測試結果"),
    "benchmark_result_speed_line": m21,
    "benchmark_run": MessageLookupByLibrary.simpleMessage("輪次"),
    "benchmark_run_status": m22,
    "benchmark_support": MessageLookupByLibrary.simpleMessage("支援狀態"),
    "benchmark_total_decode": MessageLookupByLibrary.simpleMessage("總 Decode"),
    "black": MessageLookupByLibrary.simpleMessage("黑方"),
    "black_score": MessageLookupByLibrary.simpleMessage("黑方得分"),
    "black_wins": MessageLookupByLibrary.simpleMessage("黑方獲勝！"),
    "bot_message_edited": MessageLookupByLibrary.simpleMessage(
      "機器人訊息已編輯，現在可以傳送新訊息",
    ),
    "branch_switcher_tooltip_first": MessageLookupByLibrary.simpleMessage(
      "已經是第一則訊息了",
    ),
    "branch_switcher_tooltip_last": MessageLookupByLibrary.simpleMessage(
      "已經是最後一則訊息了",
    ),
    "branch_switcher_tooltip_next": MessageLookupByLibrary.simpleMessage(
      "下一則訊息",
    ),
    "branch_switcher_tooltip_prev": MessageLookupByLibrary.simpleMessage(
      "上一則訊息",
    ),
    "browser_status": MessageLookupByLibrary.simpleMessage("瀏覽器狀態"),
    "cached_translations_disk": MessageLookupByLibrary.simpleMessage(
      "快取的翻譯 (磁碟)",
    ),
    "cached_translations_memory": MessageLookupByLibrary.simpleMessage(
      "快取的翻譯 (記憶體)",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("相機"),
    "can_not_generate": MessageLookupByLibrary.simpleMessage("無法產生"),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "cancel_all_selection": MessageLookupByLibrary.simpleMessage("取消全選"),
    "cancel_download": MessageLookupByLibrary.simpleMessage("取消下載"),
    "cancel_update": MessageLookupByLibrary.simpleMessage("暫不更新"),
    "change": MessageLookupByLibrary.simpleMessage("變更"),
    "change_selected_image": MessageLookupByLibrary.simpleMessage("更換圖片"),
    "chat": MessageLookupByLibrary.simpleMessage("開始對話"),
    "chat_copied_to_clipboard": MessageLookupByLibrary.simpleMessage("已複製到剪貼簿"),
    "chat_empty_message": MessageLookupByLibrary.simpleMessage("請輸入訊息內容"),
    "chat_history": MessageLookupByLibrary.simpleMessage("聊天記錄"),
    "chat_mode": MessageLookupByLibrary.simpleMessage("對話模式"),
    "chat_model_name": MessageLookupByLibrary.simpleMessage("模型名稱"),
    "chat_please_select_a_model": MessageLookupByLibrary.simpleMessage(
      "請選擇一個模型",
    ),
    "chat_resume": MessageLookupByLibrary.simpleMessage("繼續"),
    "chat_title": MessageLookupByLibrary.simpleMessage("RWKV 聊天"),
    "chat_welcome_to_use": m23,
    "chat_with_rwkv_model": MessageLookupByLibrary.simpleMessage("與 RWKV 模型對話"),
    "chat_you_need_download_model_if_you_want_to_use_it":
        MessageLookupByLibrary.simpleMessage("您需要先下載模型才能使用"),
    "chatting": MessageLookupByLibrary.simpleMessage("聊天中"),
    "check_for_updates": MessageLookupByLibrary.simpleMessage("檢查更新"),
    "chinese": MessageLookupByLibrary.simpleMessage("中文"),
    "chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "中文思考範本",
    ),
    "chinese_translation_result": MessageLookupByLibrary.simpleMessage(
      "中文翻譯結果",
    ),
    "chinese_web_search_template": MessageLookupByLibrary.simpleMessage(
      "中文網路搜尋範本",
    ),
    "choose_prebuilt_character": MessageLookupByLibrary.simpleMessage("選擇預設角色"),
    "clear": MessageLookupByLibrary.simpleMessage("清除"),
    "clear_application_cache": MessageLookupByLibrary.simpleMessage("清除快取"),
    "clear_application_cache_confirmation":
        MessageLookupByLibrary.simpleMessage(
          "確定要清除應用偏好和本機設定快取嗎？聊天記錄、匯出檔案和權重檔案不會被刪除。自訂模型目錄會保留。",
        ),
    "clear_memory_cache": MessageLookupByLibrary.simpleMessage("清除記憶體快取"),
    "clear_text": MessageLookupByLibrary.simpleMessage("清除文字"),
    "click_here_to_select_a_new_model": MessageLookupByLibrary.simpleMessage(
      "點擊此處選擇新模型",
    ),
    "click_here_to_start_a_new_chat": MessageLookupByLibrary.simpleMessage(
      "點擊此處開始新聊天",
    ),
    "click_plus_add_local_folder": MessageLookupByLibrary.simpleMessage(
      "點擊 + 新增本機資料夾，RWKV Chat 會掃描該資料夾下的 .pth 檔案和 RWKV .gguf 檔案，並將其作為可載入的權重",
    ),
    "click_plus_to_add_more_folders": MessageLookupByLibrary.simpleMessage(
      "點擊 + 號新增更多本機資料夾",
    ),
    "click_to_load_image": MessageLookupByLibrary.simpleMessage("點擊載入圖片"),
    "click_to_select_model": MessageLookupByLibrary.simpleMessage("點擊選擇模型"),
    "close": MessageLookupByLibrary.simpleMessage("關閉"),
    "code_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "代碼已複製到剪貼簿",
    ),
    "colon": MessageLookupByLibrary.simpleMessage("："),
    "color_theme_follow_system": MessageLookupByLibrary.simpleMessage(
      "色彩模式跟隨系統",
    ),
    "completion": MessageLookupByLibrary.simpleMessage("續寫模式"),
    "completion_mode": MessageLookupByLibrary.simpleMessage("續寫模式"),
    "completion_options": MessageLookupByLibrary.simpleMessage("生成設定"),
    "completion_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "生成設定（思考模式）",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("確認"),
    "confirm_delete_file_message": MessageLookupByLibrary.simpleMessage(
      "該檔案將在您的本機硬碟中被永久刪除",
    ),
    "confirm_delete_file_title": MessageLookupByLibrary.simpleMessage(
      "確定要刪除該檔案嗎？",
    ),
    "confirm_forget_location_message": MessageLookupByLibrary.simpleMessage(
      "忘記該位置後，該資料夾將不再顯示在本機資料夾列表中",
    ),
    "confirm_forget_location_title": MessageLookupByLibrary.simpleMessage(
      "確定要忘記該位置嗎？",
    ),
    "continue2": MessageLookupByLibrary.simpleMessage("續寫"),
    "continue_download": MessageLookupByLibrary.simpleMessage("繼續下載"),
    "continue_using_smaller_model": MessageLookupByLibrary.simpleMessage(
      "繼續使用較小模型",
    ),
    "conversation_management": MessageLookupByLibrary.simpleMessage("管理"),
    "conversation_name_cannot_be_empty": MessageLookupByLibrary.simpleMessage(
      "對話名稱不能為空",
    ),
    "conversation_name_cannot_be_longer_than_30_characters": m24,
    "conversation_token_count": MessageLookupByLibrary.simpleMessage(
      "目前對話 Token 數量",
    ),
    "conversation_token_limit_hint_short": MessageLookupByLibrary.simpleMessage(
      "建議開啟新對話",
    ),
    "conversation_token_limit_recommend_new_chat":
        MessageLookupByLibrary.simpleMessage("目前對話已超過 8,000 tokens，建議開啟新對話"),
    "conversations": MessageLookupByLibrary.simpleMessage("對話"),
    "copy_code": MessageLookupByLibrary.simpleMessage("複製代碼"),
    "copy_text": MessageLookupByLibrary.simpleMessage("複製文字"),
    "correct_count": MessageLookupByLibrary.simpleMessage("正確數"),
    "create_a_new_one_by_clicking_the_button_above":
        MessageLookupByLibrary.simpleMessage("點擊上方按鈕建立新會話"),
    "created_at": MessageLookupByLibrary.simpleMessage("建立時間"),
    "creative_recommended": MessageLookupByLibrary.simpleMessage("創意 (推薦)"),
    "creative_recommended_short": MessageLookupByLibrary.simpleMessage("創意"),
    "ctx_length_label": m25,
    "current_folder_has_no_local_models": MessageLookupByLibrary.simpleMessage(
      "目前資料夾沒有可用於 Chat 的本機模型",
    ),
    "current_model": m26,
    "current_model_from_latest_json_not_pth":
        MessageLookupByLibrary.simpleMessage("目前模型來自 latest.json 設定，未載入本機模型檔案"),
    "current_progress": m27,
    "current_task_tab_id": MessageLookupByLibrary.simpleMessage("目前任務分頁 ID"),
    "current_task_text_length": MessageLookupByLibrary.simpleMessage(
      "目前任務文字長度",
    ),
    "current_task_url": MessageLookupByLibrary.simpleMessage("目前任務 URL"),
    "current_test_item": m28,
    "current_turn": MessageLookupByLibrary.simpleMessage("目前回合"),
    "current_version": MessageLookupByLibrary.simpleMessage("當前版本"),
    "custom_difficulty": MessageLookupByLibrary.simpleMessage("自定義難度"),
    "custom_directory_set": MessageLookupByLibrary.simpleMessage("自訂目錄已設定"),
    "dark_mode": MessageLookupByLibrary.simpleMessage("深色模式"),
    "dark_mode_theme": MessageLookupByLibrary.simpleMessage("深色模式主題"),
    "decode": MessageLookupByLibrary.simpleMessage("解碼"),
    "decode_param": MessageLookupByLibrary.simpleMessage("解碼參數"),
    "decode_param_comprehensive": MessageLookupByLibrary.simpleMessage(
      "綜合（也值得試試）",
    ),
    "decode_param_comprehensive_short": MessageLookupByLibrary.simpleMessage(
      "綜合",
    ),
    "decode_param_conservative": MessageLookupByLibrary.simpleMessage(
      "保守（適合數學和程式碼）",
    ),
    "decode_param_conservative_short": MessageLookupByLibrary.simpleMessage(
      "保守",
    ),
    "decode_param_creative": MessageLookupByLibrary.simpleMessage(
      "創意（適合寫作，減少重複）",
    ),
    "decode_param_creative_short": MessageLookupByLibrary.simpleMessage("創意"),
    "decode_param_custom": MessageLookupByLibrary.simpleMessage("自訂（自己設定）"),
    "decode_param_custom_short": MessageLookupByLibrary.simpleMessage("自訂"),
    "decode_param_default_": MessageLookupByLibrary.simpleMessage("預設（預設參數）"),
    "decode_param_default_short": MessageLookupByLibrary.simpleMessage("預設"),
    "decode_param_fixed": MessageLookupByLibrary.simpleMessage("固定（最保守）"),
    "decode_param_fixed_short": MessageLookupByLibrary.simpleMessage("固定"),
    "decode_param_fixed_warning": MessageLookupByLibrary.simpleMessage(
      "固定模式會讓模型輸出非常保守，缺乏多樣性。請確認這符合你的意圖。",
    ),
    "decode_param_select_message": MessageLookupByLibrary.simpleMessage(
      "我們可以透過解碼參數控制 RWKV 的輸出風格",
    ),
    "decode_param_select_title": MessageLookupByLibrary.simpleMessage(
      "請選擇解碼參數",
    ),
    "decode_params_for_each_message": MessageLookupByLibrary.simpleMessage(
      "每條訊息的解碼參數",
    ),
    "decode_params_for_each_message_detail":
        MessageLookupByLibrary.simpleMessage("批量推理中每條訊息的解碼參數。點擊編輯每條訊息的解碼參數。"),
    "decode_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "解碼速度（tokens 每秒）",
    ),
    "default_font": MessageLookupByLibrary.simpleMessage("預設"),
    "delete": MessageLookupByLibrary.simpleMessage("刪除"),
    "delete_all": MessageLookupByLibrary.simpleMessage("全部刪除"),
    "delete_branch_confirmation_message": MessageLookupByLibrary.simpleMessage(
      "這是危險操作：將永久刪除目前訊息及其所有子節點，並同步刪除資料庫中的相關紀錄。此操作無法復原，是否繼續？",
    ),
    "delete_branch_title": MessageLookupByLibrary.simpleMessage("刪除目前訊息"),
    "delete_conversation": MessageLookupByLibrary.simpleMessage("刪除對話"),
    "delete_conversation_message": MessageLookupByLibrary.simpleMessage(
      "確定要刪除對話嗎？",
    ),
    "delete_conversations_failed": MessageLookupByLibrary.simpleMessage(
      "刪除對話失敗",
    ),
    "delete_conversations_message": m29,
    "delete_current_branch": MessageLookupByLibrary.simpleMessage("刪除目前訊息"),
    "delete_finished": MessageLookupByLibrary.simpleMessage("刪除完成"),
    "delete_mlx_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "確定要刪除這個 MLX/CoreML 快取嗎？",
    ),
    "difficulty": MessageLookupByLibrary.simpleMessage("難度"),
    "difficulty_must_be_greater_than_0": MessageLookupByLibrary.simpleMessage(
      "難度必須大於 0",
    ),
    "difficulty_must_be_less_than_81": MessageLookupByLibrary.simpleMessage(
      "難度必須小於 81",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("關閉"),
    "discord": MessageLookupByLibrary.simpleMessage("Discord"),
    "display": MessageLookupByLibrary.simpleMessage("顯示設定"),
    "dont_ask_again": MessageLookupByLibrary.simpleMessage("不再詢問"),
    "download_all": MessageLookupByLibrary.simpleMessage("下載全部"),
    "download_all_missing": MessageLookupByLibrary.simpleMessage("下載全部缺失檔案"),
    "download_app": MessageLookupByLibrary.simpleMessage("下載App"),
    "download_failed": MessageLookupByLibrary.simpleMessage("下載失敗"),
    "download_from_browser": MessageLookupByLibrary.simpleMessage("從瀏覽器下載"),
    "download_missing": MessageLookupByLibrary.simpleMessage("下載缺失檔案"),
    "download_model": MessageLookupByLibrary.simpleMessage("下載模型"),
    "download_now": MessageLookupByLibrary.simpleMessage("立即下載"),
    "download_server_": MessageLookupByLibrary.simpleMessage("下載伺服器(請試試哪個快)"),
    "download_source": MessageLookupByLibrary.simpleMessage("下載來源"),
    "downloading": MessageLookupByLibrary.simpleMessage("下載中"),
    "drag_local_model_file_to_add_folder": MessageLookupByLibrary.simpleMessage(
      "也可以把 .pth 檔案、RWKV .gguf 檔案或資料夾拖到這裡，應用會把對應資料夾加入掃描路徑",
    ),
    "draw": MessageLookupByLibrary.simpleMessage("平局！"),
    "dump_see_files": MessageLookupByLibrary.simpleMessage("自動 Dump 訊息記錄"),
    "dump_see_files_alert_message": m30,
    "dump_see_files_subtitle": MessageLookupByLibrary.simpleMessage(
      "協助我們改進演算法",
    ),
    "dump_started": MessageLookupByLibrary.simpleMessage("自動 dump 已開啟"),
    "dump_stopped": MessageLookupByLibrary.simpleMessage("自動 dump 已關閉"),
    "edit": MessageLookupByLibrary.simpleMessage("編輯"),
    "edit_original_question": MessageLookupByLibrary.simpleMessage("修改原問題"),
    "editing": MessageLookupByLibrary.simpleMessage("編輯中"),
    "en_to_zh": MessageLookupByLibrary.simpleMessage("英->中"),
    "enable_system_proxy": MessageLookupByLibrary.simpleMessage("啟用系統代理"),
    "enabled": MessageLookupByLibrary.simpleMessage("開啟"),
    "end": MessageLookupByLibrary.simpleMessage("完"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "english_translation_result": MessageLookupByLibrary.simpleMessage(
      "英文翻譯結果",
    ),
    "ensure_you_have_enough_memory_to_load_the_model":
        MessageLookupByLibrary.simpleMessage("請確保裝置記憶體充足，否則可能導致應用程式崩潰"),
    "enter_text_to_expand": MessageLookupByLibrary.simpleMessage("輸入要續寫的段落"),
    "enter_text_to_translate": MessageLookupByLibrary.simpleMessage(
      "輸入要翻譯的文字...",
    ),
    "escape_characters_rendered": MessageLookupByLibrary.simpleMessage(
      "已渲染換行符",
    ),
    "exit_editing": MessageLookupByLibrary.simpleMessage("退出編輯"),
    "experimental_features": MessageLookupByLibrary.simpleMessage("實驗性功能"),
    "experimental_features_description": MessageLookupByLibrary.simpleMessage(
      "這些功能仍在測試，體驗與行為可能會調整。",
    ),
    "expert": MessageLookupByLibrary.simpleMessage("專家模式"),
    "explore_rwkv": MessageLookupByLibrary.simpleMessage("探索RWKV"),
    "exploring": MessageLookupByLibrary.simpleMessage("探索中..."),
    "export_all_weight_files": MessageLookupByLibrary.simpleMessage("匯出全部權重檔案"),
    "export_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "所有已下載的權重檔案將作為單獨檔案匯出到所選目錄。同名檔案將被跳過。",
    ),
    "export_conversation_failed": MessageLookupByLibrary.simpleMessage(
      "匯出對話失敗",
    ),
    "export_conversation_to_txt": MessageLookupByLibrary.simpleMessage(
      "將對話匯出為 .txt 檔案",
    ),
    "export_data": MessageLookupByLibrary.simpleMessage("匯出資料"),
    "export_debug_panels_to_txt": MessageLookupByLibrary.simpleMessage(
      "匯出調試面板為 .txt",
    ),
    "export_failed": MessageLookupByLibrary.simpleMessage("匯出失敗"),
    "export_markdown_archive": MessageLookupByLibrary.simpleMessage(
      "匯出 Markdown 封存",
    ),
    "export_sqlite_database": MessageLookupByLibrary.simpleMessage(
      "匯出 SQLite 資料庫",
    ),
    "export_success": MessageLookupByLibrary.simpleMessage("匯出成功"),
    "export_title": MessageLookupByLibrary.simpleMessage("對話標題:"),
    "export_weight_file": MessageLookupByLibrary.simpleMessage("匯出權重檔案"),
    "extra_large": MessageLookupByLibrary.simpleMessage("特大 (130%)"),
    "failed_to_check_for_updates": MessageLookupByLibrary.simpleMessage(
      "檢查更新失敗",
    ),
    "failed_to_create_directory": MessageLookupByLibrary.simpleMessage(
      "建立目錄失敗",
    ),
    "failed_to_delete_file": m31,
    "fake_batch_inference_benchmark": MessageLookupByLibrary.simpleMessage(
      "並行推理 UI Benchmark",
    ),
    "file_already_exists": MessageLookupByLibrary.simpleMessage("檔案已存在"),
    "file_not_found": MessageLookupByLibrary.simpleMessage("檔案未找到"),
    "file_not_supported": MessageLookupByLibrary.simpleMessage(
      "目前檔案尚未支援，請檢查檔案名稱是否正確",
    ),
    "file_path_not_found": MessageLookupByLibrary.simpleMessage("檔案路徑未找到"),
    "files": MessageLookupByLibrary.simpleMessage("個檔案"),
    "files_moved_with_failures": m32,
    "filter": MessageLookupByLibrary.simpleMessage(
      "你好，這個問題我暫時無法回答，讓我們換個話題再聊聊吧。",
    ),
    "finish_recording": MessageLookupByLibrary.simpleMessage("錄音完成"),
    "folder_already_added": MessageLookupByLibrary.simpleMessage("該資料夾已新增"),
    "folder_not_accessible_check_permission":
        MessageLookupByLibrary.simpleMessage("該資料夾無法存取，請檢查資料夾權限"),
    "folder_not_found_on_device": MessageLookupByLibrary.simpleMessage(
      "未在您的電腦上發現該資料夾",
    ),
    "follow_system": MessageLookupByLibrary.simpleMessage("跟隨系統"),
    "follow_us_on_twitter": MessageLookupByLibrary.simpleMessage(
      "在 Twitter 上追蹤我們",
    ),
    "font_preview_markdown_asset": MessageLookupByLibrary.simpleMessage(
      "assets/lib/font_preview/font_preview_zh_Hant.md",
    ),
    "font_preview_user_message": MessageLookupByLibrary.simpleMessage(
      "Hello! 你好！這是使用者訊息的預覽。\n第二行也會跟著你調整的行距一起變化。",
    ),
    "font_setting": MessageLookupByLibrary.simpleMessage("字體設定"),
    "font_size": MessageLookupByLibrary.simpleMessage("字體大小"),
    "font_size_default": MessageLookupByLibrary.simpleMessage("預設 (100%)"),
    "font_size_follow_system": MessageLookupByLibrary.simpleMessage("字體大小跟隨系統"),
    "foo_bar": MessageLookupByLibrary.simpleMessage("foo bar"),
    "force_dark_mode": MessageLookupByLibrary.simpleMessage("強制使用深色模式"),
    "force_import": MessageLookupByLibrary.simpleMessage("強制匯入"),
    "force_import_model_message": MessageLookupByLibrary.simpleMessage(
      "此檔案已識別為 RWKV GGUF，但未收錄在應用程式設定清單中。強制匯入後可能無法載入或正常執行，應用程式不保證其可用性。是否繼續？",
    ),
    "force_import_model_title": MessageLookupByLibrary.simpleMessage(
      "強制匯入未收錄模型？",
    ),
    "forget_location_success": MessageLookupByLibrary.simpleMessage("已忘記該位置"),
    "forget_this_location": MessageLookupByLibrary.simpleMessage("忘記該位置"),
    "found_new_version_available": MessageLookupByLibrary.simpleMessage(
      "發現新版本可用",
    ),
    "frequency_penalty_with_value": m33,
    "from_model": MessageLookupByLibrary.simpleMessage("來自模型: %s"),
    "gallery": MessageLookupByLibrary.simpleMessage("相冊"),
    "game_over": MessageLookupByLibrary.simpleMessage("遊戲結束！"),
    "generate": MessageLookupByLibrary.simpleMessage("產生"),
    "generate_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("產生世界上最難的數獨"),
    "generate_random_sudoku_puzzle": MessageLookupByLibrary.simpleMessage(
      "產生隨機數獨",
    ),
    "generated_questions": MessageLookupByLibrary.simpleMessage("產生的問題"),
    "generating": MessageLookupByLibrary.simpleMessage("產生中..."),
    "github_repository": MessageLookupByLibrary.simpleMessage("Github 倉庫"),
    "go_to_home_page": MessageLookupByLibrary.simpleMessage("前往首頁"),
    "go_to_settings": MessageLookupByLibrary.simpleMessage("前往設定"),
    "got_it": MessageLookupByLibrary.simpleMessage("我知道了"),
    "hello_ask_me_anything": MessageLookupByLibrary.simpleMessage(
      "Hello, 請隨意 \n向我提問...",
    ),
    "hide_stack": MessageLookupByLibrary.simpleMessage("隱藏思維鏈堆疊"),
    "hide_translations": MessageLookupByLibrary.simpleMessage("隱藏翻譯"),
    "hint_chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "預設使用 \'<think>好的\', 在 2025-09-21 前發佈的模型中, 會自動使用 \'<think>嗯\'",
    ),
    "hint_system_prompt": MessageLookupByLibrary.simpleMessage(
      "例子: System: 你是秦始皇，使用文言文，以居高臨下的態度與人溝通。",
    ),
    "hold_to_record_release_to_send": MessageLookupByLibrary.simpleMessage(
      "按住錄音，鬆開發送",
    ),
    "home": MessageLookupByLibrary.simpleMessage("主頁"),
    "http_service_port": m34,
    "human": MessageLookupByLibrary.simpleMessage("人類"),
    "hyphen": MessageLookupByLibrary.simpleMessage("-"),
    "i_want_rwkv_to_say": MessageLookupByLibrary.simpleMessage("我想讓 RWKV 說..."),
    "idle": MessageLookupByLibrary.simpleMessage("閒置"),
    "imitate": m35,
    "imitate_fle": m36,
    "imitate_target": MessageLookupByLibrary.simpleMessage("使用"),
    "import_all_weight_files": MessageLookupByLibrary.simpleMessage("匯入全部權重檔案"),
    "import_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "選擇從此應用匯出的 ZIP 檔案。ZIP 檔案中的所有權重檔案將被匯入。如果檔案名稱相同，現有檔案將被覆蓋。",
    ),
    "import_all_weight_files_success": m37,
    "import_failed": MessageLookupByLibrary.simpleMessage("匯入失敗"),
    "import_success": MessageLookupByLibrary.simpleMessage("匯入成功"),
    "import_weight_file": MessageLookupByLibrary.simpleMessage("匯入權重檔案"),
    "in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2":
        MessageLookupByLibrary.simpleMessage("當搜尋深度和寬度都大於 2 時，將啟用上下文搜尋"),
    "inference_engine": MessageLookupByLibrary.simpleMessage("推理引擎"),
    "inference_engine_version": m38,
    "inference_is_done": MessageLookupByLibrary.simpleMessage("🎉 推理完成"),
    "inference_is_running": MessageLookupByLibrary.simpleMessage("推理中"),
    "input_chinese_text_here": MessageLookupByLibrary.simpleMessage("輸入中文文字"),
    "input_english_text_here": MessageLookupByLibrary.simpleMessage("輸入英文文字"),
    "intonations": MessageLookupByLibrary.simpleMessage("語氣詞"),
    "intro": MessageLookupByLibrary.simpleMessage(
      "歡迎探索 RWKV v7 系列大語言模型，包含 0.1B/0.4B/1.5B/2.9B 參數版本，專為行動裝置優化，載入後可完全離線執行，無需伺服器通訊",
    ),
    "invalid_puzzle": MessageLookupByLibrary.simpleMessage("無效數獨"),
    "invalid_value": MessageLookupByLibrary.simpleMessage("無效值"),
    "invalid_zip_file": MessageLookupByLibrary.simpleMessage(
      "無效的 ZIP 檔案或檔案格式無法識別",
    ),
    "its_your_turn": MessageLookupByLibrary.simpleMessage("輪到你了~"),
    "japanese": MessageLookupByLibrary.simpleMessage("日本語"),
    "join_our_discord_server": MessageLookupByLibrary.simpleMessage(
      "加入我們的 Discord 伺服器",
    ),
    "join_the_community": MessageLookupByLibrary.simpleMessage("加入社群"),
    "journal_already_saved": MessageLookupByLibrary.simpleMessage(
      "Already in the Journal",
    ),
    "journal_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "journal_changes_saved": MessageLookupByLibrary.simpleMessage(
      "Changes saved",
    ),
    "journal_chosen": MessageLookupByLibrary.simpleMessage("Chosen reply"),
    "journal_context": MessageLookupByLibrary.simpleMessage("Context"),
    "journal_continue_lesson": MessageLookupByLibrary.simpleMessage(
      "Continue last lesson",
    ),
    "journal_corrected": MessageLookupByLibrary.simpleMessage("Corrected"),
    "journal_corrected_response": MessageLookupByLibrary.simpleMessage(
      "Corrected reply (optional)",
    ),
    "journal_delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "journal_delete_example": MessageLookupByLibrary.simpleMessage(
      "Delete journal entry",
    ),
    "journal_delete_example_message": MessageLookupByLibrary.simpleMessage(
      "Delete this entry? Your chats are not affected.",
    ),
    "journal_delete_lesson": MessageLookupByLibrary.simpleMessage(
      "Delete lesson",
    ),
    "journal_delete_lesson_message": MessageLookupByLibrary.simpleMessage(
      "Delete this lesson? Anything you saved from it stays in the Training Journal.",
    ),
    "journal_edit_reward": MessageLookupByLibrary.simpleMessage("Edit reward"),
    "journal_empty": MessageLookupByLibrary.simpleMessage(
      "Nothing here yet. Long-press a Logi reply and choose Save to Journal, or turn on the star while you praise Logi.",
    ),
    "journal_excluded": MessageLookupByLibrary.simpleMessage("Excluded"),
    "journal_export": MessageLookupByLibrary.simpleMessage("Export"),
    "journal_export_empty": MessageLookupByLibrary.simpleMessage(
      "No entries to export",
    ),
    "journal_export_failed": MessageLookupByLibrary.simpleMessage(
      "Export failed",
    ),
    "journal_export_include_excluded": MessageLookupByLibrary.simpleMessage(
      "Also export excluded entries",
    ),
    "journal_export_save": MessageLookupByLibrary.simpleMessage(
      "Save to folder",
    ),
    "journal_export_share": MessageLookupByLibrary.simpleMessage("Share files"),
    "journal_exported": MessageLookupByLibrary.simpleMessage(
      "Training Journal exported",
    ),
    "journal_included": MessageLookupByLibrary.simpleMessage("Included"),
    "journal_invalid_number": MessageLookupByLibrary.simpleMessage(
      "Enter a number",
    ),
    "journal_learning": MessageLookupByLibrary.simpleMessage("Learning"),
    "journal_learning_desc": MessageLookupByLibrary.simpleMessage(
      "Lessons and practice in their own sessions",
    ),
    "journal_learning_intro": MessageLookupByLibrary.simpleMessage(
      "Learning sessions are kept apart from your ordinary chats. Each one has its own conversation and its own context, so going back and forth never replaces the other.",
    ),
    "journal_lessons": MessageLookupByLibrary.simpleMessage("Lessons"),
    "journal_make_preference": MessageLookupByLibrary.simpleMessage(
      "Make preference pair",
    ),
    "journal_new_lesson": MessageLookupByLibrary.simpleMessage("New lesson"),
    "journal_no_lessons": MessageLookupByLibrary.simpleMessage(
      "No lessons yet. Start one and it will show up here.",
    ),
    "journal_no_reply_to_reward": MessageLookupByLibrary.simpleMessage(
      "There is no Logi reply to reward yet, so no star was added",
    ),
    "journal_not_reconstructible": MessageLookupByLibrary.simpleMessage(
      "Context can\'t be fully rebuilt",
    ),
    "journal_note": MessageLookupByLibrary.simpleMessage("Note (optional)"),
    "journal_open_journal": MessageLookupByLibrary.simpleMessage(
      "Open Training Journal",
    ),
    "journal_original_response": MessageLookupByLibrary.simpleMessage(
      "Logi\'s original reply",
    ),
    "journal_reason": MessageLookupByLibrary.simpleMessage("Reason (optional)"),
    "journal_rejected": MessageLookupByLibrary.simpleMessage("Rejected reply"),
    "journal_remove_reward": MessageLookupByLibrary.simpleMessage(
      "Remove reward",
    ),
    "journal_reply_not_rewardable": MessageLookupByLibrary.simpleMessage(
      "Logi\'s last reply can\'t take a star yet, so no star was added",
    ),
    "journal_reward": MessageLookupByLibrary.simpleMessage("Reward this reply"),
    "journal_reward_removed": MessageLookupByLibrary.simpleMessage(
      "Reward removed",
    ),
    "journal_reward_value": MessageLookupByLibrary.simpleMessage(
      "Reward value",
    ),
    "journal_rewarded": MessageLookupByLibrary.simpleMessage("Rewarded"),
    "journal_save": MessageLookupByLibrary.simpleMessage("Save"),
    "journal_save_to_journal": MessageLookupByLibrary.simpleMessage(
      "Save to Journal",
    ),
    "journal_saved": MessageLookupByLibrary.simpleMessage("Saved to Journal"),
    "journal_star_off": MessageLookupByLibrary.simpleMessage("Star off"),
    "journal_star_on": MessageLookupByLibrary.simpleMessage(
      "Star on: this message will reward Logi\'s last reply",
    ),
    "journal_star_tooltip": MessageLookupByLibrary.simpleMessage(
      "Reward Logi\'s last reply with this message",
    ),
    "journal_training_journal": MessageLookupByLibrary.simpleMessage(
      "Training Journal",
    ),
    "journal_training_journal_desc": MessageLookupByLibrary.simpleMessage(
      "Review saved exchanges, rewards and corrections",
    ),
    "journal_type_preference": MessageLookupByLibrary.simpleMessage(
      "Preference pair",
    ),
    "journal_type_reward": MessageLookupByLibrary.simpleMessage("Reward"),
    "journal_type_sft": MessageLookupByLibrary.simpleMessage("Exchange"),
    "just_watch_me": MessageLookupByLibrary.simpleMessage("😎 看我表演！"),
    "korean": MessageLookupByLibrary.simpleMessage("한국어"),
    "lambada_test": MessageLookupByLibrary.simpleMessage("LAMBADA 測試"),
    "lan_server": MessageLookupByLibrary.simpleMessage("區域網路伺服器"),
    "large": MessageLookupByLibrary.simpleMessage("大 (120%)"),
    "latest_version": MessageLookupByLibrary.simpleMessage("最新版本"),
    "lazy": MessageLookupByLibrary.simpleMessage("懶"),
    "lazy_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "懶人思考範本",
    ),
    "less_than_01_gb": MessageLookupByLibrary.simpleMessage("小於 0.01 GB"),
    "license": MessageLookupByLibrary.simpleMessage("開源許可證"),
    "life_span": MessageLookupByLibrary.simpleMessage("Life Span"),
    "light_mode": MessageLookupByLibrary.simpleMessage("淺色模式"),
    "line_break_rendered": MessageLookupByLibrary.simpleMessage("已渲染換行"),
    "line_break_symbol_settings": MessageLookupByLibrary.simpleMessage("換行符設置"),
    "load_": MessageLookupByLibrary.simpleMessage("載入"),
    "load_data": MessageLookupByLibrary.simpleMessage("載入資料"),
    "loaded": MessageLookupByLibrary.simpleMessage("已載入"),
    "loading": MessageLookupByLibrary.simpleMessage("載入中..."),
    "loading_progress_percent": m39,
    "local_folder_name": m40,
    "local_models_unverified": MessageLookupByLibrary.simpleMessage(
      "本機模型（未驗證）",
    ),
    "local_pth_files_section_title": MessageLookupByLibrary.simpleMessage(
      "本機模型檔案",
    ),
    "local_pth_option_files_in_config": MessageLookupByLibrary.simpleMessage(
      "設定檔中的權重",
    ),
    "local_pth_option_local_pth_files": MessageLookupByLibrary.simpleMessage(
      "本機模型檔案",
    ),
    "local_pth_you_can_select": MessageLookupByLibrary.simpleMessage(
      "你可以選擇本機 .pth 檔案或 RWKV .gguf 檔案進行載入",
    ),
    "medium": MessageLookupByLibrary.simpleMessage("中 (110%)"),
    "memory_used": m41,
    "message_content": MessageLookupByLibrary.simpleMessage("訊息內容"),
    "message_in_queue": m42,
    "message_line_height": MessageLookupByLibrary.simpleMessage("訊息行距"),
    "message_line_height_default_hint": MessageLookupByLibrary.simpleMessage(
      "預設會使用字體與渲染器本身的行高，不是固定 1.0x。這裡的自訂範圍是 1.0x 到 2.0x。",
    ),
    "message_token_count": MessageLookupByLibrary.simpleMessage(
      "單條訊息 Token 數量",
    ),
    "mimic": MessageLookupByLibrary.simpleMessage("模仿"),
    "mlx_cache": MessageLookupByLibrary.simpleMessage("MLX/CoreML 快取"),
    "mlx_cache_notice": MessageLookupByLibrary.simpleMessage(
      "刪除 MLX/CoreML 快取可釋放磁碟空間，但下次載入對應的 MLX/CoreML 模型會更慢。",
    ),
    "mode": MessageLookupByLibrary.simpleMessage("模式"),
    "model": MessageLookupByLibrary.simpleMessage("模型"),
    "model_configuration_not_loaded": MessageLookupByLibrary.simpleMessage(
      "模型設定尚未載入，請稍後重試。",
    ),
    "model_import_size_mismatch": MessageLookupByLibrary.simpleMessage(
      "檔案大小與設定清單不一致，未匯入。",
    ),
    "model_item_ios18_weight_hint": MessageLookupByLibrary.simpleMessage(
      "升級 iOS 18+ 可使用這款權重，更快更省電",
    ),
    "model_loading": MessageLookupByLibrary.simpleMessage("模型載入中..."),
    "model_output": m43,
    "model_picker_local": MessageLookupByLibrary.simpleMessage("本機模型"),
    "model_picker_prebuilt": MessageLookupByLibrary.simpleMessage("預量化模型"),
    "model_settings": MessageLookupByLibrary.simpleMessage("模型設定"),
    "model_size_increased_please_open_a_new_conversation":
        MessageLookupByLibrary.simpleMessage("模型大小增加，請開啟一個新的對話，以提升對話品質"),
    "monospace_font_setting": MessageLookupByLibrary.simpleMessage("等寬字體設定"),
    "more": MessageLookupByLibrary.simpleMessage("更多"),
    "more_questions": MessageLookupByLibrary.simpleMessage("更多問題"),
    "moving_files": MessageLookupByLibrary.simpleMessage("正在移動檔案..."),
    "multi_question_continue": MessageLookupByLibrary.simpleMessage("繼續對話"),
    "multi_question_entry_detail": MessageLookupByLibrary.simpleMessage(
      "同時提出多個問題，並行取得回答",
    ),
    "multi_question_input_hint": MessageLookupByLibrary.simpleMessage(
      "輸入你的問題...",
    ),
    "multi_question_no_answer": MessageLookupByLibrary.simpleMessage("暫無回答"),
    "multi_question_send_all": MessageLookupByLibrary.simpleMessage("全部傳送"),
    "multi_question_title": MessageLookupByLibrary.simpleMessage("多問題並行"),
    "multi_thread": MessageLookupByLibrary.simpleMessage("多執行緒"),
    "my_voice": MessageLookupByLibrary.simpleMessage("我的聲音"),
    "neko": MessageLookupByLibrary.simpleMessage("Neko"),
    "network_error": MessageLookupByLibrary.simpleMessage("網路錯誤"),
    "new_chat": MessageLookupByLibrary.simpleMessage("新聊天"),
    "new_chat_started": MessageLookupByLibrary.simpleMessage("開始新聊天"),
    "new_chat_template": MessageLookupByLibrary.simpleMessage("新對話範本"),
    "new_chat_template_helper_text": MessageLookupByLibrary.simpleMessage(
      "每次新對話將插入此內容，用兩個換行分隔，例如：\n你好，你是誰？\n\n你好，我是RWKV，有什麼可以幫助你的嗎",
    ),
    "new_conversation": MessageLookupByLibrary.simpleMessage("開始新對話"),
    "new_game": MessageLookupByLibrary.simpleMessage("新遊戲"),
    "new_version_available": MessageLookupByLibrary.simpleMessage("新版本可用"),
    "new_version_found": MessageLookupByLibrary.simpleMessage("發現新版本"),
    "no_audio_file": MessageLookupByLibrary.simpleMessage("沒有音訊檔案"),
    "no_browser_windows_connected": MessageLookupByLibrary.simpleMessage(
      "沒有連接的瀏覽器視窗",
    ),
    "no_cell_available": MessageLookupByLibrary.simpleMessage("無子可下"),
    "no_conversation_yet": MessageLookupByLibrary.simpleMessage("目前還沒有對話"),
    "no_conversations_yet": MessageLookupByLibrary.simpleMessage("暫時還沒有任何對話"),
    "no_data": MessageLookupByLibrary.simpleMessage("無資料"),
    "no_files_in_zip": MessageLookupByLibrary.simpleMessage(
      "ZIP 檔案中未找到有效的權重檔案",
    ),
    "no_latest_version_info": MessageLookupByLibrary.simpleMessage("沒有最新版本資訊"),
    "no_local_folders": MessageLookupByLibrary.simpleMessage(
      "你還沒有新增包含模型檔案的本機資料夾",
    ),
    "no_local_pth_loaded_yet": MessageLookupByLibrary.simpleMessage(
      "暫無已載入的本機模型檔案",
    ),
    "no_message_to_export": MessageLookupByLibrary.simpleMessage("沒有可匯出的訊息"),
    "no_model_selected": MessageLookupByLibrary.simpleMessage("未選擇模型"),
    "no_puzzle": MessageLookupByLibrary.simpleMessage("沒有數獨"),
    "no_weight_files_guide_message": MessageLookupByLibrary.simpleMessage(
      "您還沒有下載任何權重檔案。前往首頁下載並體驗應用。",
    ),
    "no_weight_files_guide_title": MessageLookupByLibrary.simpleMessage(
      "暫無權重檔案",
    ),
    "no_weight_files_to_export": MessageLookupByLibrary.simpleMessage(
      "沒有可匯出的權重檔案",
    ),
    "not_all_the_same": MessageLookupByLibrary.simpleMessage("不完全相同"),
    "not_syncing": MessageLookupByLibrary.simpleMessage("未同步"),
    "npu_not_supported_title": m44,
    "npu_recommendation_divider": MessageLookupByLibrary.simpleMessage(
      "推薦選擇上方 NPU 模型",
    ),
    "number": MessageLookupByLibrary.simpleMessage("數字"),
    "nyan_nyan": MessageLookupByLibrary.simpleMessage("Nyan~~,Nyan~~"),
    "ocr_guide_text": m45,
    "ocr_title": MessageLookupByLibrary.simpleMessage("OCR"),
    "off": MessageLookupByLibrary.simpleMessage("關閉"),
    "offline_translator": MessageLookupByLibrary.simpleMessage("離線翻譯"),
    "offline_translator_detail": MessageLookupByLibrary.simpleMessage("離線翻譯文字"),
    "offline_translator_server": MessageLookupByLibrary.simpleMessage(
      "離線翻譯伺服器",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("確定"),
    "open_containing_folder": MessageLookupByLibrary.simpleMessage("開啟所在資料夾"),
    "open_database_folder": MessageLookupByLibrary.simpleMessage("開啟資料庫資料夾"),
    "open_debug_log_panel": MessageLookupByLibrary.simpleMessage("打開調試日誌面板"),
    "open_folder": MessageLookupByLibrary.simpleMessage("開啟資料夾"),
    "open_folder_create_failed": m46,
    "open_folder_created_success": MessageLookupByLibrary.simpleMessage(
      "空資料夾建立成功。",
    ),
    "open_folder_creating_empty": MessageLookupByLibrary.simpleMessage(
      "資料夾不存在，正在建立空資料夾。",
    ),
    "open_folder_path_is_null": MessageLookupByLibrary.simpleMessage(
      "資料夾路徑為空。",
    ),
    "open_folder_unsupported_on_platform": m47,
    "open_official_download_page": MessageLookupByLibrary.simpleMessage(
      "開啟官方下載頁",
    ),
    "open_state_panel": MessageLookupByLibrary.simpleMessage("打開狀態面板"),
    "or_select_a_wav_file_to_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage("或者選擇一個 wav 檔案，讓 RWKV 模仿它。"),
    "or_you_can_start_a_new_empty_chat": MessageLookupByLibrary.simpleMessage(
      "或開始一個空白聊天",
    ),
    "othello_title": MessageLookupByLibrary.simpleMessage("RWKV 黑白棋"),
    "other_files": MessageLookupByLibrary.simpleMessage(
      "其他檔案 (這些檔案可能是已經過期或不再支援的權重 RWKV Chat 無需再使用它們)",
    ),
    "other_settings": MessageLookupByLibrary.simpleMessage("其他設定"),
    "output": MessageLookupByLibrary.simpleMessage("輸出"),
    "overseas": MessageLookupByLibrary.simpleMessage("(境外)"),
    "overwrite": MessageLookupByLibrary.simpleMessage("覆蓋"),
    "overwrite_file_confirmation": MessageLookupByLibrary.simpleMessage(
      "檔案已存在，是否要覆蓋？",
    ),
    "parameter_description": MessageLookupByLibrary.simpleMessage("參數說明"),
    "parameter_description_detail": MessageLookupByLibrary.simpleMessage(
      "Temperature: 控制輸出的隨機性。較高的值（如 0.8）使輸出更具創意和隨機性；較低的值（如 0.2）使輸出更集中和確定。\n\nTop P: 控制輸出的多樣性。模型僅考慮累積機率達到 Top P 的 token。較低的值（如 0.5）會忽略低機率的詞，使輸出更相關。\n\nPresence Penalty: 根據 token 是否已在文字中出現來懲罰它們。正值會增加模型談論新主題的可能性。\n\nFrequency Penalty: 根據 token 在文字中出現的頻率來懲罰它們。正值會減少模型逐字重複同一行的可能性。\n\nPenalty Decay: 控制懲罰隨距離的衰減程度。",
    ),
    "parameter_help_frequency_penalty": MessageLookupByLibrary.simpleMessage(
      "根據詞元（token，也就是文字片段）的出現次數抑制重複。出現越頻繁，受到的影響越大。\n\n調高：更強地減少反覆使用相同的詞。\n調低：更容易保留重複的表達。\n\n過高可能影響表達的連貫性。",
    ),
    "parameter_help_label": m48,
    "parameter_help_max_length": MessageLookupByLibrary.simpleMessage(
      "限制單次最多生成多少個 token，包括生成的思考內容。Token 是文字片段，不等同於字數或單字數。\n\n調低：更早達到上限，回答可能被截斷。\n調高：允許繼續生成更長的內容，可能耗時更多。\n\n這是上限，模型也可能提前結束。",
    ),
    "parameter_help_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "控制重複懲罰隨生成過程減弱的速度。\n\n調低（如 0.990）：更快減弱，較早出現的詞更容易再次使用。\n調高（如 0.999）：更慢減弱，抑制重複的影響持續更久。\n\n它不改變模型的上下文記憶長度。",
    ),
    "parameter_help_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "降低再次使用已經出現過的詞元（token，也就是文字片段）的傾向。\n\n調高：更傾向換一種用詞。\n調低：更容易重用之前的詞。\n\n過高可能影響需要重複名稱、術語或程式碼的內容。",
    ),
    "parameter_help_temperature": MessageLookupByLibrary.simpleMessage(
      "控制選詞的隨機程度。\n\n調低：更傾向常見、穩妥的表達。\n調高：用詞和表達更多樣，也更容易偏題。\n\n不確定時保留預設值。調低不代表答案一定正確。",
    ),
    "parameter_help_top_p": MessageLookupByLibrary.simpleMessage(
      "控制下一步選詞的候選範圍。模型按機率從高到低保留候選，直到累計機率達到 Top P。\n\n調低：選擇更集中。\n調高：允許更多不同的表達。\n\n例如 0.5 表示候選的累計機率約為 50%，不是只使用一半的詞彙。",
    ),
    "path_label": m49,
    "pause": MessageLookupByLibrary.simpleMessage("暫停"),
    "paused_reply_edit_hint": MessageLookupByLibrary.simpleMessage(
      "回答已暫停。如果剛才的問題需要調整，修改原問題後重新生成會更準確。",
    ),
    "paused_reply_guidance_feature": MessageLookupByLibrary.simpleMessage(
      "暫停回答後的提問修正提示",
    ),
    "paused_reply_guidance_feature_description":
        MessageLookupByLibrary.simpleMessage("回答暫停後，提示修改原問題並重新生成。"),
    "penalty_decay_with_value": m50,
    "performance_test": MessageLookupByLibrary.simpleMessage("效能測試"),
    "performance_test_description": MessageLookupByLibrary.simpleMessage(
      "測試速度和準確率",
    ),
    "perplexity": MessageLookupByLibrary.simpleMessage("困惑度"),
    "players": MessageLookupByLibrary.simpleMessage("玩家"),
    "playing_partial_generated_audio": MessageLookupByLibrary.simpleMessage(
      "正在播放部分已產生的語音",
    ),
    "please_check_the_result": MessageLookupByLibrary.simpleMessage("請檢查結果"),
    "please_enter_a_number_0_means_empty": MessageLookupByLibrary.simpleMessage(
      "請輸入一個數字。0 表示空。",
    ),
    "please_enter_conversation_name": MessageLookupByLibrary.simpleMessage(
      "請輸入對話名稱",
    ),
    "please_enter_text_to_generate_tts": MessageLookupByLibrary.simpleMessage(
      "請輸入文字以生成語音",
    ),
    "please_enter_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "請輸入難度",
    ),
    "please_entry_some_text_to_continue": MessageLookupByLibrary.simpleMessage(
      "請先輸入要續寫的段落",
    ),
    "please_grant_permission_to_use_microphone":
        MessageLookupByLibrary.simpleMessage("請授予使用麥克風的權限"),
    "please_load_model_first": MessageLookupByLibrary.simpleMessage("請先載入模型"),
    "please_manually_migrate_files": MessageLookupByLibrary.simpleMessage(
      "路徑已更新，如需遷移檔案請手動選擇並移動。",
    ),
    "please_select_a_branch_to_continue_the_conversation":
        MessageLookupByLibrary.simpleMessage("請選擇您喜歡的分支以進行接下來的對話"),
    "please_select_a_spk_or_a_wav_file": MessageLookupByLibrary.simpleMessage(
      "請選擇一個預設聲音或錄製自己的聲音",
    ),
    "please_select_a_world_type": MessageLookupByLibrary.simpleMessage(
      "請選擇任務類型",
    ),
    "please_select_an_image_first": MessageLookupByLibrary.simpleMessage(
      "請先選擇一個圖片",
    ),
    "please_select_an_image_from_the_following_options":
        MessageLookupByLibrary.simpleMessage("請從以下選項中選擇一個圖片"),
    "please_select_application_language": MessageLookupByLibrary.simpleMessage(
      "請選擇應用程式語言",
    ),
    "please_select_font_size": MessageLookupByLibrary.simpleMessage("請選擇字體大小"),
    "please_select_model": MessageLookupByLibrary.simpleMessage("請選擇模型"),
    "please_select_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "請選擇難度",
    ),
    "please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index":
        m51,
    "please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages":
        MessageLookupByLibrary.simpleMessage("請選擇要為所有消息設定的取樣和懲罰參數"),
    "please_wait_for_it_to_finish": MessageLookupByLibrary.simpleMessage(
      "請等待推理完成",
    ),
    "please_wait_for_the_model_to_finish_generating":
        MessageLookupByLibrary.simpleMessage("請等待模型產生完成"),
    "please_wait_for_the_model_to_generate":
        MessageLookupByLibrary.simpleMessage("請等待模型產生"),
    "please_wait_for_the_model_to_load": MessageLookupByLibrary.simpleMessage(
      "請等待模型載入",
    ),
    "power_user": MessageLookupByLibrary.simpleMessage("進階模式"),
    "prebuilt": MessageLookupByLibrary.simpleMessage("預設"),
    "prebuilt_models_intro": MessageLookupByLibrary.simpleMessage(
      "以下是 RWKV Chat 預先量化好的模型",
    ),
    "prebuilt_voices": MessageLookupByLibrary.simpleMessage("預設聲音"),
    "prefer": MessageLookupByLibrary.simpleMessage("使用"),
    "prefer_chinese": MessageLookupByLibrary.simpleMessage("使用中文推理"),
    "prefill": MessageLookupByLibrary.simpleMessage("預填充"),
    "prefill_progress_percent": m52,
    "prefill_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "預填充速度（tokens 每秒）",
    ),
    "prefix_bank": MessageLookupByLibrary.simpleMessage("前綴組"),
    "prefix_examples": MessageLookupByLibrary.simpleMessage("前綴示例"),
    "presence_penalty_with_value": m53,
    "preview": MessageLookupByLibrary.simpleMessage("預覽"),
    "processing_image": MessageLookupByLibrary.simpleMessage("正在處理圖片..."),
    "prompt": MessageLookupByLibrary.simpleMessage("提示詞"),
    "prompt_template": MessageLookupByLibrary.simpleMessage("Prompt 範本"),
    "qq_group_1": MessageLookupByLibrary.simpleMessage("QQ 群 1"),
    "qq_group_2": MessageLookupByLibrary.simpleMessage("QQ 群 2"),
    "quantization": MessageLookupByLibrary.simpleMessage("量化"),
    "question": MessageLookupByLibrary.simpleMessage("問題"),
    "question_generator": MessageLookupByLibrary.simpleMessage("問題產生器"),
    "question_generator_context_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage("如果留空，RWKV 會根據上下文產生問題"),
    "question_generator_count": MessageLookupByLibrary.simpleMessage("生成數量"),
    "question_generator_empty_chat_batch_hint":
        MessageLookupByLibrary.simpleMessage(
          "選好上方的問題開頭後，點一下產生，RWKV 會先幫你想幾個可以直接提問的問題。",
        ),
    "question_generator_empty_chat_hint": MessageLookupByLibrary.simpleMessage(
      "選好上方的問題開頭後，點一下產生，RWKV 會先幫你想一個可以直接提問的問題。",
    ),
    "question_generator_language_switched_hint":
        MessageLookupByLibrary.simpleMessage(
          "切換語言後，上方可選的問題開頭也會一起改變。挑一個順手的開頭，再讓 RWKV 接著往下想就好。",
        ),
    "question_generator_mock_batch_description":
        MessageLookupByLibrary.simpleMessage("一時想不到怎麼問？讓 RWKV 多幫你想幾個問題吧。"),
    "question_generator_mock_description": MessageLookupByLibrary.simpleMessage(
      "不知道怎麼開口比較好？讓 RWKV 先幫你想一個吧。",
    ),
    "question_generator_prefix_guide": MessageLookupByLibrary.simpleMessage(
      "點一下不同的問題開頭，RWKV 會順著這個開頭繼續幫你產生問題。你也可以直接改下面的輸入框，寫一個更符合你想法的開頭。",
    ),
    "question_generator_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage("在這裡寫下你想要的問題開頭..."),
    "question_generator_prefix_required": MessageLookupByLibrary.simpleMessage(
      "請先輸入一個問題前綴",
    ),
    "question_generator_prefixes": MessageLookupByLibrary.simpleMessage("問題前綴"),
    "question_generator_question_action_guide":
        MessageLookupByLibrary.simpleMessage("點擊已產生的問題，即可貼到對話輸入框。"),
    "question_generator_tap_generate_hint": m54,
    "question_language": MessageLookupByLibrary.simpleMessage(
      "我想讓 RWKV 以這種語言提問...",
    ),
    "queued_x": m55,
    "quick_thinking": MessageLookupByLibrary.simpleMessage("快思考"),
    "quick_thinking_enabled": MessageLookupByLibrary.simpleMessage("快思考已經開啟"),
    "reached_bottom": MessageLookupByLibrary.simpleMessage("敬請期待"),
    "real_time_update": MessageLookupByLibrary.simpleMessage("即時更新"),
    "reason": MessageLookupByLibrary.simpleMessage("推理"),
    "reasoning_enabled": MessageLookupByLibrary.simpleMessage("推理模式"),
    "recording_your_voice": MessageLookupByLibrary.simpleMessage("正在錄音..."),
    "reference_source": MessageLookupByLibrary.simpleMessage("搜尋來源"),
    "refresh": MessageLookupByLibrary.simpleMessage("刷新"),
    "refresh_complete": MessageLookupByLibrary.simpleMessage("重新整理完成"),
    "refreshed": MessageLookupByLibrary.simpleMessage("已刷新"),
    "regenerate": MessageLookupByLibrary.simpleMessage("重新產生"),
    "remaining": MessageLookupByLibrary.simpleMessage("剩餘時間："),
    "rename": MessageLookupByLibrary.simpleMessage("重新命名"),
    "render_newline_directly": MessageLookupByLibrary.simpleMessage("直接渲染換行"),
    "render_space_symbol": MessageLookupByLibrary.simpleMessage("渲染空格符號"),
    "report_an_issue_on_github": MessageLookupByLibrary.simpleMessage(
      "在 Github 上回報問題",
    ),
    "reselect_model": MessageLookupByLibrary.simpleMessage("重新選擇模型"),
    "reset": MessageLookupByLibrary.simpleMessage("重設"),
    "reset_to_default": MessageLookupByLibrary.simpleMessage("恢復預設"),
    "reset_to_default_directory": MessageLookupByLibrary.simpleMessage(
      "已恢復預設目錄",
    ),
    "response_style": MessageLookupByLibrary.simpleMessage("回答方式"),
    "response_style_auto_switched_to_jin": MessageLookupByLibrary.simpleMessage(
      "已自動切換為今風格",
    ),
    "response_style_batch_not_supported": m56,
    "response_style_button": MessageLookupByLibrary.simpleMessage("風格"),
    "response_style_keep_one": MessageLookupByLibrary.simpleMessage(
      "至少保留一種表達風格",
    ),
    "response_style_many": MessageLookupByLibrary.simpleMessage("多種風格"),
    "response_style_random_questions": m57,
    "response_style_random_questions_not_enough": m58,
    "response_style_route_en": MessageLookupByLibrary.simpleMessage("英文回答"),
    "response_style_route_en_detail": MessageLookupByLibrary.simpleMessage(
      "最終回答只使用英文",
    ),
    "response_style_route_gu": MessageLookupByLibrary.simpleMessage("古"),
    "response_style_route_gu_detail": MessageLookupByLibrary.simpleMessage(
      "偏文言的語氣",
    ),
    "response_style_route_ja_detail": MessageLookupByLibrary.simpleMessage(
      "用日語直接回答",
    ),
    "response_style_route_jin": MessageLookupByLibrary.simpleMessage("今"),
    "response_style_route_jin_detail": MessageLookupByLibrary.simpleMessage(
      "自然、直接",
    ),
    "response_style_route_mao": MessageLookupByLibrary.simpleMessage("猫"),
    "response_style_route_mao_detail": MessageLookupByLibrary.simpleMessage(
      "可愛一點，多喵",
    ),
    "response_style_route_yue_detail": MessageLookupByLibrary.simpleMessage(
      "香港書面粵語",
    ),
    "restore_default": MessageLookupByLibrary.simpleMessage("恢復預設"),
    "result": MessageLookupByLibrary.simpleMessage("結果"),
    "resume": MessageLookupByLibrary.simpleMessage("恢復"),
    "role_play": MessageLookupByLibrary.simpleMessage("角色扮演"),
    "role_play_intro": MessageLookupByLibrary.simpleMessage("扮演你喜歡的角色"),
    "runtime_log_panel": MessageLookupByLibrary.simpleMessage("運行日誌面板"),
    "russian": MessageLookupByLibrary.simpleMessage("Русский"),
    "rwkv": MessageLookupByLibrary.simpleMessage("RWKV"),
    "rwkv_chat": MessageLookupByLibrary.simpleMessage("RWKV 聊天"),
    "rwkv_othello": MessageLookupByLibrary.simpleMessage("RWKV 黑白棋"),
    "sampler_options": MessageLookupByLibrary.simpleMessage("取樣設定"),
    "sampler_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "取樣設定（思考模式）",
    ),
    "save": MessageLookupByLibrary.simpleMessage("儲存"),
    "scan_qrcode": MessageLookupByLibrary.simpleMessage("掃描二維碼"),
    "scanning_folder_for_pth": MessageLookupByLibrary.simpleMessage(
      "正在掃描該資料夾中的 .pth 檔案和 RWKV .gguf 檔案",
    ),
    "screen_orientation": MessageLookupByLibrary.simpleMessage("螢幕方向"),
    "screen_rotation": MessageLookupByLibrary.simpleMessage("螢幕旋轉"),
    "screen_rotation_subtitle": MessageLookupByLibrary.simpleMessage(
      "允許直向和橫向佈局",
    ),
    "screen_width": MessageLookupByLibrary.simpleMessage("螢幕寬度"),
    "search": MessageLookupByLibrary.simpleMessage("搜尋"),
    "search_breadth": MessageLookupByLibrary.simpleMessage("搜尋寬度"),
    "search_depth": MessageLookupByLibrary.simpleMessage("搜尋深度"),
    "search_failed": MessageLookupByLibrary.simpleMessage("搜尋失敗"),
    "searching": MessageLookupByLibrary.simpleMessage("搜尋中..."),
    "see": MessageLookupByLibrary.simpleMessage("圖像問答"),
    "select_a_model": MessageLookupByLibrary.simpleMessage("選擇模型"),
    "select_a_world_type": MessageLookupByLibrary.simpleMessage("選擇任務類型"),
    "select_all": MessageLookupByLibrary.simpleMessage("全選"),
    "select_from_file": MessageLookupByLibrary.simpleMessage("選擇圖片檔案"),
    "select_from_library": MessageLookupByLibrary.simpleMessage("從相簿選擇"),
    "select_image": MessageLookupByLibrary.simpleMessage("選擇圖片"),
    "select_local_pth_file_button": MessageLookupByLibrary.simpleMessage(
      "選擇本機模型檔案",
    ),
    "select_model": MessageLookupByLibrary.simpleMessage("選擇模型"),
    "select_new_image": MessageLookupByLibrary.simpleMessage("選擇圖片"),
    "select_the_decode_parameters_to_set_all_to_for_index":
        MessageLookupByLibrary.simpleMessage("請從下方選擇預設參數，或點擊「自定義」進行手動配置"),
    "select_weights_or_local_pth_hint": MessageLookupByLibrary.simpleMessage(
      "選擇設定檔中的權重或本機模型檔案",
    ),
    "selected_count": m59,
    "send_message_to_rwkv": MessageLookupByLibrary.simpleMessage("傳送訊息給 RWKV"),
    "server_error": MessageLookupByLibrary.simpleMessage("伺服器錯誤"),
    "session_configuration": MessageLookupByLibrary.simpleMessage("會話組態"),
    "set_all_batch_params": MessageLookupByLibrary.simpleMessage("設置全部批量參數"),
    "set_all_to_question_mark": MessageLookupByLibrary.simpleMessage(
      "全部設定為 ???",
    ),
    "set_custom_directory": MessageLookupByLibrary.simpleMessage("設定自訂目錄"),
    "set_the_value_of_grid": MessageLookupByLibrary.simpleMessage("設定網格值"),
    "settings": MessageLookupByLibrary.simpleMessage("設定"),
    "share": MessageLookupByLibrary.simpleMessage("分享"),
    "share_chat": MessageLookupByLibrary.simpleMessage("分享聊天"),
    "show_prefill_log_only": MessageLookupByLibrary.simpleMessage(
      "僅顯示 Prefill 日誌",
    ),
    "show_stack": MessageLookupByLibrary.simpleMessage("顯示思維鏈堆疊"),
    "show_translations": MessageLookupByLibrary.simpleMessage("顯示翻譯"),
    "single_thread": MessageLookupByLibrary.simpleMessage("單執行緒"),
    "size_recommendation": MessageLookupByLibrary.simpleMessage(
      "推薦至少選擇 1.5B 模型，效果更好",
    ),
    "skip_this_version": MessageLookupByLibrary.simpleMessage("跳過此版本"),
    "small": MessageLookupByLibrary.simpleMessage("小 (90%)"),
    "source_code": MessageLookupByLibrary.simpleMessage("原始碼"),
    "source_text": m60,
    "space_rendered": MessageLookupByLibrary.simpleMessage("已渲染空格"),
    "space_symbol_settings": MessageLookupByLibrary.simpleMessage("空格符設置"),
    "space_symbol_style": MessageLookupByLibrary.simpleMessage("空格符樣式"),
    "space_symbols_rendered": MessageLookupByLibrary.simpleMessage("已渲染空格符號"),
    "speed": MessageLookupByLibrary.simpleMessage("下載速度："),
    "start": MessageLookupByLibrary.simpleMessage("開始"),
    "start_a_new_chat": MessageLookupByLibrary.simpleMessage("開始新聊天"),
    "start_a_new_chat_by_clicking_the_button_below":
        MessageLookupByLibrary.simpleMessage("點擊下方按鈕開始新聊天"),
    "start_a_new_game": MessageLookupByLibrary.simpleMessage("開始對局"),
    "start_download_updates_": MessageLookupByLibrary.simpleMessage(
      "開始後台下載更新...",
    ),
    "start_service": MessageLookupByLibrary.simpleMessage("啟動服務"),
    "start_service_and_open_browser": MessageLookupByLibrary.simpleMessage(
      "啟動服務並開啟支援的瀏覽器頁面。",
    ),
    "start_test": MessageLookupByLibrary.simpleMessage("開始測試"),
    "start_testing": MessageLookupByLibrary.simpleMessage("開始測試"),
    "start_to_chat": MessageLookupByLibrary.simpleMessage("開始聊天"),
    "start_to_inference": MessageLookupByLibrary.simpleMessage("開始推理"),
    "starting": MessageLookupByLibrary.simpleMessage("啟動中..."),
    "state_list": MessageLookupByLibrary.simpleMessage("State 列表"),
    "state_panel": MessageLookupByLibrary.simpleMessage("狀態面板"),
    "status": MessageLookupByLibrary.simpleMessage("狀態"),
    "stop": MessageLookupByLibrary.simpleMessage("停止"),
    "stop_service": MessageLookupByLibrary.simpleMessage("停止服務"),
    "stop_test": MessageLookupByLibrary.simpleMessage("停止測試"),
    "stopping": MessageLookupByLibrary.simpleMessage("停止中..."),
    "storage_permission_not_granted": MessageLookupByLibrary.simpleMessage(
      "儲存權限未授予",
    ),
    "str_downloading_info": MessageLookupByLibrary.simpleMessage(
      "下載 %.1f% 速度 %.1fMB/s 剩餘 %s",
    ),
    "str_model_selection_dialog_hint": MessageLookupByLibrary.simpleMessage(
      "推薦至少選擇1.5B模型，更大的2.9B模型更好",
    ),
    "str_please_disable_battery_opt_": MessageLookupByLibrary.simpleMessage(
      "請關閉電池優化以允許背景下載，否則切換到其他應用程式時下載可能會被暫停",
    ),
    "str_please_select_app_mode_": MessageLookupByLibrary.simpleMessage(
      "請根據您對 AI 和 LLM 的了解程度選擇應用程式模式。",
    ),
    "style": MessageLookupByLibrary.simpleMessage("風格"),
    "submit": MessageLookupByLibrary.simpleMessage("提交"),
    "sudoku_easy": MessageLookupByLibrary.simpleMessage("入門"),
    "sudoku_hard": MessageLookupByLibrary.simpleMessage("專家"),
    "sudoku_medium": MessageLookupByLibrary.simpleMessage("普通"),
    "suggest": MessageLookupByLibrary.simpleMessage("推薦"),
    "switch_to_creative_mode_for_better_exp":
        MessageLookupByLibrary.simpleMessage("建議選擇 “創意模式”, 以便獲得更好的體驗"),
    "syncing": MessageLookupByLibrary.simpleMessage("同步中"),
    "system_mode": MessageLookupByLibrary.simpleMessage("跟隨系統"),
    "system_prompt": MessageLookupByLibrary.simpleMessage("系統提示詞"),
    "tag_date": MessageLookupByLibrary.simpleMessage("日期"),
    "tag_day_of_week": MessageLookupByLibrary.simpleMessage("星期"),
    "tag_time": MessageLookupByLibrary.simpleMessage("時間"),
    "take_photo": MessageLookupByLibrary.simpleMessage("拍照"),
    "target_text": m61,
    "technical_research_group": MessageLookupByLibrary.simpleMessage("技術研發群"),
    "temperature_with_value": m62,
    "test_data": MessageLookupByLibrary.simpleMessage("測試資料"),
    "test_result": MessageLookupByLibrary.simpleMessage("測試結果"),
    "test_results": MessageLookupByLibrary.simpleMessage("測試結果"),
    "testing": MessageLookupByLibrary.simpleMessage("測試中..."),
    "text": MessageLookupByLibrary.simpleMessage("文字"),
    "text_color": MessageLookupByLibrary.simpleMessage("文字顏色"),
    "text_completion_mode": MessageLookupByLibrary.simpleMessage("文字補全模式"),
    "the_puzzle_is_not_valid": MessageLookupByLibrary.simpleMessage("數獨無效"),
    "theme_classic": MessageLookupByLibrary.simpleMessage("經典"),
    "theme_dim": MessageLookupByLibrary.simpleMessage("深色"),
    "theme_forest": MessageLookupByLibrary.simpleMessage("松林"),
    "theme_glacier": MessageLookupByLibrary.simpleMessage("冰川"),
    "theme_light": MessageLookupByLibrary.simpleMessage("淺色"),
    "theme_lights_out": MessageLookupByLibrary.simpleMessage("黑色"),
    "theme_midnight": MessageLookupByLibrary.simpleMessage("午夜藍"),
    "theme_paper": MessageLookupByLibrary.simpleMessage("紙白"),
    "theme_save_failed": MessageLookupByLibrary.simpleMessage("無法儲存主題，請重新選擇。"),
    "theme_styles": MessageLookupByLibrary.simpleMessage("主題"),
    "theme_styles_hint": MessageLookupByLibrary.simpleMessage(
      "為整個應用程式選擇一種風格。淺色或深色可在顯示設定中切換。",
    ),
    "then_you_can_start_to_chat_with_rwkv":
        MessageLookupByLibrary.simpleMessage("然後您就可以開始與 RWKV 對話了"),
    "think_button_mode_en": m63,
    "think_button_mode_en_long": m64,
    "think_button_mode_en_short": m65,
    "think_button_mode_fast": m66,
    "think_mode_selector_message": MessageLookupByLibrary.simpleMessage(
      "推理模式會影響模型在推理時的表現",
    ),
    "think_mode_selector_recommendation": MessageLookupByLibrary.simpleMessage(
      "建議至少選擇【推理-快】",
    ),
    "think_mode_selector_title": MessageLookupByLibrary.simpleMessage(
      "請選擇推理模式",
    ),
    "thinking": MessageLookupByLibrary.simpleMessage("思考中..."),
    "thinking_mode_alert_footer": MessageLookupByLibrary.simpleMessage("模式"),
    "thinking_mode_auto": m67,
    "thinking_mode_button_auto": MessageLookupByLibrary.simpleMessage("中"),
    "thinking_mode_button_en": MessageLookupByLibrary.simpleMessage("英"),
    "thinking_mode_button_en_long": MessageLookupByLibrary.simpleMessage("英長"),
    "thinking_mode_button_en_short": MessageLookupByLibrary.simpleMessage("英短"),
    "thinking_mode_button_fast": MessageLookupByLibrary.simpleMessage("快"),
    "thinking_mode_button_high": MessageLookupByLibrary.simpleMessage("高"),
    "thinking_mode_button_off": MessageLookupByLibrary.simpleMessage("none"),
    "thinking_mode_high": m68,
    "thinking_mode_off": m69,
    "thinking_mode_template": MessageLookupByLibrary.simpleMessage("思考模式範本"),
    "thinking_tag_preview": MessageLookupByLibrary.simpleMessage("壓縮展示思考過程"),
    "thinking_tag_preview_subtitle": MessageLookupByLibrary.simpleMessage(
      "用 5 行預覽框顯示思考內容，可展開查看全部",
    ),
    "thinking_tag_rendering": MessageLookupByLibrary.simpleMessage("思考標籤"),
    "this_is_the_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("這是世界上最難的數獨"),
    "this_model_does_not_support_batch_inference":
        MessageLookupByLibrary.simpleMessage("此模型不支援並行推理，請選擇帶有 batch 標籤的模型"),
    "thought_result": MessageLookupByLibrary.simpleMessage("思考結果"),
    "top_p_with_value": m70,
    "total_count": MessageLookupByLibrary.simpleMessage("總數"),
    "total_disk_usage": MessageLookupByLibrary.simpleMessage("儲存空間佔用量"),
    "total_test_items": m71,
    "translate": MessageLookupByLibrary.simpleMessage("翻譯"),
    "translating": MessageLookupByLibrary.simpleMessage("翻譯中..."),
    "translation": MessageLookupByLibrary.simpleMessage("翻譯結果"),
    "translator_debug_info": MessageLookupByLibrary.simpleMessage("翻譯器偵錯資訊"),
    "tts": MessageLookupByLibrary.simpleMessage("文字轉語音"),
    "tts_detail": MessageLookupByLibrary.simpleMessage("讓 RWKV 輸出語音"),
    "tts_is_running_please_wait": MessageLookupByLibrary.simpleMessage(
      "TTS 正在運行，請等待其完成",
    ),
    "tts_voice_source_file_panel_hint": MessageLookupByLibrary.simpleMessage(
      "使用下方檔案的聲音來生成語音",
    ),
    "tts_voice_source_file_subtitle": MessageLookupByLibrary.simpleMessage(
      "選擇一個 WAV 檔案讓 RWKV 模仿它",
    ),
    "tts_voice_source_file_title": MessageLookupByLibrary.simpleMessage("聲音檔案"),
    "tts_voice_source_my_voice_subtitle": MessageLookupByLibrary.simpleMessage(
      "錄製我的聲音，讓 RWKV 模仿它",
    ),
    "tts_voice_source_my_voice_title": MessageLookupByLibrary.simpleMessage(
      "我的聲音",
    ),
    "tts_voice_source_preset_subtitle": MessageLookupByLibrary.simpleMessage(
      "在 RWKV 內建的預設聲音中選擇",
    ),
    "tts_voice_source_preset_title": MessageLookupByLibrary.simpleMessage(
      "預設聲音",
    ),
    "tts_voice_source_sheet_subtitle": MessageLookupByLibrary.simpleMessage(
      "在下列的不同方式中選擇錄入聲音的方式",
    ),
    "tts_voice_source_sheet_title": MessageLookupByLibrary.simpleMessage(
      "選擇 RWKV 要模仿的聲音",
    ),
    "turn_transfer": MessageLookupByLibrary.simpleMessage("落子權轉移"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "ui_font_setting": MessageLookupByLibrary.simpleMessage("UI 字體設定"),
    "ultra_large": MessageLookupByLibrary.simpleMessage("超大 (140%)"),
    "unknown": MessageLookupByLibrary.simpleMessage("未知"),
    "unzipping": MessageLookupByLibrary.simpleMessage("解壓中"),
    "update_now": MessageLookupByLibrary.simpleMessage("立即更新"),
    "updated_at": MessageLookupByLibrary.simpleMessage("更新時間"),
    "use_default_line_height": MessageLookupByLibrary.simpleMessage("使用預設行距"),
    "use_it_now": MessageLookupByLibrary.simpleMessage("立即使用"),
    "user": MessageLookupByLibrary.simpleMessage("使用者:"),
    "user_message_actions_panel_empty": MessageLookupByLibrary.simpleMessage(
      "目前此訊息沒有可用操作",
    ),
    "user_message_actions_panel_switch_branch_subtitle":
        MessageLookupByLibrary.simpleMessage("透過上一則 / 下一則切換相鄰分支"),
    "user_message_actions_panel_switch_branch_title":
        MessageLookupByLibrary.simpleMessage("切換分支"),
    "user_message_actions_panel_title": MessageLookupByLibrary.simpleMessage(
      "訊息操作",
    ),
    "user_message_branch_switched": MessageLookupByLibrary.simpleMessage(
      "已切換分支",
    ),
    "using_custom_directory": MessageLookupByLibrary.simpleMessage("正在使用自訂目錄"),
    "using_default_directory": MessageLookupByLibrary.simpleMessage("正在使用預設目錄"),
    "value_must_be_between_0_and_9": MessageLookupByLibrary.simpleMessage(
      "值必須在 0 和 9 之間",
    ),
    "very_small": MessageLookupByLibrary.simpleMessage("非常小 (80%)"),
    "visual_understanding_and_ocr": MessageLookupByLibrary.simpleMessage(
      "視覺理解與 OCR",
    ),
    "voice_cloning": MessageLookupByLibrary.simpleMessage("聲音複製"),
    "we_support_npu_socs": MessageLookupByLibrary.simpleMessage(
      "我們目前支援以下 SoC 晶片中的 NPU：",
    ),
    "web_demo_backend_local_albatross": MessageLookupByLibrary.simpleMessage(
      "本機 Albatross",
    ),
    "web_demo_backend_local_rwkv_mobile": MessageLookupByLibrary.simpleMessage(
      "本機 RWKV Mobile",
    ),
    "web_demo_backend_official_cloud": m72,
    "web_demo_cloud": MessageLookupByLibrary.simpleMessage("雲端"),
    "web_demo_concurrency": MessageLookupByLibrary.simpleMessage("並行數"),
    "web_demo_continue_editing": MessageLookupByLibrary.simpleMessage("繼續編輯"),
    "web_demo_copy_result": MessageLookupByLibrary.simpleMessage("複製結果"),
    "web_demo_count_penalty": MessageLookupByLibrary.simpleMessage("計數懲罰"),
    "web_demo_custom_prompt": MessageLookupByLibrary.simpleMessage("自訂提示詞"),
    "web_demo_empty_description": MessageLookupByLibrary.simpleMessage(
      "尚無已產生頁面。",
    ),
    "web_demo_empty_title": MessageLookupByLibrary.simpleMessage(
      "產生 HTML 網格來比較候選結果。",
    ),
    "web_demo_endpoint_key_missing": MessageLookupByLibrary.simpleMessage(
      "尚未設定官方 Web Demo 端點金鑰",
    ),
    "web_demo_failed": m73,
    "web_demo_failed_to_open_html": MessageLookupByLibrary.simpleMessage(
      "開啟 HTML 失敗",
    ),
    "web_demo_generate_html_grid": MessageLookupByLibrary.simpleMessage(
      "產生 HTML 網格",
    ),
    "web_demo_html_attached": MessageLookupByLibrary.simpleMessage(
      "已將選取的 HTML 加入下一次請求。",
    ),
    "web_demo_html_context_ready": MessageLookupByLibrary.simpleMessage(
      "HTML 內容已就緒",
    ),
    "web_demo_html_saved": MessageLookupByLibrary.simpleMessage("HTML 已儲存"),
    "web_demo_inline_preview_unavailable": MessageLookupByLibrary.simpleMessage(
      "目前平台無法使用內嵌預覽。",
    ),
    "web_demo_max_tokens": MessageLookupByLibrary.simpleMessage("最大 Token 數"),
    "web_demo_no_html_found": MessageLookupByLibrary.simpleMessage("找不到 HTML"),
    "web_demo_no_key": MessageLookupByLibrary.simpleMessage("未設定金鑰"),
    "web_demo_no_source_to_copy": MessageLookupByLibrary.simpleMessage(
      "沒有可複製的原始碼",
    ),
    "web_demo_open_in_browser": MessageLookupByLibrary.simpleMessage("在瀏覽器中開啟"),
    "web_demo_pages_status": m74,
    "web_demo_penalty_decay": MessageLookupByLibrary.simpleMessage("懲罰衰減"),
    "web_demo_presence_penalty": MessageLookupByLibrary.simpleMessage("存在懲罰"),
    "web_demo_preset_animation": MessageLookupByLibrary.simpleMessage(
      "森林動物與汽車的 3D 動畫",
    ),
    "web_demo_preset_dashboard": MessageLookupByLibrary.simpleMessage(
      "SaaS 儀表板",
    ),
    "web_demo_preset_product": MessageLookupByLibrary.simpleMessage("產品頁面"),
    "web_demo_preview_scale_percent": MessageLookupByLibrary.simpleMessage(
      "預覽縮放 %",
    ),
    "web_demo_preview_scroll_seconds": MessageLookupByLibrary.simpleMessage(
      "預覽捲動秒數",
    ),
    "web_demo_prompt_hint": MessageLookupByLibrary.simpleMessage("描述要產生的網頁..."),
    "web_demo_response_missing_content": MessageLookupByLibrary.simpleMessage(
      "RWKV Lightning 回應中沒有內容",
    ),
    "web_demo_result_copied": MessageLookupByLibrary.simpleMessage("結果已複製"),
    "web_demo_result_label": m75,
    "web_demo_save_html": MessageLookupByLibrary.simpleMessage("儲存 HTML"),
    "web_demo_source_title": m76,
    "web_demo_status_complete": MessageLookupByLibrary.simpleMessage("已完成"),
    "web_demo_status_live": MessageLookupByLibrary.simpleMessage("即時"),
    "web_demo_status_parsing": MessageLookupByLibrary.simpleMessage("解析中"),
    "web_demo_status_waiting": MessageLookupByLibrary.simpleMessage("等待中"),
    "web_demo_temperature": MessageLookupByLibrary.simpleMessage("溫度"),
    "web_demo_tokens_and_bytes": m77,
    "web_demo_top_p": MessageLookupByLibrary.simpleMessage("Top P"),
    "web_demo_view_source": MessageLookupByLibrary.simpleMessage("檢視原始碼"),
    "web_demo_waiting_for_first_tokens": MessageLookupByLibrary.simpleMessage(
      "正在等待首批 Token...",
    ),
    "web_demo_waiting_for_html_document": MessageLookupByLibrary.simpleMessage(
      "正在等待 HTML 文件",
    ),
    "web_search": MessageLookupByLibrary.simpleMessage("網路搜尋"),
    "web_search_allowance_notice": MessageLookupByLibrary.simpleMessage(
      "免費額度可能調整，使用限制與超額費用以你的服務商帳號和官方價格為準。",
    ),
    "web_search_anysearch_notice": MessageLookupByLibrary.simpleMessage(
      "無需 API Key。匿名免費額度按 IP 共用，具體額度與限流由 AnySearch 決定。",
    ),
    "web_search_balance": MessageLookupByLibrary.simpleMessage(
      "服務帳號餘額或可用點數不足。請前往服務平台檢查餘額後重試。",
    ),
    "web_search_brave_allowance": MessageLookupByLibrary.simpleMessage(
      "每月免費額度：5 美元 credits；搜尋價格為每 1,000 次 5 美元。",
    ),
    "web_search_browser": MessageLookupByLibrary.simpleMessage("瀏覽器搜尋"),
    "web_search_browser_notice": MessageLookupByLibrary.simpleMessage(
      "無需 API Key，直接使用桌面內建瀏覽器搜尋。瀏覽器尚未就緒時請稍後重試。",
    ),
    "web_search_deepseek_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. 登入 DeepSeek 開放平台，在 API keys 頁面建立並複製個人密鑰。\n2. 確認帳戶餘額與搜尋服務權限。\n3. 在此貼上金鑰，點選「驗證並啟用」，驗證通過後即可搜尋。",
    ),
    "web_search_exa_allowance": MessageLookupByLibrary.simpleMessage(
      "每月免費額度：10 美元 credits，另有 10 美元新用戶額度；實際用量取決於搜尋和內容選項。",
    ),
    "web_search_firecrawl_allowance": MessageLookupByLibrary.simpleMessage(
      "免費方案：每月 1,000 credits，最多可用於 500 次不擷取網頁正文的搜尋；另受服務商速率限制。",
    ),
    "web_search_generic_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. 點選「取得個人金鑰」，登入或註冊你自己的服務商帳號。\n2. 建立 API Key，確認搜尋權限與免費額度。\n3. 在此貼上金鑰，點選「驗證並啟用」，驗證通過後即可搜尋。",
    ),
    "web_search_get_key": MessageLookupByLibrary.simpleMessage("取得個人密鑰"),
    "web_search_invalid_query": MessageLookupByLibrary.simpleMessage(
      "搜尋詞為空或超過介面長度限制，請縮短訊息後重試。",
    ),
    "web_search_invalid_response": MessageLookupByLibrary.simpleMessage(
      "搜尋服務傳回了不支援的資料格式。",
    ),
    "web_search_key_auto_apply": MessageLookupByLibrary.simpleMessage(
      "貼上你自己的原始金鑰，不要加入 Bearer 前綴，然後點擊「驗證並啟用」。",
    ),
    "web_search_key_configured": MessageLookupByLibrary.simpleMessage("已設定金鑰"),
    "web_search_key_help_title": MessageLookupByLibrary.simpleMessage(
      "如何取得和設定密鑰",
    ),
    "web_search_link_failed": MessageLookupByLibrary.simpleMessage(
      "無法開啟官方頁面，請稍後重試。",
    ),
    "web_search_missing_key": MessageLookupByLibrary.simpleMessage(
      "請填寫個人 API Key，再驗證並啟用此服務。",
    ),
    "web_search_no_results": MessageLookupByLibrary.simpleMessage(
      "找不到結果，模型將不使用聯網參考資料回答。",
    ),
    "web_search_official_docs": MessageLookupByLibrary.simpleMessage("官方說明"),
    "web_search_optional_key_notice": MessageLookupByLibrary.simpleMessage(
      "Firecrawl 支援不填 Key 的匿名搜尋，速率限制較低。也可以填寫個人 Key，使用自己帳號的額度。",
    ),
    "web_search_own_key_notice": MessageLookupByLibrary.simpleMessage(
      "請使用你自己帳號的密鑰，呼叫費用與額度歸該帳號。RWKV Chat 不提供共用密鑰。",
    ),
    "web_search_pricing": MessageLookupByLibrary.simpleMessage("免費額度與價格"),
    "web_search_privacy_notice": MessageLookupByLibrary.simpleMessage(
      "開啟後，將從目前訊息擷取搜尋詞並傳送給所選服務，不傳送歷史對話。回答仍由本機 RWKV 產生。服務商可能收取費用。",
    ),
    "web_search_provider": MessageLookupByLibrary.simpleMessage("搜尋引擎"),
    "web_search_quota": MessageLookupByLibrary.simpleMessage(
      "帳號的搜尋額度已用完。請查看服務平台的額度，並在額度恢復後重試。",
    ),
    "web_search_rate_limit": MessageLookupByLibrary.simpleMessage(
      "請求過於頻繁或已達平台限制。請稍後重試，並檢查帳號額度。",
    ),
    "web_search_report_copy_all": MessageLookupByLibrary.simpleMessage(
      "複製全部四區塊",
    ),
    "web_search_report_details_action": MessageLookupByLibrary.simpleMessage(
      "詳情",
    ),
    "web_search_report_error": MessageLookupByLibrary.simpleMessage("搜尋錯誤"),
    "web_search_report_full_response": MessageLookupByLibrary.simpleMessage(
      "完整回應",
    ),
    "web_search_report_injected_prompt": MessageLookupByLibrary.simpleMessage(
      "搜尋增強後的使用者訊息（模型輸入的一部分）",
    ),
    "web_search_report_input": MessageLookupByLibrary.simpleMessage(
      "3. 最終模型輸入",
    ),
    "web_search_report_input_missing": MessageLookupByLibrary.simpleMessage(
      "這則回覆沒有記錄完整引擎輸入。下方已儲存的搜尋增強使用者訊息（如有）僅包含部分輸入。",
    ),
    "web_search_report_input_note": MessageLookupByLibrary.simpleMessage(
      "實際傳送給模型的訊息原文，按傳送順序排列。",
    ),
    "web_search_report_model_batch": m78,
    "web_search_report_model_call": m79,
    "web_search_report_native_note": MessageLookupByLibrary.simpleMessage(
      "未擷取原生執行階段的聊天範本序列化文字與分詞器輸入。",
    ),
    "web_search_report_output": MessageLookupByLibrary.simpleMessage("4. 模型輸出"),
    "web_search_report_output_complete": MessageLookupByLibrary.simpleMessage(
      "生成已結束。",
    ),
    "web_search_report_output_empty": MessageLookupByLibrary.simpleMessage(
      "模型輸出為空。",
    ),
    "web_search_report_output_generating": MessageLookupByLibrary.simpleMessage(
      "正在生成，下方輸出仍會更新。",
    ),
    "web_search_report_output_paused": MessageLookupByLibrary.simpleMessage(
      "已停止或暫停，輸出可能不完整。",
    ),
    "web_search_report_output_unavailable":
        MessageLookupByLibrary.simpleMessage("關聯回覆已無法使用，無法讀取模型輸出。"),
    "web_search_report_query": MessageLookupByLibrary.simpleMessage("搜尋詞"),
    "web_search_report_request": MessageLookupByLibrary.simpleMessage(
      "1. 搜尋請求",
    ),
    "web_search_report_request_details": MessageLookupByLibrary.simpleMessage(
      "請求詳情",
    ),
    "web_search_report_request_missing": MessageLookupByLibrary.simpleMessage(
      "這則回覆沒有記錄搜尋請求快照。",
    ),
    "web_search_report_response_missing": MessageLookupByLibrary.simpleMessage(
      "此次搜尋未儲存完整 API 回應；以下僅顯示已儲存的參考資料。",
    ),
    "web_search_report_results": MessageLookupByLibrary.simpleMessage(
      "2. 搜尋結果",
    ),
    "web_search_report_title": MessageLookupByLibrary.simpleMessage("搜尋詳情"),
    "web_search_report_user_query": MessageLookupByLibrary.simpleMessage(
      "使用者訊息",
    ),
    "web_search_searchapi_allowance": MessageLookupByLibrary.simpleMessage(
      "新用戶試用：100 次免費請求，屬一次性試用額度，不會每月重設。",
    ),
    "web_search_serpapi_allowance": MessageLookupByLibrary.simpleMessage(
      "每月免費額度：250 次搜尋，另受帳號速率限制。",
    ),
    "web_search_serper_allowance": MessageLookupByLibrary.simpleMessage(
      "新用戶試用：2,500 次免費查詢，屬一次性試用額度，不會每月重設。",
    ),
    "web_search_session_key_notice": MessageLookupByLibrary.simpleMessage(
      "金鑰僅在本次執行的記憶體中使用，不寫入磁碟或系統鑰匙圈。重新啟動 App 後需重新輸入。",
    ),
    "web_search_settings": MessageLookupByLibrary.simpleMessage("聯網搜尋設定"),
    "web_search_tavily_allowance": MessageLookupByLibrary.simpleMessage(
      "每月免費額度：1,000 credits；基本搜尋每次使用 1 credit。",
    ),
    "web_search_template": MessageLookupByLibrary.simpleMessage("網路搜尋範本"),
    "web_search_timeout": MessageLookupByLibrary.simpleMessage("搜尋逾時，請重試。"),
    "web_search_unauthorized": MessageLookupByLibrary.simpleMessage(
      "金鑰無效、已過期、已撤銷或沒有存取權限。請更新金鑰或檢查帳號權限。",
    ),
    "web_search_unavailable": MessageLookupByLibrary.simpleMessage(
      "搜尋暫時無法使用，請檢查網路後重試。",
    ),
    "web_search_validate_enable": MessageLookupByLibrary.simpleMessage("驗證並啟用"),
    "web_search_validating": MessageLookupByLibrary.simpleMessage("正在驗證連線…"),
    "web_search_validation_notice": MessageLookupByLibrary.simpleMessage(
      "驗證會向該服務傳送測試查詢「RWKV」，可能消耗一次搜尋額度。驗證成功後啟用搜尋。",
    ),
    "web_search_validation_success": MessageLookupByLibrary.simpleMessage(
      "連線驗證通過。",
    ),
    "web_search_zhihu_global": MessageLookupByLibrary.simpleMessage("知乎 · 全網"),
    "web_search_zhihu_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. 登入知乎資料開放平台，在個人中心產生並複製 Access Secret。\n2. 確認所選搜尋服務的權限與可用額度。\n3. 在此貼上金鑰，點選「驗證並啟用」，驗證通過後即可搜尋。",
    ),
    "web_search_zhihu_site": MessageLookupByLibrary.simpleMessage("知乎 · 站內"),
    "web_search_zhihu_site_description": MessageLookupByLibrary.simpleMessage(
      "知乎站內搜尋：社群問題、回答和文章。",
    ),
    "web_search_zhihu_web_description": MessageLookupByLibrary.simpleMessage(
      "跨網站搜尋：官網、新聞及其他網頁資料。",
    ),
    "websocket_service_port": m80,
    "weights_mangement": MessageLookupByLibrary.simpleMessage("權重檔案管理"),
    "weights_saving_directory": MessageLookupByLibrary.simpleMessage(
      "權重文件保存目錄",
    ),
    "welcome_to_rwkv_chat": MessageLookupByLibrary.simpleMessage(
      "歡迎探索 RWKV Chat",
    ),
    "welcome_to_use_rwkv": MessageLookupByLibrary.simpleMessage("歡迎使用 RWKV"),
    "what_is_pth_file_message": MessageLookupByLibrary.simpleMessage(
      "本機模型檔案是直接從本機檔案系統載入的權重檔案，不需透過下載伺服器下載。\n\nRWKV Chat 支援本機 .pth 檔案和 RWKV GGUF 檔案。其他模型家族的 GGUF 檔案不會顯示為可載入模型。",
    ),
    "what_is_pth_file_title": MessageLookupByLibrary.simpleMessage(
      "什麼是本機模型檔案？",
    ),
    "white": MessageLookupByLibrary.simpleMessage("白方"),
    "white_score": MessageLookupByLibrary.simpleMessage("白方得分"),
    "white_wins": MessageLookupByLibrary.simpleMessage("白方獲勝！"),
    "window_id": m81,
    "windows_architecture_mismatch_dialog_message": m82,
    "windows_architecture_mismatch_dialog_title":
        MessageLookupByLibrary.simpleMessage("架構不相符"),
    "windows_architecture_mismatch_warning": m83,
    "workspace_create": MessageLookupByLibrary.simpleMessage("創作與探索"),
    "workspace_data": MessageLookupByLibrary.simpleMessage("資料與儲存"),
    "workspace_tools": MessageLookupByLibrary.simpleMessage("實用工具"),
    "world": MessageLookupByLibrary.simpleMessage("See"),
    "x_message_selected": MessageLookupByLibrary.simpleMessage("已選 %d 條訊息"),
    "x_pages_found": MessageLookupByLibrary.simpleMessage("%d 個來源"),
    "x_tabs": m84,
    "you_are_now_using": m85,
    "you_can_now_start_to_chat_with_rwkv": MessageLookupByLibrary.simpleMessage(
      "現在可以開始與 RWKV 聊天了",
    ),
    "you_can_record_your_voice_and_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage("您可以錄製您的聲音，然後讓 RWKV 模仿它。"),
    "you_can_select_a_role_to_chat": MessageLookupByLibrary.simpleMessage(
      "您可以選擇角色進行聊天",
    ),
    "your_device": MessageLookupByLibrary.simpleMessage("您的裝置："),
    "your_voice_is_empty": MessageLookupByLibrary.simpleMessage(
      "您的聲音資料為空，請檢查您的麥克風",
    ),
    "your_voice_is_too_short": MessageLookupByLibrary.simpleMessage(
      "您的聲音太短，請長按按鈕更久以獲取您的聲音。",
    ),
    "zh_to_en": MessageLookupByLibrary.simpleMessage("中->英"),
  };
}
