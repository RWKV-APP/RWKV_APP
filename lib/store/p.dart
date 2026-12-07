// Dart imports:
import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:ffi' as ffi;
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:math';
import 'dart:ui' as ui;

// Flutter imports:
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:archive/archive_io.dart';
import 'package:audioplayers/audioplayers.dart' as ap;
import 'package:collection/collection.dart';
import 'package:crypto/crypto.dart' as crypto;
import 'package:desktop_drop/desktop_drop.dart' as desktop_drop;
import 'package:detect_proxy_setting/detect_proxy_setting.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:disable_battery_optimization/disable_battery_optimization.dart';
import 'package:file_picker/file_picker.dart' as file_picker;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_roleplay/models/model_info.dart';
import 'package:flutter_roleplay/services/role_play_manage.dart';
import 'package:gaimon/gaimon.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart' as http_io;
import 'package:image_picker/image_picker.dart';
import 'package:local_web_search/local_web_search.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';
import 'package:mp_audio_stream/mp_audio_stream.dart' as mp_audio_stream;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart' as ar;
import 'package:rwkv_downloader/downloader.dart';
import 'package:rwkv_mobile_flutter/from_rwkv.dart' as from_rwkv;
import 'package:rwkv_mobile_flutter/rwkv.dart';
import 'package:rwkv_mobile_flutter/to_rwkv.dart' as to_rwkv;
import 'package:rxdart/rxdart.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shelf/shelf.dart' as shelf;
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_web_socket/shelf_web_socket.dart' as shelf_ws;
import 'package:syntax_highlight/syntax_highlight.dart';
import 'package:system_info2/system_info2.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:web_socket_channel/web_socket_channel.dart' as ws_channel;

// Project imports:
import 'package:zone/args.dart';
import 'package:zone/config.dart';
import 'package:zone/db/db.dart' as db;
import 'package:zone/db/db.dart';
import 'package:zone/db/journal_db.dart';
import 'package:zone/db/session_db.dart';
import 'package:zone/func/albatross_protocol.dart';
import 'package:zone/func/agent_local_file_host.dart';
import 'package:zone/func/agent_local_file_intent.dart';
import 'package:zone/func/agent_runtime.dart';
import 'package:zone/func/agent_sandbox.dart';
import 'package:zone/func/agent_sandboxed_lua.dart';
import 'package:zone/func/build_chat_history.dart';
import 'package:zone/func/calculate_total_size_of_dir.dart';
import 'package:zone/func/check_model_selection.dart';
import 'package:zone/func/collection_utils.dart';
import 'package:zone/func/conversation_subtitle.dart';
import 'package:zone/func/debug_trace.dart';
import 'package:zone/func/extensions/num.dart';
import 'package:zone/func/from_assets_to_temp.dart';
import 'package:zone/func/get_batch_info.dart';
import 'package:zone/func/generation_response.dart';
import 'package:zone/func/g1h_agent_protocol.dart';
import 'package:zone/func/is_chinese.dart';
import 'package:zone/func/journal/chat_space_slots.dart';
import 'package:zone/func/journal/journal_export.dart';
import 'package:zone/func/journal/journal_service.dart';
import 'package:zone/func/journal/journal_snapshot.dart';
import 'package:zone/func/journal/logi_template.dart';
import 'package:zone/func/journal/model_hash.dart';
import 'package:zone/func/journal/praise_compose.dart';
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/interp/interp_library.dart';
import 'package:zone/func/session/evaluated_prompt.dart';
import 'package:zone/func/session/rwkv_vocab.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/func/session/token_probe_native.dart';
import 'package:zone/func/json_cast.dart';
import 'package:zone/func/local_chat_model_filter.dart';
import 'package:zone/func/local_model_discovery.dart';
import 'package:zone/func/model_generation_catalog.dart';
import 'package:zone/func/weight_import.dart';
import 'package:zone/widgets/force_import_model_dialog.dart';
import 'package:zone/widgets/journal/journal_sheets.dart';
import 'package:zone/widgets/interp/interp_artifacts_page.dart';
import 'package:zone/widgets/interp/interp_ui.dart';
import 'package:zone/widgets/interp/sae_feature_sheet.dart';
import 'package:zone/widgets/session/session_export_sheet.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';
import 'package:zone/func/open_folder.dart';
import 'package:zone/func/paused_reply_guidance.dart';
import 'package:zone/func/random_utils.dart';
import 'package:zone/func/rate_limit.dart';
import 'package:zone/func/save_asset_to_file.dart';
import 'package:zone/func/sensitive_filter.dart';
import 'package:zone/func/show_image_selector.dart';
import 'package:zone/func/string_utils.dart';
import 'package:zone/func/sudoku.dart' as func_sudoku;
import 'package:zone/func/thinking_prefix.dart';
import 'package:zone/func/transfer_all_files_in_dir.dart';
import 'package:zone/func/unzip.dart';
import 'package:zone/func/vision_system_prompt.dart';
import 'package:zone/func/web_demo.dart';
import 'package:zone/func/web_demo_cloud.dart';
import 'package:zone/func/web_search_prompt.dart';
import 'package:zone/func/web_search_api.dart';
import 'package:zone/func/web_search_model_input.dart';
import 'package:zone/func/web_search_report.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/io.dart';
import 'package:zone/model/iterum_palette.dart';
import 'package:zone/model/app_style.dart';
import 'package:zone/model/app_theme.dart' as app_theme;
import 'package:zone/model/agent.dart';
import 'package:zone/model/agent_case.dart';
import 'package:zone/model/agent_evaluation.dart';
import 'package:zone/model/argument.dart';
import 'package:zone/model/backend_state.dart';
import 'package:zone/model/backend_status.dart';
import 'package:zone/model/bbox.dart';
import 'package:zone/model/browser_tab.dart';
import 'package:zone/model/browser_window.dart';
import 'package:zone/model/cell_type.dart';
import 'package:zone/model/content_type.dart';
import 'package:zone/model/cot_display_state.dart';
import 'package:zone/model/decode_param_type.dart';
import 'package:zone/model/demo_type.dart';
import 'package:zone/model/file_download_source.dart';
import 'package:zone/model/file_info.dart';
import 'package:zone/model/folder.dart';
import 'package:zone/model/font_info.dart';
import 'package:zone/model/group_info.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/model/session.dart';
import 'package:zone/model/lambada_test_item.dart';
import 'package:zone/model/language.dart';
import 'package:zone/model/local_file.dart';
import 'package:zone/model/log_item.dart';
import 'package:zone/model/message.dart';
import 'package:zone/model/message_type.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/prompt_template.dart';
import 'package:zone/model/ref_info.dart';
import 'package:zone/model/reference.dart';
import 'package:zone/model/response_style.dart';
import 'package:zone/model/sampler_and_penalty_param.dart';
import 'package:zone/model/serve_mode.dart';
import 'package:zone/model/state_log.dart';
import 'package:zone/model/thinking_mode.dart' as thinking_mode;
import 'package:zone/model/tts_instruction.dart';
import 'package:zone/model/user_type.dart';
import 'package:zone/model/version_info.dart';
import 'package:zone/model/web_search_trace.dart';
import 'package:zone/model/web_search_mode.dart';
import 'package:zone/model/web_search_provider.dart';
import 'package:zone/model/world_type.dart';
import 'package:zone/router/method.dart';
import 'package:zone/router/page_key.dart';
import 'package:zone/router/router.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/batch_settings_panel.dart';
import 'package:zone/widgets/chat/response_style_panel.dart';
import 'package:zone/widgets/chat/web_search_settings_panel.dart';
import 'package:zone/widgets/chat/web_search_provider_sheet.dart';
import 'package:zone/widgets/model_selector.dart';
import 'package:zone/widgets/role_play_item.dart';
import 'package:zone/widgets/talk/tts_voice_source_panels.dart';
import 'package:zone/widgets/theme_selector.dart';
import 'package:zone/widgets/tts_group_item.dart';
import 'package:zone/widgets/version_info_panel.dart';

part "adapter.dart";
part "agent.dart";
part "albatross_runtime.dart";
part "ask_question.dart";
part "app.dart";
part "backend.dart";
part "chat.dart";
part "chat_batch.dart";
part "chat_debug_repro.dart";
part "chat_generation_completion.dart";
part "chat_history.dart";
part "chat_input_send.dart";
part "chat_lifecycle.dart";
part "chat_local_agent.dart";
part "chat_message_actions.dart";
part "chat_pause.dart";
part "chat_received_tokens.dart";
part "chat_response_style.dart";
part "chat_sensitive.dart";
part "chat_stream_events.dart";
part "chat_token_count.dart";
part "chat_web_search.dart";
part "conversation.dart";
part "data_export.dart";
part "device.dart";
part "dump.dart";
part "remote.dart";
part "guard.dart";
part "interp.dart";
part "journal.dart";
part "session.dart";
part "lambada.dart";
part "msg.dart";
part "networking.dart";
part "othello.dart";
part "preference.dart";
part "rwkv.dart";
part "rwkv_auto_load.dart";
part "rwkv_backend.dart";
part "rwkv_context.dart";
part "rwkv_debug.dart";
part "rwkv_generation.dart";
part "rwkv_model.dart";
part "rwkv_params.dart";
part "see.dart";
part "state.dart";
part "sudoku.dart";
part "suggestion.dart";
part "talk.dart";
part "translator.dart";
part "ocr.dart";
part "md_render.dart";
part "font.dart";
part "ui.dart";
part "pth.dart";
part "api_server.dart";
part "multi_question.dart";
part "benchmark.dart";
part "telemetry.dart";
part "web_demo.dart";

abstract class P {
  static final adapter = _Adapter();
  static final agent = _Agent();
  static final albatrossRuntime = _AlbatrossRuntime();
  static final askQuestion = _AskQuestion();
  static final app = _App();
  static final backend = _Backend();
  static final chat = _Chat();
  static final conversation = _Conversation();
  static final dataExport = _DataExport();
  static final device = _Device();
  static final dump = _Dump();
  static final remote = _Remote();
  static final pth = _Pth();
  static final guard = _Guard();
  static final interp = _Interp();
  static final journal = _Journal();
  static final session = _Session();
  static final lambada = _Lambada();
  static final msg = _Msg();
  static final othello = _Othello();
  static final preference = _Preference();
  static final rwkvBackend = _RWKVBackend();
  static final rwkvAutoLoad = _RWKVAutoLoad();
  static final rwkvBridge = _RWKVBridge();
  static final rwkvContext = _RWKVContext();
  static final rwkvDebug = _RWKVDebug();
  static final rwkvGeneration = _RWKVGeneration();
  static final rwkvModel = _RWKVModel();
  static final rwkvParams = _RWKVParams();
  static final sudoku = _Sudoku();
  static final suggestion = _Suggestion();
  static final translator = _Translator();
  static final talk = _Talk();
  static final see = _See();
  static final ocr = _Ocr();
  static final mdRender = _MDRender();
  static final font = _Font();
  static final ui = _UI();
  static final apiServer = _ApiServer();
  static final multiQuestion = _MultiQuestion();
  static final benchmark = _Benchmark();
  static final telemetry = _Telemetry();
  static final webDemo = _WebDemo();
  static bool _postFirstFrameInitStarted = false;

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    try {
      await preference._init();
    } catch (e) {
      qqe('Error initializing preference: $e');
    }

    // TODO: 这里的顺序务必调整一下 app 的值 preference 需要用到
    try {
      await app._init();
    } catch (e) {
      qqe('Error initializing app: $e');
    }

    await _foregroundInit();
  }

  static Future<void> _foregroundInit() async {
    await Future.wait([
      _safeInit(() => askQuestion._init(), mark: "askQuestion"),
      _safeInit(() => albatrossRuntime._init(), mark: "albatrossRuntime"),
      _safeInit(() => rwkvBridge._init(), mark: "rwkvBridge"),
      _safeInit(() => rwkvAutoLoad._init(), mark: "rwkvAutoLoad"),
      _safeInit(() => chat._init(), mark: "chat"),
      _safeInit(() => othello._init(), mark: "othello"),
      _safeInit(() => remote._init(), mark: "fileManager"),
      _safeInit(() => device._init(), mark: "device"),
      _safeInit(() => adapter._init(), mark: "adapter"),
      _safeInit(() => see._init(), mark: "see"),
      _safeInit(() => conversation._init(), mark: "conversation"),
      _safeInit(() => journal._init(), mark: "journal"),
      _safeInit(() => session._init(), mark: "session"),
      _safeInit(() => interp._init(), mark: "interp"),
      _safeInit(() => talk._init(), mark: "talk"),
      _safeInit(() => guard._init(), mark: "guard"),
      _safeInit(() => sudoku._init(), mark: "sudoku"),
      _safeInit(() => suggestion._init(), mark: "suggestion"),
      _safeInit(() => dump._init(), mark: "dump"),
      _safeInit(() => msg._init(), mark: "msg"),
      _safeInit(() => backend._init(), mark: "backend"),
      _safeInit(() => translator._init(), mark: "translator"),
      _safeInit(() => ocr._init(), mark: "ocr"),
      _safeInit(() => font._init(), mark: "font"),
      _safeInit(() => ui._init(), mark: "ui"),
      _safeInit(() => pth._init(), mark: "pth"),
      _safeInit(() => apiServer._init(), mark: "apiServer"),
    ]);
  }

  static Future<void> postFirstFrameInit() async {
    if (_postFirstFrameInitStarted) return;
    _postFirstFrameInitStarted = true;
    await Future.wait([
      _safeInit(() => lambada._init(), mark: "lambada"),
      _safeInit(() => mdRender._init(), mark: "mdRender"),
      _safeInit(() => suggestion.loadSuggestions(), mark: "suggestionLoad"),
      _safeInit(() => remote.sync(), mark: "remoteSync"),
      _safeInit(() => telemetry._init(), mark: "telemetry"),
      _safeInit(() => benchmark._init(), mark: "benchmark"),
      _safeInit(() => agent._init(), mark: "agent"),
      _safeInit(() => webDemo._init(), mark: "webDemo"),
    ]);
  }

  static Future<void> _safeInit(Future<void> Function() initFunc, {String? mark}) async {
    final name = mark;
    bool isCompleted = false;
    bool hasWarned = false;

    const check = 2000;
    const timeout = 4000;

    unawaited(() async {
      await check.msLater;
      if (!isCompleted && !hasWarned) {
        hasWarned = true;
        qqe('Warning: $name initialization is taking longer than ${check}ms');
      }
    }());

    try {
      await initFunc().timeout(const Duration(milliseconds: timeout));
      isCompleted = true;
    } on TimeoutException {
      qqe('Error: $name initialization timed out after ${timeout}ms');
      Sentry.captureException(TimeoutException('Initialization timed out after ${timeout}ms'), stackTrace: StackTrace.current);
    } catch (e) {
      isCompleted = true;
      qqe('Error initializing $name: $e');
      Sentry.captureException(e, stackTrace: StackTrace.current);
    }
  }
}
