// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(completed, total, passed, failed, invalid) =>
      "Completed ${completed}/${total} · PASS ${passed} · FAIL ${failed} · INVALID ${invalid}";

  static String m1(current, total, name) =>
      "Running ${current}/${total} · ${name}";

  static String m2(tools) => "Tools: ${tools}";

  static String m3(turn, title) => "Turn ${turn} · ${title}";

  static String m4(dlls) =>
      "Missing runtime DLLs: ${dlls}\nPlease use the complete Albatross bundle and keep its lib folder next to the executable";

  static String m5(error) => "Error: ${error}";

  static String m6(error) => "Failed to start API Server: ${error}";

  static String m7(port) => "API Server started on port ${port}";

  static String m8(count) => "Batch × ${count}";

  static String m9(count) => "Each inference will generate ${count} messages";

  static String m10(count) => "Each inference will generate %d result";

  static String m11(count) => "Batch inference: ${count} outputs";

  static String m12(index) => "Selected output ${index}";

  static String m13(batch) => "Batch ${batch}";

  static String m14(first, last, count) =>
      "Batch ${first}-${last} (${count} runs)";

  static String m15(batch) => "Batch ${batch}";

  static String m16(count) => "Supported up to batch ${count}";

  static String m17(batch, current, total) =>
      "Batch ${batch} · ${current}/${total}";

  static String m18(current, total, speed) =>
      "${current}/${total} · ${speed} t/s";

  static String m19(speed) => "Peak Decode: ${speed} t/s";

  static String m20(progress, speed) => "${progress}% · ${speed} t/s";

  static String m21(prefillSpeed, decodeSpeed) =>
      "Prefill ${prefillSpeed} t/s · Decode ${decodeSpeed} t/s";

  static String m22(current, total, phase) => "${current}/${total} · ${phase}";

  static String m23(demoName) => "Welcome to ${demoName}";

  static String m24(maxLength) =>
      "Conversation name cannot be longer than ${maxLength} characters";

  static String m25(length) => "ctx ${length}";

  static String m26(modelName) => "Current Model: ${modelName}";

  static String m27(current, total) => "Current Progress: ${current}/${total}";

  static String m28(current, total) =>
      "Current Test Item (${current}/${total})";

  static String m29(count) =>
      "Are you sure you want to delete ${count} conversations?";

  static String m30(path) =>
      "Message records will be stored in the following folder\n ${path}";

  static String m31(error) => "Failed to delete file: ${error}";

  static String m32(successCount, failCount) =>
      "${successCount} files moved, ${failCount} failed";

  static String m33(value) => "Frequency Penalty: ${value}";

  static String m34(port) => "HTTP Service (Port: ${port})";

  static String m35(flag, nameCN, nameEN) =>
      "Imitate ${flag} ${nameCN}(${nameEN})\'s voice";

  static String m36(fileName) => "Imitate ${fileName}";

  static String m37(count) => "Import successful: ${count} files imported";

  static String m38(commitId) => "Inference engine version: ${commitId}";

  static String m39(percent) => "Loading ${percent}%";

  static String m40(folderName) => "Local folder: ${folderName}";

  static String m41(memUsed, memFree) =>
      "Memory Used: ${memUsed}, Memory Free: ${memFree}";

  static String m42(count) => "${count} messages are in queue";

  static String m43(text) => "Model output: ${text}";

  static String m44(socName) =>
      "NPU support for your chip ${socName} not yet available";

  static String m45(takePhoto) =>
      "Click ${takePhoto}. RWKV will translate the text in the image.";

  static String m46(error) => "Failed to create empty folder: ${error}";

  static String m47(os) =>
      "Opening folder is not supported on the current OS (${os}).";

  static String m48(name) => "About ${name}";

  static String m49(path) => "Path: ${path}";

  static String m50(value) => "Penalty Decay: ${value}";

  static String m51(index) =>
      "Please select the sampler and penalty parameters to set for message ${index}";

  static String m52(percent) => "Prefill progress ${percent}";

  static String m53(value) => "Presence Penalty: ${value}";

  static String m54(count) =>
      "Tap Generate and let RWKV turn your chosen opening into up to ${count} question ideas.";

  static String m55(count) => "Queued: ${count}";

  static String m56(count) =>
      "This model does not support ${count} response styles";

  static String m57(count) => "Answer ${count} Random Questions at Once";

  static String m58(count) =>
      "Not enough preset prompts for ${count} random questions";

  static String m59(count) => "Selected ${count}";

  static String m60(text) => "Source Text: ${text}";

  static String m61(text) => "Target Text: ${text}";

  static String m62(value) => "Temperature: ${value}";

  static String m63(footer) => "Reasoning${footer}-EN";

  static String m64(footer) => "Reasoning${footer}-EN Long";

  static String m65(footer) => "Reasoning${footer}-EN Short";

  static String m66(footer) => "Reasoning${footer}-Fast";

  static String m67(footer) => "Reasoning${footer}-Auto";

  static String m68(footer) => "Reasoning${footer}-High";

  static String m69(footer) => "Reasoning${footer}-Silly";

  static String m70(value) => "Top P: ${value}";

  static String m71(count) => "Total Test Items: ${count}";

  static String m72(model) => "Official cloud ${model}";

  static String m73(error) => "Web Demo failed: ${error}";

  static String m74(count, backend) => "${count} pages · ${backend}";

  static String m75(index) => "Web ${index}";

  static String m76(label) => "${label} source";

  static String m77(tokens, bytes) => "${tokens} tokens, ${bytes} bytes";

  static String m78(index) => "Parallel conversation ${index}";

  static String m79(index) => "Model call ${index}";

  static String m80(port) => "WebSocket Service (Port: ${port})";

  static String m81(id) => "Window ${id}";

  static String m82(buildArchitecture, operatingSystemArchitecture, url) =>
      "This app is built for ${buildArchitecture}, but your Windows operating system architecture is ${operatingSystemArchitecture}.\n\nPlease go to the official download page and download the matching executable:\n${url}";

  static String m83(buildArchitecture, operatingSystemArchitecture, url) =>
      "Architecture mismatch detected: this app is built for ${buildArchitecture}, but your Windows operating system architecture is ${operatingSystemArchitecture}. Please download the matching build from the official page: ${url}";

  static String m84(count) => "${count} tabs";

  static String m85(modelName) => "You are now using ${modelName}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("About"),
    "according_to_the_following_audio_file":
        MessageLookupByLibrary.simpleMessage("According to: "),
    "accuracy": MessageLookupByLibrary.simpleMessage("Accuracy"),
    "adapting_more_inference_chips": MessageLookupByLibrary.simpleMessage(
      "We are continuously adapting more inference chips, please stay tuned.",
    ),
    "add_local_folder": MessageLookupByLibrary.simpleMessage(
      "Add local folder",
    ),
    "advance_settings": MessageLookupByLibrary.simpleMessage(
      "Advanced Settings",
    ),
    "agent_eval_active_model_unknown": MessageLookupByLibrary.simpleMessage(
      "Agent Evaluation could not identify the active chat model",
    ),
    "agent_eval_assisted_pass": MessageLookupByLibrary.simpleMessage(
      "ASSISTED PASS",
    ),
    "agent_eval_case": MessageLookupByLibrary.simpleMessage("Case"),
    "agent_eval_completed": m0,
    "agent_eval_export": MessageLookupByLibrary.simpleMessage("Export report"),
    "agent_eval_export_title": MessageLookupByLibrary.simpleMessage(
      "Export Agent evaluation report",
    ),
    "agent_eval_fail": MessageLookupByLibrary.simpleMessage("FAIL"),
    "agent_eval_invalid": MessageLookupByLibrary.simpleMessage("INVALID"),
    "agent_eval_mode": MessageLookupByLibrary.simpleMessage("Scoring mode"),
    "agent_eval_mode_assisted": MessageLookupByLibrary.simpleMessage(
      "Assisted",
    ),
    "agent_eval_mode_assisted_description": MessageLookupByLibrary.simpleMessage(
      "Allows audited host repairs for diagnosis. Reports both strict and assisted scores.",
    ),
    "agent_eval_mode_strict": MessageLookupByLibrary.simpleMessage("Strict"),
    "agent_eval_mode_strict_description": MessageLookupByLibrary.simpleMessage(
      "Scores raw model behavior. Any host repair, coercion, truncation, or forced tool call fails strict scoring.",
    ),
    "agent_eval_no_report": MessageLookupByLibrary.simpleMessage(
      "No Agent evaluation report is available yet",
    ),
    "agent_eval_repeats": MessageLookupByLibrary.simpleMessage("Repeats"),
    "agent_eval_run_all": MessageLookupByLibrary.simpleMessage("Run all"),
    "agent_eval_running": m1,
    "agent_eval_sandbox_description": MessageLookupByLibrary.simpleMessage(
      "Benchmark files stay in memory. File execution, tests, AWK, permissions, and schedules are deterministic simulations. Lua runs in a killable isolate with a 2-second limit and has no network, host-file, system-command, module, or debug API access. This is process isolation, not a hard memory quota.",
    ),
    "agent_eval_sandbox_title": MessageLookupByLibrary.simpleMessage(
      "Restricted evaluation sandbox",
    ),
    "agent_eval_strict_pass": MessageLookupByLibrary.simpleMessage("PASS"),
    "agent_eval_tools": m2,
    "agent_eval_turn": m3,
    "agent_local_approval_title": MessageLookupByLibrary.simpleMessage(
      "Agent requests a real file change",
    ),
    "agent_local_approve": MessageLookupByLibrary.simpleMessage("Approve once"),
    "agent_local_chat_cancelled": MessageLookupByLibrary.simpleMessage(
      "The local file action was cancelled.",
    ),
    "agent_local_chat_failed": MessageLookupByLibrary.simpleMessage(
      "The local file action failed.",
    ),
    "agent_local_chat_running": MessageLookupByLibrary.simpleMessage(
      "Working on the requested local file action…",
    ),
    "agent_local_content": MessageLookupByLibrary.simpleMessage(
      "Proposed content",
    ),
    "agent_local_description": MessageLookupByLibrary.simpleMessage(
      "The Agent can read real UTF-8 text files in the selected folder. Every create, update, or delete pauses for your approval.",
    ),
    "agent_local_final_answer": MessageLookupByLibrary.simpleMessage(
      "Agent result",
    ),
    "agent_local_no_workspace": MessageLookupByLibrary.simpleMessage(
      "No workspace selected",
    ),
    "agent_local_operation_create": MessageLookupByLibrary.simpleMessage(
      "Create",
    ),
    "agent_local_operation_delete": MessageLookupByLibrary.simpleMessage(
      "Delete",
    ),
    "agent_local_operation_update": MessageLookupByLibrary.simpleMessage(
      "Update",
    ),
    "agent_local_path": MessageLookupByLibrary.simpleMessage("Relative path"),
    "agent_local_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "Example: Create RWKV-Agent-Test.txt, read it, update its content, then report the verified result.",
    ),
    "agent_local_prompt_required": MessageLookupByLibrary.simpleMessage(
      "Enter a local file task first",
    ),
    "agent_local_reject": MessageLookupByLibrary.simpleMessage("Reject"),
    "agent_local_run": MessageLookupByLibrary.simpleMessage("Run local Agent"),
    "agent_local_select_workspace": MessageLookupByLibrary.simpleMessage(
      "Select an Agent workspace",
    ),
    "agent_local_select_workspace_first": MessageLookupByLibrary.simpleMessage(
      "Select and authorize a workspace first",
    ),
    "agent_local_title": MessageLookupByLibrary.simpleMessage(
      "Real local files (Debug)",
    ),
    "agent_local_windows_debug_only": MessageLookupByLibrary.simpleMessage(
      "Real local Agent file actions are available only in the Windows Debug App",
    ),
    "agent_local_workspace_authorized": MessageLookupByLibrary.simpleMessage(
      "Workspace authorized for this App session",
    ),
    "agent_local_workspace_failed": MessageLookupByLibrary.simpleMessage(
      "The selected workspace could not be authorized",
    ),
    "agent_test": MessageLookupByLibrary.simpleMessage("Agent Evaluation"),
    "albatross_backend_unsupported": MessageLookupByLibrary.simpleMessage(
      "This feature is not supported by the current Albatross backend",
    ),
    "albatross_binary": MessageLookupByLibrary.simpleMessage("Binary"),
    "albatross_binary_compile_hint": MessageLookupByLibrary.simpleMessage(
      "The Binary may need to be compiled for your machine. We recommend using a local AI Agent to build the matching binary.",
    ),
    "albatross_binary_config_missing": MessageLookupByLibrary.simpleMessage(
      "Missing Albatross binary download config",
    ),
    "albatross_binary_required": MessageLookupByLibrary.simpleMessage(
      "Choose the Albatross binary first",
    ),
    "albatross_binary_tokenizer_source": MessageLookupByLibrary.simpleMessage(
      "Binary and Tokenizer source",
    ),
    "albatross_chat": MessageLookupByLibrary.simpleMessage("Albatross Chat"),
    "albatross_chat_description": MessageLookupByLibrary.simpleMessage(
      "Chat through the local Albatross CUDA backend",
    ),
    "albatross_checking_service": MessageLookupByLibrary.simpleMessage(
      "Checking service",
    ),
    "albatross_compatibility_ok": MessageLookupByLibrary.simpleMessage(
      "CUDA backend available",
    ),
    "albatross_compatibility_warning": MessageLookupByLibrary.simpleMessage(
      "CUDA compatibility not confirmed",
    ),
    "albatross_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross Connected",
    ),
    "albatross_connecting": MessageLookupByLibrary.simpleMessage("Connecting"),
    "albatross_copy_all_logs": MessageLookupByLibrary.simpleMessage(
      "Copy all logs",
    ),
    "albatross_cuda_not_detected": MessageLookupByLibrary.simpleMessage(
      "No CUDA information detected yet",
    ),
    "albatross_download_binary": MessageLookupByLibrary.simpleMessage(
      "Download Binary",
    ),
    "albatross_download_tokenizer": MessageLookupByLibrary.simpleMessage(
      "Download Tokenizer",
    ),
    "albatross_drop_files": MessageLookupByLibrary.simpleMessage(
      "Drop exe, PTH, tokenizer, or model folder",
    ),
    "albatross_early_stage_notice": MessageLookupByLibrary.simpleMessage(
      "Albatross is in a very early iterative development stage. The UI and available features may keep changing; on some platforms it currently only provides supporting tools such as configuration, inspection, and logs.",
    ),
    "albatross_endpoint": MessageLookupByLibrary.simpleMessage("Endpoint"),
    "albatross_enter_chat": MessageLookupByLibrary.simpleMessage("Enter Chat"),
    "albatross_exit_code": MessageLookupByLibrary.simpleMessage("Exit Code"),
    "albatross_export_logs_txt": MessageLookupByLibrary.simpleMessage(
      "Export logs to .txt",
    ),
    "albatross_external_service": MessageLookupByLibrary.simpleMessage(
      "External Service",
    ),
    "albatross_host": MessageLookupByLibrary.simpleMessage("Host"),
    "albatross_last_error": MessageLookupByLibrary.simpleMessage("Last Error"),
    "albatross_launch_command": MessageLookupByLibrary.simpleMessage(
      "Launch Command",
    ),
    "albatross_launch_config": MessageLookupByLibrary.simpleMessage(
      "Launch Config",
    ),
    "albatross_launch_config_hint": MessageLookupByLibrary.simpleMessage(
      "Host and port are used to connect to the local Albatross service and cannot be changed while running",
    ),
    "albatross_launched_by_app": MessageLookupByLibrary.simpleMessage(
      "Launched by RWKV Chat",
    ),
    "albatross_missing_runtime_dlls": m4,
    "albatross_model": MessageLookupByLibrary.simpleMessage("Model"),
    "albatross_model_management": MessageLookupByLibrary.simpleMessage(
      "PTH Model",
    ),
    "albatross_model_required": MessageLookupByLibrary.simpleMessage(
      "Choose a PTH model first",
    ),
    "albatross_no_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "No downloaded PTH model",
    ),
    "albatross_no_logs": MessageLookupByLibrary.simpleMessage("No logs yet"),
    "albatross_no_pth_candidates": MessageLookupByLibrary.simpleMessage(
      "No PTH models are available yet. You can pick a local PTH file",
    ),
    "albatross_not_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross Not Connected",
    ),
    "albatross_not_selected": MessageLookupByLibrary.simpleMessage(
      "Not Selected",
    ),
    "albatross_open_resource_failed": MessageLookupByLibrary.simpleMessage(
      "Failed to open the resource link",
    ),
    "albatross_parameter_hint": MessageLookupByLibrary.simpleMessage(
      "Albatross currently uses the chat sampling parameters",
    ),
    "albatross_parameters": MessageLookupByLibrary.simpleMessage(
      "Runtime Parameters",
    ),
    "albatross_pick_binary": MessageLookupByLibrary.simpleMessage(
      "Pick Binary",
    ),
    "albatross_pick_model_folder": MessageLookupByLibrary.simpleMessage(
      "Pick Model Folder",
    ),
    "albatross_pick_pth": MessageLookupByLibrary.simpleMessage("Pick PTH"),
    "albatross_pick_tokenizer": MessageLookupByLibrary.simpleMessage(
      "Pick Tokenizer",
    ),
    "albatross_port": MessageLookupByLibrary.simpleMessage("Port"),
    "albatross_preflight_failed": MessageLookupByLibrary.simpleMessage(
      "Please check the highlighted Albatross setup sections",
    ),
    "albatross_probe_service": MessageLookupByLibrary.simpleMessage(
      "Check Service",
    ),
    "albatross_pth_source": MessageLookupByLibrary.simpleMessage("PTH files"),
    "albatross_refresh_cuda_info": MessageLookupByLibrary.simpleMessage(
      "Refresh CUDA Info",
    ),
    "albatross_restart_runtime": MessageLookupByLibrary.simpleMessage(
      "Restart Runtime",
    ),
    "albatross_runtime_assets": MessageLookupByLibrary.simpleMessage(
      "Runtime, Tokenizer and Model",
    ),
    "albatross_runtime_assets_hint": MessageLookupByLibrary.simpleMessage(
      "Pick the local binary, tokenizer, and PTH model from disk",
    ),
    "albatross_runtime_logs": MessageLookupByLibrary.simpleMessage(
      "Runtime Logs",
    ),
    "albatross_runtime_management": MessageLookupByLibrary.simpleMessage(
      "Runtime Management",
    ),
    "albatross_select_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "Select Downloaded PTH",
    ),
    "albatross_select_this_model": MessageLookupByLibrary.simpleMessage(
      "Select Model",
    ),
    "albatross_selected_model": MessageLookupByLibrary.simpleMessage(
      "Selected",
    ),
    "albatross_service_not_running": MessageLookupByLibrary.simpleMessage(
      "Albatross service is not running",
    ),
    "albatross_start_chat": MessageLookupByLibrary.simpleMessage("Start Chat"),
    "albatross_stop_runtime": MessageLookupByLibrary.simpleMessage(
      "Stop Runtime",
    ),
    "albatross_system_info": MessageLookupByLibrary.simpleMessage(
      "This Computer",
    ),
    "albatross_tokenizer": MessageLookupByLibrary.simpleMessage("Tokenizer"),
    "albatross_tokenizer_config_missing": MessageLookupByLibrary.simpleMessage(
      "Missing Albatross tokenizer download config",
    ),
    "albatross_tokenizer_required": MessageLookupByLibrary.simpleMessage(
      "Choose a tokenizer first",
    ),
    "albatross_use_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "Use Downloaded PTH",
    ),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "all_done": MessageLookupByLibrary.simpleMessage("All Done"),
    "all_prompt": MessageLookupByLibrary.simpleMessage("All Prompts"),
    "all_the_same": MessageLookupByLibrary.simpleMessage("All the same"),
    "allow_background_downloads": MessageLookupByLibrary.simpleMessage(
      "Allow background downloads",
    ),
    "already_using_this_directory": MessageLookupByLibrary.simpleMessage(
      "Already using this directory",
    ),
    "analysing_result": MessageLookupByLibrary.simpleMessage(
      "Analysing Search Result",
    ),
    "api_server": MessageLookupByLibrary.simpleMessage("API Server"),
    "api_server_active_request_no": MessageLookupByLibrary.simpleMessage(
      "Active Request: No",
    ),
    "api_server_active_request_stopped": MessageLookupByLibrary.simpleMessage(
      "Stopped active request",
    ),
    "api_server_active_request_yes": MessageLookupByLibrary.simpleMessage(
      "Active Request: Yes",
    ),
    "api_server_android_foreground_hint": MessageLookupByLibrary.simpleMessage(
      "Keep the app in the foreground and connect the computer and phone to the same Wi-Fi.",
    ),
    "api_server_chat_empty_hint": MessageLookupByLibrary.simpleMessage(
      "Send a message to test the API",
    ),
    "api_server_chat_error": m5,
    "api_server_chat_input_hint": MessageLookupByLibrary.simpleMessage(
      "Type a message...",
    ),
    "api_server_chat_test": MessageLookupByLibrary.simpleMessage("Chat Test"),
    "api_server_curl_hint": MessageLookupByLibrary.simpleMessage(
      "Usage Example",
    ),
    "api_server_description": MessageLookupByLibrary.simpleMessage(
      "Start an OpenAI compatible local server",
    ),
    "api_server_docs": MessageLookupByLibrary.simpleMessage("API Docs"),
    "api_server_failed_to_start": m6,
    "api_server_logs": MessageLookupByLibrary.simpleMessage("Request Logs"),
    "api_server_no_active_request": MessageLookupByLibrary.simpleMessage(
      "No active request",
    ),
    "api_server_no_lan_address": MessageLookupByLibrary.simpleMessage(
      "No LAN address detected for computer access",
    ),
    "api_server_no_model": MessageLookupByLibrary.simpleMessage(
      "No model loaded",
    ),
    "api_server_open_dashboard": MessageLookupByLibrary.simpleMessage(
      "Open Dashboard",
    ),
    "api_server_port": MessageLookupByLibrary.simpleMessage("Port"),
    "api_server_request_count": MessageLookupByLibrary.simpleMessage(
      "Requests",
    ),
    "api_server_running": MessageLookupByLibrary.simpleMessage(
      "Server Running",
    ),
    "api_server_select_model_first": MessageLookupByLibrary.simpleMessage(
      "Please select a chat model first",
    ),
    "api_server_send": MessageLookupByLibrary.simpleMessage("Send"),
    "api_server_start": MessageLookupByLibrary.simpleMessage("Start Server"),
    "api_server_started_on_port": m7,
    "api_server_starting": MessageLookupByLibrary.simpleMessage(
      "Server Starting",
    ),
    "api_server_stop": MessageLookupByLibrary.simpleMessage("Stop Server"),
    "api_server_stopped": MessageLookupByLibrary.simpleMessage(
      "Server Stopped",
    ),
    "api_server_url": MessageLookupByLibrary.simpleMessage("Server URL"),
    "app_is_already_up_to_date": MessageLookupByLibrary.simpleMessage(
      "App is already up to date",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "appearance_mode": MessageLookupByLibrary.simpleMessage("Appearance Mode"),
    "application_cache_cleared": MessageLookupByLibrary.simpleMessage(
      "Cache cleared. Restart the app to fully apply the reset.",
    ),
    "application_internal_test_group": MessageLookupByLibrary.simpleMessage(
      "Application Internal Test Group",
    ),
    "application_language": MessageLookupByLibrary.simpleMessage(
      "Application Language",
    ),
    "application_mode": MessageLookupByLibrary.simpleMessage(
      "Application Mode",
    ),
    "application_settings": MessageLookupByLibrary.simpleMessage(
      "Application Settings",
    ),
    "apply": MessageLookupByLibrary.simpleMessage("Apply"),
    "are_you_sure_you_want_to_delete_this_model":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to delete this model?",
        ),
    "ask": MessageLookupByLibrary.simpleMessage("Ask"),
    "ask_me_anything": MessageLookupByLibrary.simpleMessage(
      "Ask me anything...",
    ),
    "assistant": MessageLookupByLibrary.simpleMessage("RWKV:"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "auto_detect": MessageLookupByLibrary.simpleMessage("Auto Detect"),
    "back_to_chat": MessageLookupByLibrary.simpleMessage("Back to Chat"),
    "background_color": MessageLookupByLibrary.simpleMessage(
      "Background color",
    ),
    "balanced": MessageLookupByLibrary.simpleMessage("Balanced"),
    "batch_completion": MessageLookupByLibrary.simpleMessage(
      "Batch Completion",
    ),
    "batch_completion_settings": MessageLookupByLibrary.simpleMessage(
      "Batch Completion Settings",
    ),
    "batch_inference": MessageLookupByLibrary.simpleMessage("Batch Inference"),
    "batch_inference_button": m8,
    "batch_inference_count": MessageLookupByLibrary.simpleMessage(
      "Batch Inference Count",
    ),
    "batch_inference_count_detail": m9,
    "batch_inference_count_detail_2": m10,
    "batch_inference_detail": MessageLookupByLibrary.simpleMessage(
      "After enabling batch inference, RWKV can generate multiple answers at the same time",
    ),
    "batch_inference_enable_or_not": MessageLookupByLibrary.simpleMessage(
      "Enable or disable batch inference",
    ),
    "batch_inference_running": m11,
    "batch_inference_selected": m12,
    "batch_inference_settings": MessageLookupByLibrary.simpleMessage(
      "Batch Inference Settings",
    ),
    "batch_inference_short": MessageLookupByLibrary.simpleMessage("Batch"),
    "batch_inference_width": MessageLookupByLibrary.simpleMessage(
      "Message Display Width",
    ),
    "batch_inference_width_2": MessageLookupByLibrary.simpleMessage(
      "Result Display Width",
    ),
    "batch_inference_width_detail": MessageLookupByLibrary.simpleMessage(
      "Batch Inference Each Message Width",
    ),
    "batch_inference_width_detail_2": MessageLookupByLibrary.simpleMessage(
      "Width of Each Result",
    ),
    "beginner": MessageLookupByLibrary.simpleMessage("Beginner"),
    "below_are_your_local_folders": MessageLookupByLibrary.simpleMessage(
      "Below are your local folders",
    ),
    "benchmark": MessageLookupByLibrary.simpleMessage("Benchmark"),
    "benchmark_batch": m13,
    "benchmark_batch_not_supported_by_model":
        MessageLookupByLibrary.simpleMessage("Not supported by model"),
    "benchmark_batch_plan_range": m14,
    "benchmark_batch_plan_single": MessageLookupByLibrary.simpleMessage(
      "Batch 1",
    ),
    "benchmark_batch_result": m15,
    "benchmark_batch_supported_up_to": m16,
    "benchmark_batch_waiting_for_backend": MessageLookupByLibrary.simpleMessage(
      "Waiting for backend",
    ),
    "benchmark_best_bw": MessageLookupByLibrary.simpleMessage("Best BW"),
    "benchmark_best_decode": MessageLookupByLibrary.simpleMessage(
      "Best Decode",
    ),
    "benchmark_best_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "Best Decode / Batch",
    ),
    "benchmark_best_flops": MessageLookupByLibrary.simpleMessage("Best FLOPS"),
    "benchmark_current": MessageLookupByLibrary.simpleMessage("Current"),
    "benchmark_current_batch": m17,
    "benchmark_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "Decode / Batch",
    ),
    "benchmark_decode_progress_speed": m18,
    "benchmark_info_app_version": MessageLookupByLibrary.simpleMessage(
      "App Version",
    ),
    "benchmark_info_backend": MessageLookupByLibrary.simpleMessage("Backend"),
    "benchmark_info_build_mode": MessageLookupByLibrary.simpleMessage(
      "Build Mode",
    ),
    "benchmark_info_cpu_name": MessageLookupByLibrary.simpleMessage("CPU"),
    "benchmark_info_device_model": MessageLookupByLibrary.simpleMessage(
      "Device Model",
    ),
    "benchmark_info_file_size": MessageLookupByLibrary.simpleMessage(
      "File Size",
    ),
    "benchmark_info_gpu_name": MessageLookupByLibrary.simpleMessage("GPU"),
    "benchmark_info_os": MessageLookupByLibrary.simpleMessage("OS"),
    "benchmark_info_os_version": MessageLookupByLibrary.simpleMessage(
      "OS Version",
    ),
    "benchmark_info_soc_brand": MessageLookupByLibrary.simpleMessage(
      "SoC Brand",
    ),
    "benchmark_info_soc_name": MessageLookupByLibrary.simpleMessage("SoC Name"),
    "benchmark_info_total_memory": MessageLookupByLibrary.simpleMessage(
      "Total Memory",
    ),
    "benchmark_info_total_vram": MessageLookupByLibrary.simpleMessage(
      "Total VRAM",
    ),
    "benchmark_peak_decode": m19,
    "benchmark_plan": MessageLookupByLibrary.simpleMessage("Plan"),
    "benchmark_progress": MessageLookupByLibrary.simpleMessage(
      "Benchmark Progress",
    ),
    "benchmark_progress_speed": m20,
    "benchmark_result": MessageLookupByLibrary.simpleMessage(
      "Benchmark Result",
    ),
    "benchmark_result_speed_line": m21,
    "benchmark_run": MessageLookupByLibrary.simpleMessage("Run"),
    "benchmark_run_status": m22,
    "benchmark_support": MessageLookupByLibrary.simpleMessage("Support"),
    "benchmark_total_decode": MessageLookupByLibrary.simpleMessage(
      "Total Decode",
    ),
    "black": MessageLookupByLibrary.simpleMessage("Black"),
    "black_score": MessageLookupByLibrary.simpleMessage("Black Score"),
    "black_wins": MessageLookupByLibrary.simpleMessage("Black Wins!"),
    "bot_message_edited": MessageLookupByLibrary.simpleMessage(
      "Bot message edited, you can now send a new message",
    ),
    "branch_switcher_tooltip_first": MessageLookupByLibrary.simpleMessage(
      "Already the first message",
    ),
    "branch_switcher_tooltip_last": MessageLookupByLibrary.simpleMessage(
      "Already the last message",
    ),
    "branch_switcher_tooltip_next": MessageLookupByLibrary.simpleMessage(
      "Next message",
    ),
    "branch_switcher_tooltip_prev": MessageLookupByLibrary.simpleMessage(
      "Previous message",
    ),
    "browser_status": MessageLookupByLibrary.simpleMessage("Browser Status"),
    "cached_translations_disk": MessageLookupByLibrary.simpleMessage(
      "Cached translations (disk)",
    ),
    "cached_translations_memory": MessageLookupByLibrary.simpleMessage(
      "Cached translations (memory)",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("Camera"),
    "can_not_generate": MessageLookupByLibrary.simpleMessage("Cannot Generate"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancel_all_selection": MessageLookupByLibrary.simpleMessage(
      "Cancel All Selection",
    ),
    "cancel_download": MessageLookupByLibrary.simpleMessage("Cancel Download"),
    "cancel_update": MessageLookupByLibrary.simpleMessage("Not now"),
    "change": MessageLookupByLibrary.simpleMessage("Change"),
    "change_selected_image": MessageLookupByLibrary.simpleMessage(
      "Change Image",
    ),
    "chat": MessageLookupByLibrary.simpleMessage("Chat"),
    "chat_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "Copied to clipboard",
    ),
    "chat_empty_message": MessageLookupByLibrary.simpleMessage(
      "Please enter a message",
    ),
    "chat_history": MessageLookupByLibrary.simpleMessage("Chat History"),
    "chat_mode": MessageLookupByLibrary.simpleMessage("Chat Mode"),
    "chat_model_name": MessageLookupByLibrary.simpleMessage("Model name"),
    "chat_please_select_a_model": MessageLookupByLibrary.simpleMessage(
      "Please select a model",
    ),
    "chat_resume": MessageLookupByLibrary.simpleMessage("Resume"),
    "chat_title": MessageLookupByLibrary.simpleMessage("RWKV Chat"),
    "chat_welcome_to_use": m23,
    "chat_with_rwkv_model": MessageLookupByLibrary.simpleMessage(
      "Chat with RWKV models",
    ),
    "chat_you_need_download_model_if_you_want_to_use_it":
        MessageLookupByLibrary.simpleMessage(
          "You need to download the model first, before you can use it.",
        ),
    "chatting": MessageLookupByLibrary.simpleMessage("Chatting"),
    "check_for_updates": MessageLookupByLibrary.simpleMessage(
      "Check for updates",
    ),
    "chinese": MessageLookupByLibrary.simpleMessage("Chinese"),
    "chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "Chinese Thinking Mode Template",
    ),
    "chinese_translation_result": MessageLookupByLibrary.simpleMessage(
      "Chinese Translation Result",
    ),
    "chinese_web_search_template": MessageLookupByLibrary.simpleMessage(
      "Chinese Web Search Template",
    ),
    "choose_prebuilt_character": MessageLookupByLibrary.simpleMessage(
      "Choose prebuilt character",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "clear_application_cache": MessageLookupByLibrary.simpleMessage(
      "Clear Cache",
    ),
    "clear_application_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "Clear cached app preferences and local config? Chat history, exported files, and weight files will not be deleted. Custom model folders will remain linked.",
    ),
    "clear_memory_cache": MessageLookupByLibrary.simpleMessage(
      "Clear Memory Cache",
    ),
    "clear_text": MessageLookupByLibrary.simpleMessage("Clear text"),
    "click_here_to_select_a_new_model": MessageLookupByLibrary.simpleMessage(
      "Click here to select a new model",
    ),
    "click_here_to_start_a_new_chat": MessageLookupByLibrary.simpleMessage(
      "Click here to start a new chat",
    ),
    "click_plus_add_local_folder": MessageLookupByLibrary.simpleMessage(
      "Click + to add a local folder. RWKV Chat will scan for .pth files and RWKV .gguf files, then list them as loadable weights",
    ),
    "click_plus_to_add_more_folders": MessageLookupByLibrary.simpleMessage(
      "Click + to add more local folders",
    ),
    "click_to_load_image": MessageLookupByLibrary.simpleMessage(
      "Click to load image",
    ),
    "click_to_select_model": MessageLookupByLibrary.simpleMessage(
      "Click to select model",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "code_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "Code copied to clipboard",
    ),
    "colon": MessageLookupByLibrary.simpleMessage(": "),
    "color_theme_follow_system": MessageLookupByLibrary.simpleMessage(
      "Follow system appearance",
    ),
    "completion": MessageLookupByLibrary.simpleMessage("Completion"),
    "completion_mode": MessageLookupByLibrary.simpleMessage("Completion Mode"),
    "completion_options": MessageLookupByLibrary.simpleMessage(
      "Completion Options",
    ),
    "completion_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "Completion Options (Reasoning)",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirm_delete_file_message": MessageLookupByLibrary.simpleMessage(
      "The file will be permanently deleted from your local disk",
    ),
    "confirm_delete_file_title": MessageLookupByLibrary.simpleMessage(
      "Delete this file?",
    ),
    "confirm_forget_location_message": MessageLookupByLibrary.simpleMessage(
      "After forgetting, this folder will no longer appear in the local folder list",
    ),
    "confirm_forget_location_title": MessageLookupByLibrary.simpleMessage(
      "Forget this location?",
    ),
    "continue2": MessageLookupByLibrary.simpleMessage("Continue"),
    "continue_download": MessageLookupByLibrary.simpleMessage(
      "Continue Download",
    ),
    "continue_using_smaller_model": MessageLookupByLibrary.simpleMessage(
      "Continue using smaller model",
    ),
    "conversation_management": MessageLookupByLibrary.simpleMessage(
      "Management",
    ),
    "conversation_name_cannot_be_empty": MessageLookupByLibrary.simpleMessage(
      "Conversation name cannot be empty",
    ),
    "conversation_name_cannot_be_longer_than_30_characters": m24,
    "conversation_token_count": MessageLookupByLibrary.simpleMessage(
      "Conversation Token Count",
    ),
    "conversation_token_limit_hint_short": MessageLookupByLibrary.simpleMessage(
      "Consider a new chat",
    ),
    "conversation_token_limit_recommend_new_chat":
        MessageLookupByLibrary.simpleMessage(
          "This conversation has exceeded 8,000 tokens. We recommend starting a new chat.",
        ),
    "conversations": MessageLookupByLibrary.simpleMessage("Conversations"),
    "copy_code": MessageLookupByLibrary.simpleMessage("Copy code"),
    "copy_text": MessageLookupByLibrary.simpleMessage("Copy text"),
    "correct_count": MessageLookupByLibrary.simpleMessage("Correct Count"),
    "create_a_new_one_by_clicking_the_button_above":
        MessageLookupByLibrary.simpleMessage(
          "Create a new one by clicking the button above",
        ),
    "created_at": MessageLookupByLibrary.simpleMessage("Created at"),
    "creative_recommended": MessageLookupByLibrary.simpleMessage(
      "Creative (Recommended)",
    ),
    "creative_recommended_short": MessageLookupByLibrary.simpleMessage(
      "Creative",
    ),
    "ctx_length_label": m25,
    "current_folder_has_no_local_models": MessageLookupByLibrary.simpleMessage(
      "This folder has no local models for Chat",
    ),
    "current_model": m26,
    "current_model_from_latest_json_not_pth": MessageLookupByLibrary.simpleMessage(
      "The current model is from latest.json config, with no local model file loaded",
    ),
    "current_progress": m27,
    "current_task_tab_id": MessageLookupByLibrary.simpleMessage(
      "Current task Tab ID",
    ),
    "current_task_text_length": MessageLookupByLibrary.simpleMessage(
      "Current task text length",
    ),
    "current_task_url": MessageLookupByLibrary.simpleMessage(
      "Current task URL",
    ),
    "current_test_item": m28,
    "current_turn": MessageLookupByLibrary.simpleMessage("Current Turn"),
    "current_version": MessageLookupByLibrary.simpleMessage("Current Version"),
    "custom_difficulty": MessageLookupByLibrary.simpleMessage(
      "Custom Difficulty",
    ),
    "custom_directory_set": MessageLookupByLibrary.simpleMessage(
      "Custom directory set",
    ),
    "dark_mode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
    "dark_mode_theme": MessageLookupByLibrary.simpleMessage("Dark Mode Theme"),
    "decode": MessageLookupByLibrary.simpleMessage("Decode"),
    "decode_param": MessageLookupByLibrary.simpleMessage("Decode Param"),
    "decode_param_comprehensive": MessageLookupByLibrary.simpleMessage(
      "Comprehensive (Worth a try)",
    ),
    "decode_param_comprehensive_short": MessageLookupByLibrary.simpleMessage(
      "Comprehensive",
    ),
    "decode_param_conservative": MessageLookupByLibrary.simpleMessage(
      "Conservative (Math & Code)",
    ),
    "decode_param_conservative_short": MessageLookupByLibrary.simpleMessage(
      "Conservative",
    ),
    "decode_param_creative": MessageLookupByLibrary.simpleMessage(
      "Creative (Writing, Less Repetitive)",
    ),
    "decode_param_creative_short": MessageLookupByLibrary.simpleMessage(
      "Creative",
    ),
    "decode_param_custom": MessageLookupByLibrary.simpleMessage(
      "Custom (Manual Setup)",
    ),
    "decode_param_custom_short": MessageLookupByLibrary.simpleMessage("Custom"),
    "decode_param_default_": MessageLookupByLibrary.simpleMessage(
      "Default (Default Params)",
    ),
    "decode_param_default_short": MessageLookupByLibrary.simpleMessage(
      "Default",
    ),
    "decode_param_fixed": MessageLookupByLibrary.simpleMessage(
      "Fixed (Most Conservative)",
    ),
    "decode_param_fixed_short": MessageLookupByLibrary.simpleMessage("Fixed"),
    "decode_param_fixed_warning": MessageLookupByLibrary.simpleMessage(
      "Fixed mode makes model outputs very conservative and low in diversity. Please make sure this matches your intent.",
    ),
    "decode_param_select_message": MessageLookupByLibrary.simpleMessage(
      "We can control RWKV\'s output style through decode parameters",
    ),
    "decode_param_select_title": MessageLookupByLibrary.simpleMessage(
      "Please select decode parameters",
    ),
    "decode_params_for_each_message": MessageLookupByLibrary.simpleMessage(
      "Decode Params for Each Message",
    ),
    "decode_params_for_each_message_detail": MessageLookupByLibrary.simpleMessage(
      "The decode parameters for each message in the batch. Click to edit the decode parameters for each message in batch inference.",
    ),
    "decode_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "Decode Speed (tokens per second)",
    ),
    "default_font": MessageLookupByLibrary.simpleMessage("Default"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "delete_all": MessageLookupByLibrary.simpleMessage("Delete All"),
    "delete_branch_confirmation_message": MessageLookupByLibrary.simpleMessage(
      "This is a destructive action: it will permanently delete the current message and all its child nodes, and sync the related database records. This action cannot be undone. Continue?",
    ),
    "delete_branch_title": MessageLookupByLibrary.simpleMessage(
      "Delete Current Message",
    ),
    "delete_conversation": MessageLookupByLibrary.simpleMessage(
      "Delete Conversation",
    ),
    "delete_conversation_message": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this conversation?",
    ),
    "delete_conversations_failed": MessageLookupByLibrary.simpleMessage(
      "Failed to delete conversations",
    ),
    "delete_conversations_message": m29,
    "delete_current_branch": MessageLookupByLibrary.simpleMessage(
      "Delete Current Message",
    ),
    "delete_finished": MessageLookupByLibrary.simpleMessage("Delete completed"),
    "delete_mlx_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this MLX/CoreML cache?",
    ),
    "difficulty": MessageLookupByLibrary.simpleMessage("Difficulty"),
    "difficulty_must_be_greater_than_0": MessageLookupByLibrary.simpleMessage(
      "Difficulty must be greater than 0",
    ),
    "difficulty_must_be_less_than_81": MessageLookupByLibrary.simpleMessage(
      "Difficulty must be less than 81",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("Disabled"),
    "discord": MessageLookupByLibrary.simpleMessage("Discord"),
    "display": MessageLookupByLibrary.simpleMessage("Display Settings"),
    "dont_ask_again": MessageLookupByLibrary.simpleMessage("Don\'t ask again"),
    "download_all": MessageLookupByLibrary.simpleMessage("Download All"),
    "download_all_missing": MessageLookupByLibrary.simpleMessage(
      "Download All Missing Files",
    ),
    "download_app": MessageLookupByLibrary.simpleMessage("Download App"),
    "download_failed": MessageLookupByLibrary.simpleMessage("Download Failed"),
    "download_from_browser": MessageLookupByLibrary.simpleMessage(
      "Download from browser",
    ),
    "download_missing": MessageLookupByLibrary.simpleMessage(
      "Download Missing Files",
    ),
    "download_model": MessageLookupByLibrary.simpleMessage("Download model"),
    "download_now": MessageLookupByLibrary.simpleMessage("Download Now"),
    "download_server_": MessageLookupByLibrary.simpleMessage(
      "Download Server (Please try which one is faster)",
    ),
    "download_source": MessageLookupByLibrary.simpleMessage("Download Source"),
    "downloading": MessageLookupByLibrary.simpleMessage("Downloading"),
    "drag_local_model_file_to_add_folder": MessageLookupByLibrary.simpleMessage(
      "Drag a .pth file, a RWKV .gguf file, or a folder here to add its folder to the scan list",
    ),
    "draw": MessageLookupByLibrary.simpleMessage("Draw!"),
    "dump_see_files": MessageLookupByLibrary.simpleMessage(
      "Dump Message Records",
    ),
    "dump_see_files_alert_message": m30,
    "dump_see_files_subtitle": MessageLookupByLibrary.simpleMessage(
      "Help us improve the algorithm",
    ),
    "dump_started": MessageLookupByLibrary.simpleMessage("Auto dump enabled"),
    "dump_stopped": MessageLookupByLibrary.simpleMessage("Auto dump disabled"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "edit_original_question": MessageLookupByLibrary.simpleMessage(
      "Edit original question",
    ),
    "editing": MessageLookupByLibrary.simpleMessage("Editing"),
    "en_to_zh": MessageLookupByLibrary.simpleMessage("EN->ZH"),
    "enable_system_proxy": MessageLookupByLibrary.simpleMessage(
      "Enable system proxy",
    ),
    "enabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "end": MessageLookupByLibrary.simpleMessage("End"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "english_translation_result": MessageLookupByLibrary.simpleMessage(
      "English Translation Result",
    ),
    "ensure_you_have_enough_memory_to_load_the_model":
        MessageLookupByLibrary.simpleMessage(
          "Please ensure your device has enough memory, otherwise the application might crash",
        ),
    "enter_text_to_expand": MessageLookupByLibrary.simpleMessage(
      "Enter text to expand",
    ),
    "enter_text_to_translate": MessageLookupByLibrary.simpleMessage(
      "Enter text to translate...",
    ),
    "escape_characters_rendered": MessageLookupByLibrary.simpleMessage(
      "Escape characters rendered",
    ),
    "exit_editing": MessageLookupByLibrary.simpleMessage("Exit editing"),
    "experimental_features": MessageLookupByLibrary.simpleMessage(
      "Experimental Features",
    ),
    "experimental_features_description": MessageLookupByLibrary.simpleMessage(
      "These features are still being tested and may change in future versions.",
    ),
    "expert": MessageLookupByLibrary.simpleMessage("Expert"),
    "explore_rwkv": MessageLookupByLibrary.simpleMessage("Explore RWKV"),
    "exploring": MessageLookupByLibrary.simpleMessage("Exploring..."),
    "export_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "Export All Weight Files",
    ),
    "export_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "All downloaded weight files will be exported as individual files to the selected directory. Existing files with the same name will be skipped.",
    ),
    "export_conversation_failed": MessageLookupByLibrary.simpleMessage(
      "Export conversation failed",
    ),
    "export_conversation_to_txt": MessageLookupByLibrary.simpleMessage(
      "Export conversation to .txt file",
    ),
    "export_data": MessageLookupByLibrary.simpleMessage("Export Data"),
    "export_debug_panels_to_txt": MessageLookupByLibrary.simpleMessage(
      "Export Debug Panels to .txt",
    ),
    "export_failed": MessageLookupByLibrary.simpleMessage("Export failed"),
    "export_markdown_archive": MessageLookupByLibrary.simpleMessage(
      "Export Markdown Archive",
    ),
    "export_sqlite_database": MessageLookupByLibrary.simpleMessage(
      "Export SQLite Database",
    ),
    "export_success": MessageLookupByLibrary.simpleMessage("Export successful"),
    "export_title": MessageLookupByLibrary.simpleMessage("Conversation title:"),
    "export_weight_file": MessageLookupByLibrary.simpleMessage(
      "Export Weight File",
    ),
    "extra_large": MessageLookupByLibrary.simpleMessage("Extra Large (130%)"),
    "failed_to_check_for_updates": MessageLookupByLibrary.simpleMessage(
      "Failed to check for updates",
    ),
    "failed_to_create_directory": MessageLookupByLibrary.simpleMessage(
      "Failed to create directory",
    ),
    "failed_to_delete_file": m31,
    "fake_batch_inference_benchmark": MessageLookupByLibrary.simpleMessage(
      "Fake batch inference benchmark",
    ),
    "file_already_exists": MessageLookupByLibrary.simpleMessage(
      "File already exists",
    ),
    "file_not_found": MessageLookupByLibrary.simpleMessage("File not found"),
    "file_not_supported": MessageLookupByLibrary.simpleMessage(
      "This file is not yet supported. Please check if the file name is correct",
    ),
    "file_path_not_found": MessageLookupByLibrary.simpleMessage(
      "File path not found",
    ),
    "files": MessageLookupByLibrary.simpleMessage("files"),
    "files_moved_with_failures": m32,
    "filter": MessageLookupByLibrary.simpleMessage(
      "Hello, I can\'t answer this question right now. Let\'s talk about something else.",
    ),
    "finish_recording": MessageLookupByLibrary.simpleMessage(
      "Recording finished",
    ),
    "folder_already_added": MessageLookupByLibrary.simpleMessage(
      "This folder has already been added",
    ),
    "folder_not_accessible_check_permission":
        MessageLookupByLibrary.simpleMessage(
          "This folder is not accessible. Please check folder permissions",
        ),
    "folder_not_found_on_device": MessageLookupByLibrary.simpleMessage(
      "This folder was not found on your device",
    ),
    "follow_system": MessageLookupByLibrary.simpleMessage("System"),
    "follow_us_on_twitter": MessageLookupByLibrary.simpleMessage(
      "Follow us on Twitter",
    ),
    "font_preview_markdown_asset": MessageLookupByLibrary.simpleMessage(
      "assets/lib/font_preview/font_preview_en.md",
    ),
    "font_preview_user_message": MessageLookupByLibrary.simpleMessage(
      "Hello! This is a preview of user messages.\nThe second line changes with the line height you choose.",
    ),
    "font_setting": MessageLookupByLibrary.simpleMessage("Font Settings"),
    "font_size": MessageLookupByLibrary.simpleMessage("Font Size"),
    "font_size_default": MessageLookupByLibrary.simpleMessage("Default (100%)"),
    "font_size_follow_system": MessageLookupByLibrary.simpleMessage(
      "Follow System Font Size",
    ),
    "foo_bar": MessageLookupByLibrary.simpleMessage("foo bar"),
    "force_dark_mode": MessageLookupByLibrary.simpleMessage("Force Dark Mode"),
    "force_import": MessageLookupByLibrary.simpleMessage("Force import"),
    "force_import_model_message": MessageLookupByLibrary.simpleMessage(
      "This file is recognized as RWKV GGUF but is not listed in the app catalog. It may fail to load or run after import. The app does not guarantee that it will work. Continue?",
    ),
    "force_import_model_title": MessageLookupByLibrary.simpleMessage(
      "Force import uncatalogued model?",
    ),
    "forget_location_success": MessageLookupByLibrary.simpleMessage(
      "Location forgotten",
    ),
    "forget_this_location": MessageLookupByLibrary.simpleMessage(
      "Forget this location",
    ),
    "found_new_version_available": MessageLookupByLibrary.simpleMessage(
      "Found New Version Available",
    ),
    "frequency_penalty_with_value": m33,
    "from_model": MessageLookupByLibrary.simpleMessage("From Model: %s"),
    "gallery": MessageLookupByLibrary.simpleMessage("Gallery"),
    "game_over": MessageLookupByLibrary.simpleMessage("Game Over!"),
    "generate": MessageLookupByLibrary.simpleMessage("Generate"),
    "generate_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage(
          "Generate the world\'s hardest Sudoku",
        ),
    "generate_random_sudoku_puzzle": MessageLookupByLibrary.simpleMessage(
      "Generate Random Sudoku Puzzle",
    ),
    "generated_questions": MessageLookupByLibrary.simpleMessage(
      "Generated Questions",
    ),
    "generating": MessageLookupByLibrary.simpleMessage("Generating..."),
    "github_repository": MessageLookupByLibrary.simpleMessage(
      "Github Repository",
    ),
    "go_to_home_page": MessageLookupByLibrary.simpleMessage("Go to Home Page"),
    "go_to_settings": MessageLookupByLibrary.simpleMessage("Go to settings"),
    "got_it": MessageLookupByLibrary.simpleMessage("Got it"),
    "hello_ask_me_anything": MessageLookupByLibrary.simpleMessage(
      "Hello, Ask Me \nAnything...",
    ),
    "hide_stack": MessageLookupByLibrary.simpleMessage("Hide Thought Stack"),
    "hide_translations": MessageLookupByLibrary.simpleMessage(
      "Hide Translations",
    ),
    "hint_chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "Default use \'<think>好的\', in models released before 2025-09-21, will automatically use \'<think>嗯\'",
    ),
    "hint_system_prompt": MessageLookupByLibrary.simpleMessage(
      "Example: System: You are a powerful RWKV large language model, and you always patiently answer users\' questions.",
    ),
    "hold_to_record_release_to_send": MessageLookupByLibrary.simpleMessage(
      "Hold to record, release to send",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "http_service_port": m34,
    "human": MessageLookupByLibrary.simpleMessage("Human"),
    "hyphen": MessageLookupByLibrary.simpleMessage("-"),
    "i_want_rwkv_to_say": MessageLookupByLibrary.simpleMessage(
      "I want RWKV to say...",
    ),
    "idle": MessageLookupByLibrary.simpleMessage("Idle"),
    "imitate": m35,
    "imitate_fle": m36,
    "imitate_target": MessageLookupByLibrary.simpleMessage("Use"),
    "import_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "Import All Weight Files",
    ),
    "import_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "Select a ZIP file exported from this app. All weight files in the ZIP will be imported. Existing files will be overwritten if they have the same name.",
    ),
    "import_all_weight_files_success": m37,
    "import_failed": MessageLookupByLibrary.simpleMessage("Import failed"),
    "import_success": MessageLookupByLibrary.simpleMessage("Import successful"),
    "import_weight_file": MessageLookupByLibrary.simpleMessage(
      "Import Weight File",
    ),
    "in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2":
        MessageLookupByLibrary.simpleMessage(
          "In-context search will be activated when both breadth and depth are greater than 2",
        ),
    "inference_engine": MessageLookupByLibrary.simpleMessage(
      "Inference Engine",
    ),
    "inference_engine_version": m38,
    "inference_is_done": MessageLookupByLibrary.simpleMessage(
      "🎉 Inference Done",
    ),
    "inference_is_running": MessageLookupByLibrary.simpleMessage(
      "Inference Running",
    ),
    "input_chinese_text_here": MessageLookupByLibrary.simpleMessage(
      "Input Chinese text here",
    ),
    "input_english_text_here": MessageLookupByLibrary.simpleMessage(
      "Input English text here",
    ),
    "intonations": MessageLookupByLibrary.simpleMessage("Intonations"),
    "intro": MessageLookupByLibrary.simpleMessage(
      "Explore the RWKV v7 series large language models, including 0.1B/0.4B/1.5B/2.9B parameter versions. Optimized for mobile devices, they run completely offline after loading, no server communication required.",
    ),
    "invalid_puzzle": MessageLookupByLibrary.simpleMessage("Invalid Puzzle"),
    "invalid_value": MessageLookupByLibrary.simpleMessage("Invalid Value"),
    "invalid_zip_file": MessageLookupByLibrary.simpleMessage(
      "Invalid ZIP file or file format not recognized",
    ),
    "its_your_turn": MessageLookupByLibrary.simpleMessage("Your turn~"),
    "japanese": MessageLookupByLibrary.simpleMessage("Japanese"),
    "join_our_discord_server": MessageLookupByLibrary.simpleMessage(
      "Join our Discord Server",
    ),
    "join_the_community": MessageLookupByLibrary.simpleMessage(
      "Join the Community",
    ),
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
    "just_watch_me": MessageLookupByLibrary.simpleMessage("😎 Watch me!"),
    "korean": MessageLookupByLibrary.simpleMessage("Korean"),
    "lambada_test": MessageLookupByLibrary.simpleMessage("LAMBADA Test"),
    "lan_server": MessageLookupByLibrary.simpleMessage("LAN Server"),
    "large": MessageLookupByLibrary.simpleMessage("Large (120%)"),
    "latest_version": MessageLookupByLibrary.simpleMessage("Latest Version"),
    "lazy": MessageLookupByLibrary.simpleMessage("Lazy"),
    "lazy_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "Lazy Thinking Mode Template",
    ),
    "less_than_01_gb": MessageLookupByLibrary.simpleMessage("< 0.01 GB"),
    "license": MessageLookupByLibrary.simpleMessage("Open Source License"),
    "life_span": MessageLookupByLibrary.simpleMessage("Life Span"),
    "light_mode": MessageLookupByLibrary.simpleMessage("Light Mode"),
    "line_break_rendered": MessageLookupByLibrary.simpleMessage(
      "Line break rendered",
    ),
    "line_break_symbol_settings": MessageLookupByLibrary.simpleMessage(
      "Line break symbol",
    ),
    "load_": MessageLookupByLibrary.simpleMessage("Load"),
    "load_data": MessageLookupByLibrary.simpleMessage("Load Data"),
    "loaded": MessageLookupByLibrary.simpleMessage("Loaded"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading..."),
    "loading_progress_percent": m39,
    "local_folder_name": m40,
    "local_models_unverified": MessageLookupByLibrary.simpleMessage(
      "Local models (unverified)",
    ),
    "local_pth_files_section_title": MessageLookupByLibrary.simpleMessage(
      "Local model files",
    ),
    "local_pth_option_files_in_config": MessageLookupByLibrary.simpleMessage(
      "Weights in config",
    ),
    "local_pth_option_local_pth_files": MessageLookupByLibrary.simpleMessage(
      "Local model files",
    ),
    "local_pth_you_can_select": MessageLookupByLibrary.simpleMessage(
      "You can select and load local .pth files or RWKV .gguf files",
    ),
    "medium": MessageLookupByLibrary.simpleMessage("Medium (110%)"),
    "memory_used": m41,
    "message_content": MessageLookupByLibrary.simpleMessage("Message content"),
    "message_in_queue": m42,
    "message_line_height": MessageLookupByLibrary.simpleMessage(
      "Message Line Height",
    ),
    "message_line_height_default_hint": MessageLookupByLibrary.simpleMessage(
      "Default uses the font and renderer\'s native line height instead of a fixed 1.0x. The custom range here is 1.0x to 2.0x.",
    ),
    "message_token_count": MessageLookupByLibrary.simpleMessage(
      "Message Token Count",
    ),
    "mimic": MessageLookupByLibrary.simpleMessage("Mimic"),
    "mlx_cache": MessageLookupByLibrary.simpleMessage("MLX/CoreML Cache"),
    "mlx_cache_notice": MessageLookupByLibrary.simpleMessage(
      "Deleting MLX/CoreML cache can free disk space, but the next MLX/CoreML model load may take longer.",
    ),
    "mode": MessageLookupByLibrary.simpleMessage("Mode"),
    "model": MessageLookupByLibrary.simpleMessage("Model"),
    "model_configuration_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Model configuration has not loaded. Please try again later.",
    ),
    "model_import_size_mismatch": MessageLookupByLibrary.simpleMessage(
      "The file size does not match the catalog. The file was not imported.",
    ),
    "model_item_ios18_weight_hint": MessageLookupByLibrary.simpleMessage(
      "Upgrade to iOS 18+ to use this weight, faster and more power-efficient",
    ),
    "model_loading": MessageLookupByLibrary.simpleMessage("Model Loading..."),
    "model_output": m43,
    "model_picker_local": MessageLookupByLibrary.simpleMessage("Local models"),
    "model_picker_prebuilt": MessageLookupByLibrary.simpleMessage(
      "Pre-quantized models",
    ),
    "model_settings": MessageLookupByLibrary.simpleMessage("Model Settings"),
    "model_size_increased_please_open_a_new_conversation":
        MessageLookupByLibrary.simpleMessage(
          "Model size increased, please open a new conversation, to improve the conversation quality",
        ),
    "monospace_font_setting": MessageLookupByLibrary.simpleMessage(
      "Monospace Font Setting",
    ),
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "more_questions": MessageLookupByLibrary.simpleMessage("More Questions"),
    "moving_files": MessageLookupByLibrary.simpleMessage("Moving files..."),
    "multi_question_continue": MessageLookupByLibrary.simpleMessage("Continue"),
    "multi_question_entry_detail": MessageLookupByLibrary.simpleMessage(
      "Ask multiple questions and get answers in parallel",
    ),
    "multi_question_input_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your question...",
    ),
    "multi_question_no_answer": MessageLookupByLibrary.simpleMessage(
      "No answer yet",
    ),
    "multi_question_send_all": MessageLookupByLibrary.simpleMessage("Send All"),
    "multi_question_title": MessageLookupByLibrary.simpleMessage(
      "Multi-Question Parallel",
    ),
    "multi_thread": MessageLookupByLibrary.simpleMessage("Multi-threaded"),
    "my_voice": MessageLookupByLibrary.simpleMessage("My Voice"),
    "neko": MessageLookupByLibrary.simpleMessage("Neko"),
    "network_error": MessageLookupByLibrary.simpleMessage("Network Error"),
    "new_chat": MessageLookupByLibrary.simpleMessage("New Chat"),
    "new_chat_started": MessageLookupByLibrary.simpleMessage(
      "New chat started",
    ),
    "new_chat_template": MessageLookupByLibrary.simpleMessage(
      "New Chat Template",
    ),
    "new_chat_template_helper_text": MessageLookupByLibrary.simpleMessage(
      "This will be inserted with each new conversation, separated by two line breaks, for example: \nHello, who are you?\n\nHello, I\'m RWKV, is there anything I can help you with?",
    ),
    "new_conversation": MessageLookupByLibrary.simpleMessage(
      "New Conversation",
    ),
    "new_game": MessageLookupByLibrary.simpleMessage("New Game"),
    "new_version_available": MessageLookupByLibrary.simpleMessage(
      "New version available",
    ),
    "new_version_found": MessageLookupByLibrary.simpleMessage(
      "New version found",
    ),
    "no_audio_file": MessageLookupByLibrary.simpleMessage("No audio file"),
    "no_browser_windows_connected": MessageLookupByLibrary.simpleMessage(
      "No browser windows connected",
    ),
    "no_cell_available": MessageLookupByLibrary.simpleMessage(
      "No cell available",
    ),
    "no_conversation_yet": MessageLookupByLibrary.simpleMessage(
      "No conversation yet",
    ),
    "no_conversations_yet": MessageLookupByLibrary.simpleMessage(
      "No Conversations Yet",
    ),
    "no_data": MessageLookupByLibrary.simpleMessage("No Data"),
    "no_files_in_zip": MessageLookupByLibrary.simpleMessage(
      "No valid weight files found in the ZIP file",
    ),
    "no_latest_version_info": MessageLookupByLibrary.simpleMessage(
      "No latest version information",
    ),
    "no_local_folders": MessageLookupByLibrary.simpleMessage(
      "You haven\'t added a local folder that contains model files",
    ),
    "no_local_pth_loaded_yet": MessageLookupByLibrary.simpleMessage(
      "No local model file loaded yet",
    ),
    "no_message_to_export": MessageLookupByLibrary.simpleMessage(
      "No message to export",
    ),
    "no_model_selected": MessageLookupByLibrary.simpleMessage(
      "No model selected",
    ),
    "no_puzzle": MessageLookupByLibrary.simpleMessage("No Sudoku"),
    "no_weight_files_guide_message": MessageLookupByLibrary.simpleMessage(
      "You haven\'t downloaded any weight files yet. Go to the home page to download and experience the app.",
    ),
    "no_weight_files_guide_title": MessageLookupByLibrary.simpleMessage(
      "No Weight Files",
    ),
    "no_weight_files_to_export": MessageLookupByLibrary.simpleMessage(
      "No weight files to export",
    ),
    "not_all_the_same": MessageLookupByLibrary.simpleMessage(
      "Not all the same",
    ),
    "not_syncing": MessageLookupByLibrary.simpleMessage("Not syncing"),
    "npu_not_supported_title": m44,
    "npu_recommendation_divider": MessageLookupByLibrary.simpleMessage(
      "We recommend choosing an NPU model above",
    ),
    "number": MessageLookupByLibrary.simpleMessage("Number"),
    "nyan_nyan": MessageLookupByLibrary.simpleMessage("Nyan~~,Nyan~~"),
    "ocr_guide_text": m45,
    "ocr_title": MessageLookupByLibrary.simpleMessage("OCR"),
    "off": MessageLookupByLibrary.simpleMessage("Off"),
    "offline_translator": MessageLookupByLibrary.simpleMessage(
      "Offline Translator",
    ),
    "offline_translator_detail": MessageLookupByLibrary.simpleMessage(
      "Translate text on your device",
    ),
    "offline_translator_server": MessageLookupByLibrary.simpleMessage(
      "Offline Translator Server",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "open_containing_folder": MessageLookupByLibrary.simpleMessage(
      "Open containing folder",
    ),
    "open_database_folder": MessageLookupByLibrary.simpleMessage(
      "Open Database Folder",
    ),
    "open_debug_log_panel": MessageLookupByLibrary.simpleMessage(
      "Open Debug Log Panel",
    ),
    "open_folder": MessageLookupByLibrary.simpleMessage("Open folder"),
    "open_folder_create_failed": m46,
    "open_folder_created_success": MessageLookupByLibrary.simpleMessage(
      "Empty folder created successfully.",
    ),
    "open_folder_creating_empty": MessageLookupByLibrary.simpleMessage(
      "Folder does not exist, creating empty folder.",
    ),
    "open_folder_path_is_null": MessageLookupByLibrary.simpleMessage(
      "Folder path is null.",
    ),
    "open_folder_unsupported_on_platform": m47,
    "open_official_download_page": MessageLookupByLibrary.simpleMessage(
      "Open Official Download Page",
    ),
    "open_state_panel": MessageLookupByLibrary.simpleMessage(
      "Open State Panel",
    ),
    "or_select_a_wav_file_to_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage(
          "Or select a WAV file for RWKV to imitate.",
        ),
    "or_you_can_start_a_new_empty_chat": MessageLookupByLibrary.simpleMessage(
      "Or start a new empty chat",
    ),
    "othello_title": MessageLookupByLibrary.simpleMessage("RWKV Othello"),
    "other_files": MessageLookupByLibrary.simpleMessage(
      "Other Files (These may be outdated or unsupported weights that RWKV Chat no longer needs)",
    ),
    "other_settings": MessageLookupByLibrary.simpleMessage("Other Settings"),
    "output": MessageLookupByLibrary.simpleMessage("Output"),
    "overseas": MessageLookupByLibrary.simpleMessage("(Overseas)"),
    "overwrite": MessageLookupByLibrary.simpleMessage("Overwrite"),
    "overwrite_file_confirmation": MessageLookupByLibrary.simpleMessage(
      "File already exists. Do you want to overwrite it?",
    ),
    "parameter_description": MessageLookupByLibrary.simpleMessage(
      "Parameter Description",
    ),
    "parameter_description_detail": MessageLookupByLibrary.simpleMessage(
      "Temperature: Controls randomness. Higher values (e.g., 0.8) make output more creative/random; lower values (e.g., 0.2) make it more focused/deterministic.\n\nTop P: Controls diversity. The model considers only tokens with cumulative probability summing to Top P. Lower values (e.g., 0.5) ignore low-probability words, making output more relevant.\n\nPresence Penalty: Penalizes tokens based on whether they have appeared in the text. Positive values increase the likelihood of talking about new topics.\n\nFrequency Penalty: Penalizes tokens based on their frequency in the text. Positive values decrease the likelihood of repeating lines verbatim.\n\nPenalty Decay: Controls how the penalty decays over distance.",
    ),
    "parameter_help_frequency_penalty": MessageLookupByLibrary.simpleMessage(
      "Discourages repeated tokens (pieces of text) based on how often they appear. More frequent tokens receive a stronger penalty.\n\nHigher: reduces repeated wording more strongly.\nLower: allows more repetition.\n\nVery high values can make the text less coherent.",
    ),
    "parameter_help_label": m48,
    "parameter_help_max_length": MessageLookupByLibrary.simpleMessage(
      "Caps the number of tokens generated in one response, including generated thinking. Tokens are pieces of text, not a character or word count.\n\nLower: reaches the limit sooner and may cut a response short.\nHigher: permits longer output, which may take more time.\n\nThis is a limit; the model can finish earlier.",
    ),
    "parameter_help_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "Controls how quickly repetition penalties fade as text is generated.\n\nLower (e.g. 0.990): fades faster, so earlier wording is easier to reuse.\nHigher (e.g. 0.999): fades slower, so repetition is discouraged for longer.\n\nThis does not change the model\'s context memory length.",
    ),
    "parameter_help_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "Discourages reusing tokens (pieces of text) that have already appeared.\n\nHigher: encourages different wording.\nLower: makes earlier wording easier to reuse.\n\nVery high values can disrupt content that needs repeated names, terms, or code.",
    ),
    "parameter_help_temperature": MessageLookupByLibrary.simpleMessage(
      "Controls how randomly the model chooses its next token (a piece of text).\n\nLower: favors more predictable wording.\nHigher: allows more varied wording, but may drift off topic.\n\nKeep the default if unsure. A lower value does not guarantee a correct answer.",
    ),
    "parameter_help_top_p": MessageLookupByLibrary.simpleMessage(
      "Limits the pool of possible next tokens (pieces of text). The model keeps the most likely candidates until their combined probability reaches Top P.\n\nLower: narrows the choices.\nHigher: allows more varied wording.\n\nFor example, 0.5 means about 50% combined probability, not half the vocabulary.",
    ),
    "path_label": m49,
    "pause": MessageLookupByLibrary.simpleMessage("Pause"),
    "paused_reply_edit_hint": MessageLookupByLibrary.simpleMessage(
      "Response paused. If you need to revise your last question, editing it and generating a new response usually works better.",
    ),
    "paused_reply_guidance_feature": MessageLookupByLibrary.simpleMessage(
      "Prompt revision after pausing",
    ),
    "paused_reply_guidance_feature_description":
        MessageLookupByLibrary.simpleMessage(
          "After a response is paused, suggest editing the original prompt and generating again.",
        ),
    "penalty_decay_with_value": m50,
    "performance_test": MessageLookupByLibrary.simpleMessage(
      "Performance Test",
    ),
    "performance_test_description": MessageLookupByLibrary.simpleMessage(
      "Test speed and accuracy",
    ),
    "perplexity": MessageLookupByLibrary.simpleMessage("Perplexity"),
    "players": MessageLookupByLibrary.simpleMessage("Players"),
    "playing_partial_generated_audio": MessageLookupByLibrary.simpleMessage(
      "Playing partially generated audio",
    ),
    "please_check_the_result": MessageLookupByLibrary.simpleMessage(
      "Please check the result",
    ),
    "please_enter_a_number_0_means_empty": MessageLookupByLibrary.simpleMessage(
      "Please enter a number. 0 means empty.",
    ),
    "please_enter_conversation_name": MessageLookupByLibrary.simpleMessage(
      "Please enter conversation name",
    ),
    "please_enter_text_to_generate_tts": MessageLookupByLibrary.simpleMessage(
      "Please enter text to generate TTS",
    ),
    "please_enter_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "Please enter the difficulty",
    ),
    "please_entry_some_text_to_continue": MessageLookupByLibrary.simpleMessage(
      "Please entry some text to continue",
    ),
    "please_grant_permission_to_use_microphone":
        MessageLookupByLibrary.simpleMessage(
          "Please grant permission to use the microphone",
        ),
    "please_load_model_first": MessageLookupByLibrary.simpleMessage(
      "Please load the model first",
    ),
    "please_manually_migrate_files": MessageLookupByLibrary.simpleMessage(
      "Path updated. Please manually move or copy files if needed.",
    ),
    "please_select_a_branch_to_continue_the_conversation":
        MessageLookupByLibrary.simpleMessage(
          "Please select a branch to continue the conversation",
        ),
    "please_select_a_spk_or_a_wav_file": MessageLookupByLibrary.simpleMessage(
      "Please select a preset voice or record your voice",
    ),
    "please_select_a_world_type": MessageLookupByLibrary.simpleMessage(
      "Please select a See Type",
    ),
    "please_select_an_image_first": MessageLookupByLibrary.simpleMessage(
      "Please select an image first",
    ),
    "please_select_an_image_from_the_following_options":
        MessageLookupByLibrary.simpleMessage(
          "Please select an image from the following options",
        ),
    "please_select_application_language": MessageLookupByLibrary.simpleMessage(
      "Please select application language",
    ),
    "please_select_font_size": MessageLookupByLibrary.simpleMessage(
      "Please select font size",
    ),
    "please_select_model": MessageLookupByLibrary.simpleMessage(
      "Please Select Model",
    ),
    "please_select_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "Please select the difficulty",
    ),
    "please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index":
        m51,
    "please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages":
        MessageLookupByLibrary.simpleMessage(
          "Please select the sampler and penalty parameters to set for all messages",
        ),
    "please_wait_for_it_to_finish": MessageLookupByLibrary.simpleMessage(
      "Please wait for it to finish",
    ),
    "please_wait_for_the_model_to_finish_generating":
        MessageLookupByLibrary.simpleMessage(
          "Please wait for the model to finish generating",
        ),
    "please_wait_for_the_model_to_generate":
        MessageLookupByLibrary.simpleMessage(
          "Please wait for the model to generate",
        ),
    "please_wait_for_the_model_to_load": MessageLookupByLibrary.simpleMessage(
      "Please wait for the model to load",
    ),
    "power_user": MessageLookupByLibrary.simpleMessage("Power User"),
    "prebuilt": MessageLookupByLibrary.simpleMessage("Prebuilt"),
    "prebuilt_models_intro": MessageLookupByLibrary.simpleMessage(
      "Below are RWKV Chat pre-quantized models",
    ),
    "prebuilt_voices": MessageLookupByLibrary.simpleMessage("Prebuilt Voices"),
    "prefer": MessageLookupByLibrary.simpleMessage("Prefer"),
    "prefer_chinese": MessageLookupByLibrary.simpleMessage(
      "Prefer Chinese Inference",
    ),
    "prefill": MessageLookupByLibrary.simpleMessage("Prefill"),
    "prefill_progress_percent": m52,
    "prefill_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "Prefill Speed (tokens per second)",
    ),
    "prefix_bank": MessageLookupByLibrary.simpleMessage("Prefix Bank"),
    "prefix_examples": MessageLookupByLibrary.simpleMessage("Prefix Examples"),
    "presence_penalty_with_value": m53,
    "preview": MessageLookupByLibrary.simpleMessage("Preview"),
    "processing_image": MessageLookupByLibrary.simpleMessage(
      "Processing image...",
    ),
    "prompt": MessageLookupByLibrary.simpleMessage("Prompt"),
    "prompt_template": MessageLookupByLibrary.simpleMessage("Prompt Template"),
    "qq_group_1": MessageLookupByLibrary.simpleMessage("QQ Group 1"),
    "qq_group_2": MessageLookupByLibrary.simpleMessage("QQ Group 2"),
    "quantization": MessageLookupByLibrary.simpleMessage("Quantization"),
    "question": MessageLookupByLibrary.simpleMessage("Question"),
    "question_generator": MessageLookupByLibrary.simpleMessage(
      "Question Generator",
    ),
    "question_generator_context_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage(
          "If you leave this blank, RWKV will generate questions based on the context.",
        ),
    "question_generator_count": MessageLookupByLibrary.simpleMessage("Count"),
    "question_generator_empty_chat_batch_hint":
        MessageLookupByLibrary.simpleMessage(
          "Choose an opening above, then tap Generate and let RWKV suggest a few questions you can send right away.",
        ),
    "question_generator_empty_chat_hint": MessageLookupByLibrary.simpleMessage(
      "Choose an opening above, then tap Generate and let RWKV suggest a question you can send right away.",
    ),
    "question_generator_language_switched_hint":
        MessageLookupByLibrary.simpleMessage(
          "After switching languages, the suggested openings above will change as well. Pick one you like and let RWKV continue from there.",
        ),
    "question_generator_mock_batch_description":
        MessageLookupByLibrary.simpleMessage(
          "Need a little inspiration? Let RWKV suggest a few questions for you.",
        ),
    "question_generator_mock_description": MessageLookupByLibrary.simpleMessage(
      "Not sure how to start? Let RWKV come up with a question for you.",
    ),
    "question_generator_prefix_guide": MessageLookupByLibrary.simpleMessage(
      "Tap different openings below and RWKV will build questions from them. You can also edit the text box below to write your own opening.",
    ),
    "question_generator_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage(
          "Write the opening you want RWKV to continue...",
        ),
    "question_generator_prefix_required": MessageLookupByLibrary.simpleMessage(
      "Please enter a question prefix first",
    ),
    "question_generator_prefixes": MessageLookupByLibrary.simpleMessage(
      "Question Prefixes",
    ),
    "question_generator_question_action_guide":
        MessageLookupByLibrary.simpleMessage(
          "Tap any generated question to paste it into the chat input box.",
        ),
    "question_generator_tap_generate_hint": m54,
    "question_language": MessageLookupByLibrary.simpleMessage(
      "I want RWKV to ask in this language...",
    ),
    "queued_x": m55,
    "quick_thinking": MessageLookupByLibrary.simpleMessage("Quick Reasoning"),
    "quick_thinking_enabled": MessageLookupByLibrary.simpleMessage(
      "Quick Reasoning Enabled",
    ),
    "reached_bottom": MessageLookupByLibrary.simpleMessage("Stay tuned"),
    "real_time_update": MessageLookupByLibrary.simpleMessage(
      "Real-time Update",
    ),
    "reason": MessageLookupByLibrary.simpleMessage("Reasoning"),
    "reasoning_enabled": MessageLookupByLibrary.simpleMessage("Reasoning Mode"),
    "recording_your_voice": MessageLookupByLibrary.simpleMessage(
      "Recording your voice...",
    ),
    "reference_source": MessageLookupByLibrary.simpleMessage("Search sources"),
    "refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
    "refresh_complete": MessageLookupByLibrary.simpleMessage(
      "Refresh complete",
    ),
    "refreshed": MessageLookupByLibrary.simpleMessage("Refreshed"),
    "regenerate": MessageLookupByLibrary.simpleMessage("Regenerate"),
    "remaining": MessageLookupByLibrary.simpleMessage("Remaining Time:"),
    "rename": MessageLookupByLibrary.simpleMessage("Rename"),
    "render_newline_directly": MessageLookupByLibrary.simpleMessage(
      "Render newline directly",
    ),
    "render_space_symbol": MessageLookupByLibrary.simpleMessage(
      "Render space symbol",
    ),
    "report_an_issue_on_github": MessageLookupByLibrary.simpleMessage(
      "Report an issue on Github",
    ),
    "reselect_model": MessageLookupByLibrary.simpleMessage("Reselect model"),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "reset_to_default": MessageLookupByLibrary.simpleMessage(
      "Reset to default",
    ),
    "reset_to_default_directory": MessageLookupByLibrary.simpleMessage(
      "Reset to default directory",
    ),
    "response_style": MessageLookupByLibrary.simpleMessage("Answer Style"),
    "response_style_auto_switched_to_jin": MessageLookupByLibrary.simpleMessage(
      "Switched back to Jin style automatically",
    ),
    "response_style_batch_not_supported": m56,
    "response_style_button": MessageLookupByLibrary.simpleMessage("Style"),
    "response_style_keep_one": MessageLookupByLibrary.simpleMessage(
      "Keep at least one response style enabled",
    ),
    "response_style_many": MessageLookupByLibrary.simpleMessage("Many Styles"),
    "response_style_random_questions": m57,
    "response_style_random_questions_not_enough": m58,
    "response_style_route_en": MessageLookupByLibrary.simpleMessage("English"),
    "response_style_route_en_detail": MessageLookupByLibrary.simpleMessage(
      "Final answer in English",
    ),
    "response_style_route_gu": MessageLookupByLibrary.simpleMessage("古"),
    "response_style_route_gu_detail": MessageLookupByLibrary.simpleMessage(
      "Classical Chinese tone",
    ),
    "response_style_route_ja_detail": MessageLookupByLibrary.simpleMessage(
      "Japanese only",
    ),
    "response_style_route_jin": MessageLookupByLibrary.simpleMessage("今"),
    "response_style_route_jin_detail": MessageLookupByLibrary.simpleMessage(
      "Natural, direct",
    ),
    "response_style_route_mao": MessageLookupByLibrary.simpleMessage("猫"),
    "response_style_route_mao_detail": MessageLookupByLibrary.simpleMessage(
      "Playful cat voice",
    ),
    "response_style_route_yue_detail": MessageLookupByLibrary.simpleMessage(
      "Written Cantonese",
    ),
    "restore_default": MessageLookupByLibrary.simpleMessage("Restore Default"),
    "result": MessageLookupByLibrary.simpleMessage("Result"),
    "resume": MessageLookupByLibrary.simpleMessage("Resume"),
    "role_play": MessageLookupByLibrary.simpleMessage("Role Play"),
    "role_play_intro": MessageLookupByLibrary.simpleMessage(
      "Play as your favorite character",
    ),
    "runtime_log_panel": MessageLookupByLibrary.simpleMessage(
      "Runtime Log Panel",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Russian"),
    "rwkv": MessageLookupByLibrary.simpleMessage("RWKV"),
    "rwkv_chat": MessageLookupByLibrary.simpleMessage("RWKV Chat"),
    "rwkv_othello": MessageLookupByLibrary.simpleMessage("RWKV Othello"),
    "sampler_options": MessageLookupByLibrary.simpleMessage("Sampler Options"),
    "sampler_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "Sampler Options (Reasoning)",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "scan_qrcode": MessageLookupByLibrary.simpleMessage("Scan QR Code"),
    "scanning_folder_for_pth": MessageLookupByLibrary.simpleMessage(
      "Scanning this folder for .pth files and RWKV .gguf files",
    ),
    "screen_orientation": MessageLookupByLibrary.simpleMessage(
      "Screen Orientation",
    ),
    "screen_rotation": MessageLookupByLibrary.simpleMessage("Screen Rotation"),
    "screen_rotation_subtitle": MessageLookupByLibrary.simpleMessage(
      "Allow portrait and landscape layouts",
    ),
    "screen_width": MessageLookupByLibrary.simpleMessage("Screen width"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "search_breadth": MessageLookupByLibrary.simpleMessage("Search Breadth"),
    "search_depth": MessageLookupByLibrary.simpleMessage("Search Depth"),
    "search_failed": MessageLookupByLibrary.simpleMessage("Search Failed"),
    "searching": MessageLookupByLibrary.simpleMessage("Searching..."),
    "see": MessageLookupByLibrary.simpleMessage("Image Q&A"),
    "select_a_model": MessageLookupByLibrary.simpleMessage("Select a Model"),
    "select_a_world_type": MessageLookupByLibrary.simpleMessage(
      "Select a See Type",
    ),
    "select_all": MessageLookupByLibrary.simpleMessage("Select All"),
    "select_from_file": MessageLookupByLibrary.simpleMessage(
      "Select Image File",
    ),
    "select_from_library": MessageLookupByLibrary.simpleMessage(
      "Select from Library",
    ),
    "select_image": MessageLookupByLibrary.simpleMessage("Select Image"),
    "select_local_pth_file_button": MessageLookupByLibrary.simpleMessage(
      "Select local model file",
    ),
    "select_model": MessageLookupByLibrary.simpleMessage("Select Model"),
    "select_new_image": MessageLookupByLibrary.simpleMessage("Select Image"),
    "select_the_decode_parameters_to_set_all_to_for_index":
        MessageLookupByLibrary.simpleMessage(
          "Please select a preset from below, or tap \'Custom\' to configure manually",
        ),
    "select_weights_or_local_pth_hint": MessageLookupByLibrary.simpleMessage(
      "Select weights from config or local model files",
    ),
    "selected_count": m59,
    "send_message_to_rwkv": MessageLookupByLibrary.simpleMessage(
      "Message RWKV",
    ),
    "server_error": MessageLookupByLibrary.simpleMessage("Server Error"),
    "session_configuration": MessageLookupByLibrary.simpleMessage(
      "Session Configuration",
    ),
    "set_all_batch_params": MessageLookupByLibrary.simpleMessage(
      "Set All Batch Params",
    ),
    "set_all_to_question_mark": MessageLookupByLibrary.simpleMessage(
      "Set all to ???",
    ),
    "set_custom_directory": MessageLookupByLibrary.simpleMessage(
      "Set custom directory",
    ),
    "set_the_value_of_grid": MessageLookupByLibrary.simpleMessage(
      "Set Grid Value",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "share": MessageLookupByLibrary.simpleMessage("Share"),
    "share_chat": MessageLookupByLibrary.simpleMessage("Share Chat"),
    "show_prefill_log_only": MessageLookupByLibrary.simpleMessage(
      "Show only Prefill log",
    ),
    "show_stack": MessageLookupByLibrary.simpleMessage("Show Thought Stack"),
    "show_translations": MessageLookupByLibrary.simpleMessage(
      "Show Translations",
    ),
    "single_thread": MessageLookupByLibrary.simpleMessage("Single-threaded"),
    "size_recommendation": MessageLookupByLibrary.simpleMessage(
      "It is recommended to choose at least a 1.5B model for better results",
    ),
    "skip_this_version": MessageLookupByLibrary.simpleMessage(
      "Skip This Version",
    ),
    "small": MessageLookupByLibrary.simpleMessage("Small (90%)"),
    "source_code": MessageLookupByLibrary.simpleMessage("Source Code"),
    "source_text": m60,
    "space_rendered": MessageLookupByLibrary.simpleMessage("Spaces rendered"),
    "space_symbol_settings": MessageLookupByLibrary.simpleMessage(
      "Space symbol",
    ),
    "space_symbol_style": MessageLookupByLibrary.simpleMessage(
      "Space symbol style",
    ),
    "space_symbols_rendered": MessageLookupByLibrary.simpleMessage(
      "Space symbols rendered",
    ),
    "speed": MessageLookupByLibrary.simpleMessage("Download Speed:"),
    "start": MessageLookupByLibrary.simpleMessage("Start"),
    "start_a_new_chat": MessageLookupByLibrary.simpleMessage(
      "Start a New Chat",
    ),
    "start_a_new_chat_by_clicking_the_button_below":
        MessageLookupByLibrary.simpleMessage(
          "Start a new chat by clicking the button below",
        ),
    "start_a_new_game": MessageLookupByLibrary.simpleMessage("Start Game"),
    "start_download_updates_": MessageLookupByLibrary.simpleMessage(
      "Start downloading updates...",
    ),
    "start_service": MessageLookupByLibrary.simpleMessage("Start Service"),
    "start_service_and_open_browser": MessageLookupByLibrary.simpleMessage(
      "Start the service and open a supported browser page.",
    ),
    "start_test": MessageLookupByLibrary.simpleMessage("Start Test"),
    "start_testing": MessageLookupByLibrary.simpleMessage("Start Testing"),
    "start_to_chat": MessageLookupByLibrary.simpleMessage("Start to chat"),
    "start_to_inference": MessageLookupByLibrary.simpleMessage(
      "Start Inference",
    ),
    "starting": MessageLookupByLibrary.simpleMessage("Starting..."),
    "state_list": MessageLookupByLibrary.simpleMessage("State List"),
    "state_panel": MessageLookupByLibrary.simpleMessage("State Panel"),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "stop": MessageLookupByLibrary.simpleMessage("Stop"),
    "stop_service": MessageLookupByLibrary.simpleMessage("Stop Service"),
    "stop_test": MessageLookupByLibrary.simpleMessage("Stop Test"),
    "stopping": MessageLookupByLibrary.simpleMessage("Stopping..."),
    "storage_permission_not_granted": MessageLookupByLibrary.simpleMessage(
      "Storage permission not granted",
    ),
    "str_downloading_info": MessageLookupByLibrary.simpleMessage(
      "Downloaded %.1f%% Speed %.1fMB/s Remain %s",
    ),
    "str_model_selection_dialog_hint": MessageLookupByLibrary.simpleMessage(
      "We recommend choosing at least the 1.5B model, 2.9B is preferable.",
    ),
    "str_please_disable_battery_opt_": MessageLookupByLibrary.simpleMessage(
      "Please disable battery optimization to allow background downloads, otherwise downloads may pause when switching to other apps",
    ),
    "str_please_select_app_mode_": MessageLookupByLibrary.simpleMessage(
      "Choose an app mode according to your familiarity with AI and LLMs.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Style"),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "sudoku_easy": MessageLookupByLibrary.simpleMessage("Easy"),
    "sudoku_hard": MessageLookupByLibrary.simpleMessage("Hard"),
    "sudoku_medium": MessageLookupByLibrary.simpleMessage("Medium"),
    "suggest": MessageLookupByLibrary.simpleMessage("Suggest"),
    "switch_to_creative_mode_for_better_exp":
        MessageLookupByLibrary.simpleMessage(
          "Switch Decode Param to \'Creative\' for better experience",
        ),
    "syncing": MessageLookupByLibrary.simpleMessage("Syncing"),
    "system_mode": MessageLookupByLibrary.simpleMessage("System Mode"),
    "system_prompt": MessageLookupByLibrary.simpleMessage("System Prompt"),
    "tag_date": MessageLookupByLibrary.simpleMessage("Date"),
    "tag_day_of_week": MessageLookupByLibrary.simpleMessage("Day of Week"),
    "tag_time": MessageLookupByLibrary.simpleMessage("Time"),
    "take_photo": MessageLookupByLibrary.simpleMessage("Take Photo"),
    "target_text": m61,
    "technical_research_group": MessageLookupByLibrary.simpleMessage(
      "Technical Research Group",
    ),
    "temperature_with_value": m62,
    "test_data": MessageLookupByLibrary.simpleMessage("Test Data"),
    "test_result": MessageLookupByLibrary.simpleMessage("Test Result"),
    "test_results": MessageLookupByLibrary.simpleMessage("Test Results"),
    "testing": MessageLookupByLibrary.simpleMessage("Testing..."),
    "text": MessageLookupByLibrary.simpleMessage("Text"),
    "text_color": MessageLookupByLibrary.simpleMessage("Text color"),
    "text_completion_mode": MessageLookupByLibrary.simpleMessage(
      "Text completion mode",
    ),
    "the_puzzle_is_not_valid": MessageLookupByLibrary.simpleMessage(
      "The Sudoku puzzle is not valid",
    ),
    "theme_classic": MessageLookupByLibrary.simpleMessage("Classic"),
    "theme_dim": MessageLookupByLibrary.simpleMessage("Dim"),
    "theme_forest": MessageLookupByLibrary.simpleMessage("Forest"),
    "theme_glacier": MessageLookupByLibrary.simpleMessage("Glacier"),
    "theme_light": MessageLookupByLibrary.simpleMessage("Light"),
    "theme_lights_out": MessageLookupByLibrary.simpleMessage("Lights out"),
    "theme_midnight": MessageLookupByLibrary.simpleMessage("Midnight"),
    "theme_paper": MessageLookupByLibrary.simpleMessage("Paper"),
    "theme_save_failed": MessageLookupByLibrary.simpleMessage(
      "Could not save the theme. Select it again to retry.",
    ),
    "theme_styles": MessageLookupByLibrary.simpleMessage("Theme"),
    "theme_styles_hint": MessageLookupByLibrary.simpleMessage(
      "Choose a design for the whole app. Set light or dark appearance in Display Settings.",
    ),
    "then_you_can_start_to_chat_with_rwkv":
        MessageLookupByLibrary.simpleMessage(
          "Then you can start to chat with RWKV",
        ),
    "think_button_mode_en": m63,
    "think_button_mode_en_long": m64,
    "think_button_mode_en_short": m65,
    "think_button_mode_fast": m66,
    "think_mode_selector_message": MessageLookupByLibrary.simpleMessage(
      "The reasoning mode affects the model\'s performance during reasoning",
    ),
    "think_mode_selector_recommendation": MessageLookupByLibrary.simpleMessage(
      "Recommended: choose at least \"Reasoning-Fast\"",
    ),
    "think_mode_selector_title": MessageLookupByLibrary.simpleMessage(
      "Please select a reasoning mode",
    ),
    "thinking": MessageLookupByLibrary.simpleMessage("Thinking..."),
    "thinking_mode_alert_footer": MessageLookupByLibrary.simpleMessage(" Mode"),
    "thinking_mode_auto": m67,
    "thinking_mode_button_auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "thinking_mode_button_en": MessageLookupByLibrary.simpleMessage("EN"),
    "thinking_mode_button_en_long": MessageLookupByLibrary.simpleMessage(
      "EN Long",
    ),
    "thinking_mode_button_en_short": MessageLookupByLibrary.simpleMessage(
      "EN Short",
    ),
    "thinking_mode_button_fast": MessageLookupByLibrary.simpleMessage("Fast"),
    "thinking_mode_button_high": MessageLookupByLibrary.simpleMessage("High"),
    "thinking_mode_button_off": MessageLookupByLibrary.simpleMessage("Silly"),
    "thinking_mode_high": m68,
    "thinking_mode_off": m69,
    "thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "Thinking Mode Template",
    ),
    "thinking_tag_preview": MessageLookupByLibrary.simpleMessage(
      "Compact Thinking Display",
    ),
    "thinking_tag_preview_subtitle": MessageLookupByLibrary.simpleMessage(
      "Show thinking content in a 5-line preview panel",
    ),
    "thinking_tag_rendering": MessageLookupByLibrary.simpleMessage(
      "Thinking Tag Rendering",
    ),
    "this_is_the_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage(
          "This is the hardest Sudoku in the world",
        ),
    "this_model_does_not_support_batch_inference":
        MessageLookupByLibrary.simpleMessage(
          "This model does not support batch inference, please select a model with the \"batch\" tag",
        ),
    "thought_result": MessageLookupByLibrary.simpleMessage("Thought Result"),
    "top_p_with_value": m70,
    "total_count": MessageLookupByLibrary.simpleMessage("Total Count"),
    "total_disk_usage": MessageLookupByLibrary.simpleMessage(
      "Storage Space Usage",
    ),
    "total_test_items": m71,
    "translate": MessageLookupByLibrary.simpleMessage("Translate"),
    "translating": MessageLookupByLibrary.simpleMessage("Translating..."),
    "translation": MessageLookupByLibrary.simpleMessage("Translation"),
    "translator_debug_info": MessageLookupByLibrary.simpleMessage(
      "Translator Debug Info",
    ),
    "tts": MessageLookupByLibrary.simpleMessage("Text-to-Speech"),
    "tts_detail": MessageLookupByLibrary.simpleMessage("Let RWKV output voice"),
    "tts_is_running_please_wait": MessageLookupByLibrary.simpleMessage(
      "TTS is running, please wait for it to finish",
    ),
    "tts_voice_source_file_panel_hint": MessageLookupByLibrary.simpleMessage(
      "Use the audio file below to generate speech",
    ),
    "tts_voice_source_file_subtitle": MessageLookupByLibrary.simpleMessage(
      "Select a WAV file for RWKV to mimic",
    ),
    "tts_voice_source_file_title": MessageLookupByLibrary.simpleMessage(
      "Audio file",
    ),
    "tts_voice_source_my_voice_subtitle": MessageLookupByLibrary.simpleMessage(
      "Record my voice so RWKV can mimic it",
    ),
    "tts_voice_source_my_voice_title": MessageLookupByLibrary.simpleMessage(
      "My voice",
    ),
    "tts_voice_source_preset_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choose from RWKV\'s built-in preset voices",
    ),
    "tts_voice_source_preset_title": MessageLookupByLibrary.simpleMessage(
      "Preset voice",
    ),
    "tts_voice_source_sheet_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choose how you want to provide a voice sample",
    ),
    "tts_voice_source_sheet_title": MessageLookupByLibrary.simpleMessage(
      "Choose a voice for RWKV to mimic",
    ),
    "turn_transfer": MessageLookupByLibrary.simpleMessage("Turn transfer"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "ui_font_setting": MessageLookupByLibrary.simpleMessage("UI Font Setting"),
    "ultra_large": MessageLookupByLibrary.simpleMessage("Ultra Large (140%)"),
    "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unzipping": MessageLookupByLibrary.simpleMessage("Unzipping"),
    "update_now": MessageLookupByLibrary.simpleMessage("Update now"),
    "updated_at": MessageLookupByLibrary.simpleMessage("Updated at"),
    "use_default_line_height": MessageLookupByLibrary.simpleMessage(
      "Use Default Line Height",
    ),
    "use_it_now": MessageLookupByLibrary.simpleMessage("Use it now"),
    "user": MessageLookupByLibrary.simpleMessage("User:"),
    "user_message_actions_panel_empty": MessageLookupByLibrary.simpleMessage(
      "No actions are available for this message",
    ),
    "user_message_actions_panel_switch_branch_subtitle":
        MessageLookupByLibrary.simpleMessage(
          "Switch adjacent branches with previous / next",
        ),
    "user_message_actions_panel_switch_branch_title":
        MessageLookupByLibrary.simpleMessage("Switch Branch"),
    "user_message_actions_panel_title": MessageLookupByLibrary.simpleMessage(
      "Message Actions",
    ),
    "user_message_branch_switched": MessageLookupByLibrary.simpleMessage(
      "Branch switched",
    ),
    "using_custom_directory": MessageLookupByLibrary.simpleMessage(
      "Using custom directory",
    ),
    "using_default_directory": MessageLookupByLibrary.simpleMessage(
      "Using default directory",
    ),
    "value_must_be_between_0_and_9": MessageLookupByLibrary.simpleMessage(
      "Value must be between 0 and 9",
    ),
    "very_small": MessageLookupByLibrary.simpleMessage("Very Small (80%)"),
    "visual_understanding_and_ocr": MessageLookupByLibrary.simpleMessage(
      "Visual Understanding & OCR",
    ),
    "voice_cloning": MessageLookupByLibrary.simpleMessage("Voice Cloning"),
    "we_support_npu_socs": MessageLookupByLibrary.simpleMessage(
      "We currently support NPU on the following SoC chips:",
    ),
    "web_demo_backend_local_albatross": MessageLookupByLibrary.simpleMessage(
      "Local Albatross",
    ),
    "web_demo_backend_local_rwkv_mobile": MessageLookupByLibrary.simpleMessage(
      "Local RWKV Mobile",
    ),
    "web_demo_backend_official_cloud": m72,
    "web_demo_cloud": MessageLookupByLibrary.simpleMessage("Cloud"),
    "web_demo_concurrency": MessageLookupByLibrary.simpleMessage("Concurrency"),
    "web_demo_continue_editing": MessageLookupByLibrary.simpleMessage(
      "Continue editing",
    ),
    "web_demo_copy_result": MessageLookupByLibrary.simpleMessage("Copy result"),
    "web_demo_count_penalty": MessageLookupByLibrary.simpleMessage(
      "Count Penalty",
    ),
    "web_demo_custom_prompt": MessageLookupByLibrary.simpleMessage(
      "Custom prompt",
    ),
    "web_demo_empty_description": MessageLookupByLibrary.simpleMessage(
      "No generated pages yet.",
    ),
    "web_demo_empty_title": MessageLookupByLibrary.simpleMessage(
      "Generate an HTML grid to compare candidates.",
    ),
    "web_demo_endpoint_key_missing": MessageLookupByLibrary.simpleMessage(
      "Official Web Demo endpoint key is not configured",
    ),
    "web_demo_failed": m73,
    "web_demo_failed_to_open_html": MessageLookupByLibrary.simpleMessage(
      "Failed to open HTML",
    ),
    "web_demo_generate_html_grid": MessageLookupByLibrary.simpleMessage(
      "Generate HTML Grid",
    ),
    "web_demo_html_attached": MessageLookupByLibrary.simpleMessage(
      "Selected HTML is attached to the next request.",
    ),
    "web_demo_html_context_ready": MessageLookupByLibrary.simpleMessage(
      "HTML context ready",
    ),
    "web_demo_html_saved": MessageLookupByLibrary.simpleMessage("HTML saved"),
    "web_demo_inline_preview_unavailable": MessageLookupByLibrary.simpleMessage(
      "Inline preview is unavailable on this platform.",
    ),
    "web_demo_max_tokens": MessageLookupByLibrary.simpleMessage("Max Tokens"),
    "web_demo_no_html_found": MessageLookupByLibrary.simpleMessage(
      "No HTML found",
    ),
    "web_demo_no_key": MessageLookupByLibrary.simpleMessage("No key"),
    "web_demo_no_source_to_copy": MessageLookupByLibrary.simpleMessage(
      "No source to copy",
    ),
    "web_demo_open_in_browser": MessageLookupByLibrary.simpleMessage(
      "Open in browser",
    ),
    "web_demo_pages_status": m74,
    "web_demo_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "Penalty Decay",
    ),
    "web_demo_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "Presence Penalty",
    ),
    "web_demo_preset_animation": MessageLookupByLibrary.simpleMessage(
      "3D animation of cars in forest with animals",
    ),
    "web_demo_preset_dashboard": MessageLookupByLibrary.simpleMessage(
      "SaaS dashboard",
    ),
    "web_demo_preset_product": MessageLookupByLibrary.simpleMessage(
      "Product page",
    ),
    "web_demo_preview_scale_percent": MessageLookupByLibrary.simpleMessage(
      "Preview Scale %",
    ),
    "web_demo_preview_scroll_seconds": MessageLookupByLibrary.simpleMessage(
      "Preview Scroll Seconds",
    ),
    "web_demo_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "Describe the web page to generate...",
    ),
    "web_demo_response_missing_content": MessageLookupByLibrary.simpleMessage(
      "RWKV Lightning response did not include content",
    ),
    "web_demo_result_copied": MessageLookupByLibrary.simpleMessage(
      "Result copied",
    ),
    "web_demo_result_label": m75,
    "web_demo_save_html": MessageLookupByLibrary.simpleMessage("Save HTML"),
    "web_demo_source_title": m76,
    "web_demo_status_complete": MessageLookupByLibrary.simpleMessage(
      "Complete",
    ),
    "web_demo_status_live": MessageLookupByLibrary.simpleMessage("Live"),
    "web_demo_status_parsing": MessageLookupByLibrary.simpleMessage("Parsing"),
    "web_demo_status_waiting": MessageLookupByLibrary.simpleMessage("Waiting"),
    "web_demo_temperature": MessageLookupByLibrary.simpleMessage("Temperature"),
    "web_demo_tokens_and_bytes": m77,
    "web_demo_top_p": MessageLookupByLibrary.simpleMessage("Top P"),
    "web_demo_view_source": MessageLookupByLibrary.simpleMessage("View source"),
    "web_demo_waiting_for_first_tokens": MessageLookupByLibrary.simpleMessage(
      "Waiting for first tokens...",
    ),
    "web_demo_waiting_for_html_document": MessageLookupByLibrary.simpleMessage(
      "Waiting for HTML document",
    ),
    "web_search": MessageLookupByLibrary.simpleMessage("Web Search"),
    "web_search_allowance_notice": MessageLookupByLibrary.simpleMessage(
      "Free allowances can change. Your provider account and official pricing determine limits and any charges after the allowance.",
    ),
    "web_search_anysearch_notice": MessageLookupByLibrary.simpleMessage(
      "No API key is required. Anonymous free quota is shared by IP address. Allowances and rate limits are controlled by AnySearch.",
    ),
    "web_search_balance": MessageLookupByLibrary.simpleMessage(
      "The provider account has insufficient balance or credits. Check your balance on the provider platform before retrying.",
    ),
    "web_search_brave_allowance": MessageLookupByLibrary.simpleMessage(
      "Recurring free allowance: \$5 in credits/month. Search is priced at \$5 per 1,000 requests.",
    ),
    "web_search_browser": MessageLookupByLibrary.simpleMessage(
      "Browser search",
    ),
    "web_search_browser_notice": MessageLookupByLibrary.simpleMessage(
      "No API key is needed for the desktop browser search. If the browser is not ready, try again shortly.",
    ),
    "web_search_deepseek_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. Sign in to the DeepSeek platform, then create and copy a personal key on the API keys page.\n2. Check your account balance and search access.\n3. Paste the key here and press Verify and enable. Search turns on after successful verification.",
    ),
    "web_search_exa_allowance": MessageLookupByLibrary.simpleMessage(
      "Recurring free allowance: \$10 in credits/month, plus a \$10 onboarding bonus. Usage depends on search and content options.",
    ),
    "web_search_firecrawl_allowance": MessageLookupByLibrary.simpleMessage(
      "Free plan: 1,000 credits/month, up to 500 searches without page scraping. Provider rate limits apply.",
    ),
    "web_search_generic_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. Open Get a personal key and sign in or create your own provider account.\n2. Create an API key and check search access and free allowance.\n3. Paste the key here and press Verify and enable. Search turns on after successful verification.",
    ),
    "web_search_get_key": MessageLookupByLibrary.simpleMessage(
      "Get a personal key",
    ),
    "web_search_invalid_query": MessageLookupByLibrary.simpleMessage(
      "The search query is empty or exceeds the provider limit. Shorten the message and try again.",
    ),
    "web_search_invalid_response": MessageLookupByLibrary.simpleMessage(
      "The provider returned an unsupported response.",
    ),
    "web_search_key_auto_apply": MessageLookupByLibrary.simpleMessage(
      "Paste your personal key without the Bearer prefix, then choose Verify and enable.",
    ),
    "web_search_key_configured": MessageLookupByLibrary.simpleMessage(
      "Key configured",
    ),
    "web_search_key_help_title": MessageLookupByLibrary.simpleMessage(
      "Get and set up your key",
    ),
    "web_search_link_failed": MessageLookupByLibrary.simpleMessage(
      "Could not open the official page. Please try again later.",
    ),
    "web_search_missing_key": MessageLookupByLibrary.simpleMessage(
      "Enter your personal API key, then verify and enable this service.",
    ),
    "web_search_no_results": MessageLookupByLibrary.simpleMessage(
      "No search results. The model will answer without web references.",
    ),
    "web_search_official_docs": MessageLookupByLibrary.simpleMessage(
      "Official guide",
    ),
    "web_search_optional_key_notice": MessageLookupByLibrary.simpleMessage(
      "No key is needed for anonymous Firecrawl search, which has lower provider rate limits. An optional personal key uses your account allowance.",
    ),
    "web_search_own_key_notice": MessageLookupByLibrary.simpleMessage(
      "Use a key from your own account. Its quota and charges belong to that account. RWKV Chat does not provide a shared key.",
    ),
    "web_search_pricing": MessageLookupByLibrary.simpleMessage(
      "Free allowance and pricing",
    ),
    "web_search_privacy_notice": MessageLookupByLibrary.simpleMessage(
      "When enabled, a search query derived from your current message is sent to the selected provider. Earlier messages are not sent. RWKV generates the answer locally. Provider charges may apply.",
    ),
    "web_search_provider": MessageLookupByLibrary.simpleMessage(
      "Search provider",
    ),
    "web_search_quota": MessageLookupByLibrary.simpleMessage(
      "The account search quota is exhausted. Check your provider allowance and retry when it is available.",
    ),
    "web_search_rate_limit": MessageLookupByLibrary.simpleMessage(
      "Requests are too frequent or a provider limit was reached. Wait before retrying and check your account allowance.",
    ),
    "web_search_report_copy_all": MessageLookupByLibrary.simpleMessage(
      "Copy all four sections",
    ),
    "web_search_report_details_action": MessageLookupByLibrary.simpleMessage(
      "Details",
    ),
    "web_search_report_error": MessageLookupByLibrary.simpleMessage(
      "Search error",
    ),
    "web_search_report_full_response": MessageLookupByLibrary.simpleMessage(
      "Full response",
    ),
    "web_search_report_injected_prompt": MessageLookupByLibrary.simpleMessage(
      "Injected user message (one part of the model input)",
    ),
    "web_search_report_input": MessageLookupByLibrary.simpleMessage(
      "3. Final model input",
    ),
    "web_search_report_input_missing": MessageLookupByLibrary.simpleMessage(
      "Complete engine input was not recorded for this reply. A saved injected user message, when available, is only part of the input.",
    ),
    "web_search_report_input_note": MessageLookupByLibrary.simpleMessage(
      "Actual message text sent to the model, in send order.",
    ),
    "web_search_report_model_batch": m78,
    "web_search_report_model_call": m79,
    "web_search_report_native_note": MessageLookupByLibrary.simpleMessage(
      "Native chat-template serialization and tokenizer input are not captured.",
    ),
    "web_search_report_output": MessageLookupByLibrary.simpleMessage(
      "4. Model output",
    ),
    "web_search_report_output_complete": MessageLookupByLibrary.simpleMessage(
      "Generation finished.",
    ),
    "web_search_report_output_empty": MessageLookupByLibrary.simpleMessage(
      "Model output is empty.",
    ),
    "web_search_report_output_generating": MessageLookupByLibrary.simpleMessage(
      "Generating; the output below is still changing.",
    ),
    "web_search_report_output_paused": MessageLookupByLibrary.simpleMessage(
      "Stopped or paused; output may be incomplete.",
    ),
    "web_search_report_output_unavailable":
        MessageLookupByLibrary.simpleMessage(
          "The associated reply is unavailable; model output cannot be read.",
        ),
    "web_search_report_query": MessageLookupByLibrary.simpleMessage(
      "Search query",
    ),
    "web_search_report_request": MessageLookupByLibrary.simpleMessage(
      "1. Search request",
    ),
    "web_search_report_request_details": MessageLookupByLibrary.simpleMessage(
      "Request details",
    ),
    "web_search_report_request_missing": MessageLookupByLibrary.simpleMessage(
      "No request snapshot was recorded for this reply.",
    ),
    "web_search_report_response_missing": MessageLookupByLibrary.simpleMessage(
      "No complete API response was recorded for this search. Saved references are shown when available.",
    ),
    "web_search_report_results": MessageLookupByLibrary.simpleMessage(
      "2. Search results",
    ),
    "web_search_report_title": MessageLookupByLibrary.simpleMessage(
      "Search details",
    ),
    "web_search_report_user_query": MessageLookupByLibrary.simpleMessage(
      "User message",
    ),
    "web_search_searchapi_allowance": MessageLookupByLibrary.simpleMessage(
      "Signup trial: 100 free requests. This is a finite trial, not a monthly allowance.",
    ),
    "web_search_serpapi_allowance": MessageLookupByLibrary.simpleMessage(
      "Recurring free allowance: 250 searches/month. Account rate limits also apply.",
    ),
    "web_search_serper_allowance": MessageLookupByLibrary.simpleMessage(
      "Signup trial: 2,500 free queries. This is a finite trial, not a monthly allowance.",
    ),
    "web_search_session_key_notice": MessageLookupByLibrary.simpleMessage(
      "Keys are kept only while RWKV Chat is running. They are not saved to disk or the system keychain. Enter them again after restarting.",
    ),
    "web_search_settings": MessageLookupByLibrary.simpleMessage(
      "Search settings",
    ),
    "web_search_tavily_allowance": MessageLookupByLibrary.simpleMessage(
      "Recurring free allowance: 1,000 credits/month. Basic search uses 1 credit per request.",
    ),
    "web_search_template": MessageLookupByLibrary.simpleMessage(
      "Web Search Template",
    ),
    "web_search_timeout": MessageLookupByLibrary.simpleMessage(
      "Search timed out. Try again.",
    ),
    "web_search_unauthorized": MessageLookupByLibrary.simpleMessage(
      "The key is invalid, expired, revoked, or lacks access. Update your key or check your account permissions.",
    ),
    "web_search_unavailable": MessageLookupByLibrary.simpleMessage(
      "Search is unavailable. Check your connection and try again.",
    ),
    "web_search_validate_enable": MessageLookupByLibrary.simpleMessage(
      "Verify and enable",
    ),
    "web_search_validating": MessageLookupByLibrary.simpleMessage(
      "Verifying connection…",
    ),
    "web_search_validation_notice": MessageLookupByLibrary.simpleMessage(
      "This sends the test query “RWKV” to this service and may use one search request. Search is enabled after successful verification.",
    ),
    "web_search_validation_success": MessageLookupByLibrary.simpleMessage(
      "Connection verified.",
    ),
    "web_search_zhihu_global": MessageLookupByLibrary.simpleMessage(
      "Zhihu · Web",
    ),
    "web_search_zhihu_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. Sign in to the Zhihu data platform, then generate and copy an Access Secret in your profile.\n2. Check access and quota for the selected search service.\n3. Paste the key here and press Verify and enable. Search turns on after successful verification.",
    ),
    "web_search_zhihu_site": MessageLookupByLibrary.simpleMessage(
      "Zhihu · Site",
    ),
    "web_search_zhihu_site_description": MessageLookupByLibrary.simpleMessage(
      "Within Zhihu: community questions, answers and articles.",
    ),
    "web_search_zhihu_web_description": MessageLookupByLibrary.simpleMessage(
      "Across websites: official pages, news and other web sources.",
    ),
    "websocket_service_port": m80,
    "weights_mangement": MessageLookupByLibrary.simpleMessage(
      "Weight File Management",
    ),
    "weights_saving_directory": MessageLookupByLibrary.simpleMessage(
      "Weights Saving Directory",
    ),
    "welcome_to_rwkv_chat": MessageLookupByLibrary.simpleMessage(
      "Welcome to RWKV Chat",
    ),
    "welcome_to_use_rwkv": MessageLookupByLibrary.simpleMessage(
      "Welcome to RWKV",
    ),
    "what_is_pth_file_message": MessageLookupByLibrary.simpleMessage(
      "Local model files are weight files loaded directly from the local file system, without downloading from a server.\n\nRWKV Chat supports local .pth files and RWKV GGUF files. GGUF files from other model families are not listed as loadable models.",
    ),
    "what_is_pth_file_title": MessageLookupByLibrary.simpleMessage(
      "What are local model files?",
    ),
    "white": MessageLookupByLibrary.simpleMessage("White"),
    "white_score": MessageLookupByLibrary.simpleMessage("White Score"),
    "white_wins": MessageLookupByLibrary.simpleMessage("White Wins!"),
    "window_id": m81,
    "windows_architecture_mismatch_dialog_message": m82,
    "windows_architecture_mismatch_dialog_title":
        MessageLookupByLibrary.simpleMessage("Architecture Mismatch"),
    "windows_architecture_mismatch_warning": m83,
    "workspace_create": MessageLookupByLibrary.simpleMessage(
      "Create & explore",
    ),
    "workspace_data": MessageLookupByLibrary.simpleMessage("Data & storage"),
    "workspace_tools": MessageLookupByLibrary.simpleMessage("Tools"),
    "world": MessageLookupByLibrary.simpleMessage("See"),
    "x_message_selected": MessageLookupByLibrary.simpleMessage("%d Selected"),
    "x_pages_found": MessageLookupByLibrary.simpleMessage("%d sources"),
    "x_tabs": m84,
    "you_are_now_using": m85,
    "you_can_now_start_to_chat_with_rwkv": MessageLookupByLibrary.simpleMessage(
      "You can now start chatting with RWKV",
    ),
    "you_can_record_your_voice_and_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage(
          "You can record your voice and let RWKV imitate it.",
        ),
    "you_can_select_a_role_to_chat": MessageLookupByLibrary.simpleMessage(
      "You can select a role to chat with",
    ),
    "your_device": MessageLookupByLibrary.simpleMessage("Your device: "),
    "your_voice_is_empty": MessageLookupByLibrary.simpleMessage(
      "Your voice data is empty, please check your microphone",
    ),
    "your_voice_is_too_short": MessageLookupByLibrary.simpleMessage(
      "Your voice is too short. Please hold the button longer to capture your voice.",
    ),
    "zh_to_en": MessageLookupByLibrary.simpleMessage("ZH->EN"),
  };
}
