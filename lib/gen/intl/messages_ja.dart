// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ja locale. All the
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
  String get localeName => 'ja';

  static String m0(completed, total, passed, failed, invalid) =>
      "完了 ${completed}/${total} · 合格 ${passed} · 失敗 ${failed} · 無効 ${invalid}";

  static String m1(current, total, name) => "実行中 ${current}/${total} · ${name}";

  static String m2(tools) => "ツール: ${tools}";

  static String m3(turn, title) => "ターン ${turn} · ${title}";

  static String m4(dlls) =>
      "不足しているランタイム DLL: ${dlls}\n完全な Albatross bundle を使用し、lib フォルダを実行ファイルと同じディレクトリに置いてください";

  static String m5(error) => "エラー: ${error}";

  static String m6(error) => "API サーバーの起動に失敗しました: ${error}";

  static String m7(port) => "ポート ${port} で API サーバーを起動しました";

  static String m8(count) => "並列 × ${count}";

  static String m9(count) => "各推論で${count}件のメッセージが生成されます";

  static String m10(count) => "各推論で ${count} 件の結果を生成";

  static String m11(count) => "並列推論：${count} 件の出力";

  static String m12(index) => "${index}番目の出力を選択しました";

  static String m13(batch) => "Batch ${batch}";

  static String m14(first, last, count) => "Batch ${first}-${last}（${count} 回）";

  static String m15(batch) => "Batch ${batch}";

  static String m16(count) => "Batch ${count} まで対応";

  static String m17(batch, current, total) =>
      "Batch ${batch} · ${current}/${total}";

  static String m18(current, total, speed) =>
      "${current}/${total} · ${speed} t/s";

  static String m19(speed) => "Decode ピーク: ${speed} t/s";

  static String m20(progress, speed) => "${progress}% · ${speed} t/s";

  static String m21(prefillSpeed, decodeSpeed) =>
      "Prefill ${prefillSpeed} t/s · Decode ${decodeSpeed} t/s";

  static String m22(current, total, phase) => "${current}/${total} · ${phase}";

  static String m23(demoName) => "${demoName}へようこそ";

  static String m24(maxLength) => "会話名は${maxLength}文字を超えることはできません";

  static String m25(length) => "ctx ${length}";

  static String m26(modelName) => "現在のモデル: ${modelName}";

  static String m27(current, total) => "現在の進捗: ${current}/${total}";

  static String m28(current, total) => "現在のテスト項目 (${current}/${total})";

  static String m29(count) => "${count} 件の会話を削除してもよろしいですか？";

  static String m30(path) => "メッセージ履歴は以下のフォルダに保存されます:\n ${path}";

  static String m31(error) => "ファイルの削除に失敗しました: ${error}";

  static String m32(successCount, failCount) =>
      "${successCount}個のファイルを移動、${failCount}個が失敗";

  static String m33(value) => "Frequency Penalty: ${value}";

  static String m34(port) => "HTTPサービス（ポート：${port}）";

  static String m35(flag, nameCN, nameEN) =>
      "${flag} ${nameCN}(${nameEN})の音声を模倣";

  static String m36(fileName) => "${fileName}を模倣";

  static String m37(count) => "インポート成功：${count} 個のファイルをインポートしました";

  static String m38(commitId) => "推論エンジンバージョン: ${commitId}";

  static String m39(percent) => "読み込み${percent}%";

  static String m40(folderName) => "ローカルフォルダ：${folderName}";

  static String m41(memUsed, memFree) => "使用メモリ：${memUsed}、残りメモリ：${memFree}";

  static String m42(count) => "キューに ${count} 件のメッセージがあります";

  static String m43(text) => "モデル出力: ${text}";

  static String m44(socName) => "お使いのチップ ${socName} の NPU サポートはまだ利用できません";

  static String m45(takePhoto) =>
      "${takePhoto} をクリックしてください。RWKV が画像内のテキストを翻訳します。";

  static String m46(error) => "空のフォルダの作成に失敗しました：${error}";

  static String m47(os) => "現在のOS（${os}）ではフォルダを開く操作はサポートされていません。";

  static String m48(name) => "${name} について";

  static String m49(path) => "パス：${path}";

  static String m50(value) => "Penalty Decay: ${value}";

  static String m51(index) => "メッセージ ${index} に設定するサンプラーとペナルティパラメータを選択してください";

  static String m52(percent) => "プレフィル進捗 ${percent}";

  static String m53(value) => "Presence Penalty: ${value}";

  static String m54(count) =>
      "「生成」を押すと、RWKV が選んだ書き出しから最大 ${count} 件の質問案を考えてくれます。";

  static String m55(count) => "キュー内：${count}";

  static String m56(count) => "このモデルは ${count} 種の応答スタイルに対応していません";

  static String m57(count) => "同時に ${count} 件のランダム質問に回答";

  static String m58(count) => "${count} 件のランダム質問に使えるプリセットが足りません";

  static String m59(count) => "選択された ${count}";

  static String m60(text) => "ソーステキスト: ${text}";

  static String m61(text) => "ターゲットテキスト: ${text}";

  static String m62(value) => "Temperature: ${value}";

  static String m63(footer) => "推論${footer}-英語";

  static String m64(footer) => "推論${footer}-英語 長";

  static String m65(footer) => "推論${footer}-英語 短";

  static String m66(footer) => "推論${footer}-速い";

  static String m67(footer) => "推論${footer}-自動";

  static String m68(footer) => "推論${footer}-高";

  static String m69(footer) => "推論${footer}-おバカ";

  static String m70(value) => "Top P: ${value}";

  static String m71(count) => "総テスト項目: ${count}";

  static String m72(model) => "公式クラウド ${model}";

  static String m73(error) => "Web Demo に失敗しました：${error}";

  static String m74(count, backend) => "${count} ページ · ${backend}";

  static String m75(index) => "Web ${index}";

  static String m76(label) => "${label} のソース";

  static String m77(tokens, bytes) => "${tokens} tokens、${bytes} bytes";

  static String m78(index) => "並列会話 ${index}";

  static String m79(index) => "モデル呼び出し ${index}";

  static String m80(port) => "WebSocketサービス（ポート：${port}）";

  static String m81(id) => "ウィンドウ ${id}";

  static String m82(buildArchitecture, operatingSystemArchitecture, url) =>
      "このアプリの Build Architecture は ${buildArchitecture} ですが、Windows Operating System の Architecture は ${operatingSystemArchitecture} です。\n\n公式ダウンロードページから一致する実行ファイルをダウンロードしてください：\n${url}";

  static String m83(buildArchitecture, operatingSystemArchitecture, url) =>
      "アーキテクチャの不一致を検出しました：このアプリの Build Architecture は ${buildArchitecture} ですが、Windows Operating System の Architecture は ${operatingSystemArchitecture} です。公式ダウンロードページから一致する版をダウンロードしてください：${url}";

  static String m84(count) => "${count}個のタブ";

  static String m85(modelName) => "現在、${modelName}を使用しています";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("について"),
    "according_to_the_following_audio_file":
        MessageLookupByLibrary.simpleMessage("以下に基づいて："),
    "accuracy": MessageLookupByLibrary.simpleMessage("精度"),
    "adapting_more_inference_chips": MessageLookupByLibrary.simpleMessage(
      "より多くの推論チップへの対応を継続しています。ご期待ください。",
    ),
    "add_local_folder": MessageLookupByLibrary.simpleMessage("ローカルフォルダを追加"),
    "advance_settings": MessageLookupByLibrary.simpleMessage("詳細設定"),
    "agent_eval_active_model_unknown": MessageLookupByLibrary.simpleMessage(
      "Agent 能力評価で現在のチャットモデルを特定できませんでした",
    ),
    "agent_eval_assisted_pass": MessageLookupByLibrary.simpleMessage("補助後に合格"),
    "agent_eval_case": MessageLookupByLibrary.simpleMessage("ケース"),
    "agent_eval_completed": m0,
    "agent_eval_export": MessageLookupByLibrary.simpleMessage("レポートを書き出す"),
    "agent_eval_export_title": MessageLookupByLibrary.simpleMessage(
      "Agent 能力評価レポートを書き出す",
    ),
    "agent_eval_fail": MessageLookupByLibrary.simpleMessage("失敗"),
    "agent_eval_invalid": MessageLookupByLibrary.simpleMessage("無効"),
    "agent_eval_mode": MessageLookupByLibrary.simpleMessage("採点モード"),
    "agent_eval_mode_assisted": MessageLookupByLibrary.simpleMessage("補助"),
    "agent_eval_mode_assisted_description":
        MessageLookupByLibrary.simpleMessage(
          "診断用に監査記録付きのホスト修復を許可し、厳格スコアと補助スコアの両方を報告します。",
        ),
    "agent_eval_mode_strict": MessageLookupByLibrary.simpleMessage("厳格"),
    "agent_eval_mode_strict_description": MessageLookupByLibrary.simpleMessage(
      "モデルの生の挙動を採点します。ホストによる修復、型変換、切り詰め、強制ツール呼び出しは厳格採点で失敗になります。",
    ),
    "agent_eval_no_report": MessageLookupByLibrary.simpleMessage(
      "利用できる Agent 能力評価レポートがまだありません",
    ),
    "agent_eval_repeats": MessageLookupByLibrary.simpleMessage("反復回数"),
    "agent_eval_run_all": MessageLookupByLibrary.simpleMessage("すべて実行"),
    "agent_eval_running": m1,
    "agent_eval_sandbox_description": MessageLookupByLibrary.simpleMessage(
      "評価ファイルはメモリ内に保持されます。ファイル実行、テスト、AWK、権限、スケジュールは決定論的なシミュレーションです。Lua は停止可能な独立 Isolate で 2 秒の制限付きで動作し、ネットワーク、ホストファイル、システムコマンド、モジュール、デバッグ API にはアクセスできません。これはプロセス分離であり、厳密なメモリ上限ではありません。",
    ),
    "agent_eval_sandbox_title": MessageLookupByLibrary.simpleMessage(
      "制限付き評価サンドボックス",
    ),
    "agent_eval_strict_pass": MessageLookupByLibrary.simpleMessage("合格"),
    "agent_eval_tools": m2,
    "agent_eval_turn": m3,
    "agent_local_approval_title": MessageLookupByLibrary.simpleMessage(
      "Agent が実ファイルの変更を要求しています",
    ),
    "agent_local_approve": MessageLookupByLibrary.simpleMessage("今回だけ承認"),
    "agent_local_chat_cancelled": MessageLookupByLibrary.simpleMessage(
      "ローカルファイル操作はキャンセルされました。",
    ),
    "agent_local_chat_failed": MessageLookupByLibrary.simpleMessage(
      "ローカルファイル操作に失敗しました。",
    ),
    "agent_local_chat_running": MessageLookupByLibrary.simpleMessage(
      "要求されたローカルファイル操作を処理しています…",
    ),
    "agent_local_content": MessageLookupByLibrary.simpleMessage("書き込み予定の内容"),
    "agent_local_description": MessageLookupByLibrary.simpleMessage(
      "Agent は選択したフォルダー内の実際の UTF-8 テキストファイルを読み取れます。作成、更新、削除のたびに承認を待ちます。",
    ),
    "agent_local_final_answer": MessageLookupByLibrary.simpleMessage(
      "Agent の結果",
    ),
    "agent_local_no_workspace": MessageLookupByLibrary.simpleMessage(
      "ワークスペースが選択されていません",
    ),
    "agent_local_operation_create": MessageLookupByLibrary.simpleMessage("作成"),
    "agent_local_operation_delete": MessageLookupByLibrary.simpleMessage("削除"),
    "agent_local_operation_update": MessageLookupByLibrary.simpleMessage("更新"),
    "agent_local_path": MessageLookupByLibrary.simpleMessage("相対パス"),
    "agent_local_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "例：RWKV-Agent-Test.txt を作成して読み取り、内容を更新してから検証結果を報告してください。",
    ),
    "agent_local_prompt_required": MessageLookupByLibrary.simpleMessage(
      "先にローカルファイルのタスクを入力してください",
    ),
    "agent_local_reject": MessageLookupByLibrary.simpleMessage("拒否"),
    "agent_local_run": MessageLookupByLibrary.simpleMessage("ローカル Agent を実行"),
    "agent_local_select_workspace": MessageLookupByLibrary.simpleMessage(
      "Agent ワークスペースを選択",
    ),
    "agent_local_select_workspace_first": MessageLookupByLibrary.simpleMessage(
      "先にワークスペースを選択して許可してください",
    ),
    "agent_local_title": MessageLookupByLibrary.simpleMessage(
      "実ローカルファイル（Debug）",
    ),
    "agent_local_windows_debug_only": MessageLookupByLibrary.simpleMessage(
      "実ファイルの Agent 操作は Windows Debug App でのみ利用できます",
    ),
    "agent_local_workspace_authorized": MessageLookupByLibrary.simpleMessage(
      "この App セッションでワークスペースを許可しました",
    ),
    "agent_local_workspace_failed": MessageLookupByLibrary.simpleMessage(
      "選択したワークスペースを許可できませんでした",
    ),
    "agent_test": MessageLookupByLibrary.simpleMessage("Agent 能力評価"),
    "albatross_backend_unsupported": MessageLookupByLibrary.simpleMessage(
      "現在の Albatross バックエンドではこの機能はサポートされていません",
    ),
    "albatross_binary": MessageLookupByLibrary.simpleMessage("バイナリ"),
    "albatross_binary_compile_hint": MessageLookupByLibrary.simpleMessage(
      "Binary は使用するマシン環境に合わせてコンパイルが必要な場合があります。ローカル AI Agent で対応する Binary をビルドすることをおすすめします。",
    ),
    "albatross_binary_config_missing": MessageLookupByLibrary.simpleMessage(
      "Albatross バイナリのダウンロード設定がありません",
    ),
    "albatross_binary_required": MessageLookupByLibrary.simpleMessage(
      "先に Albatross バイナリを選択してください",
    ),
    "albatross_binary_tokenizer_source": MessageLookupByLibrary.simpleMessage(
      "Binary と Tokenizer のソース",
    ),
    "albatross_chat": MessageLookupByLibrary.simpleMessage("Albatross Chat"),
    "albatross_chat_description": MessageLookupByLibrary.simpleMessage(
      "ローカル Albatross CUDA バックエンドでチャット",
    ),
    "albatross_checking_service": MessageLookupByLibrary.simpleMessage("確認中"),
    "albatross_compatibility_ok": MessageLookupByLibrary.simpleMessage(
      "CUDA バックエンド利用可",
    ),
    "albatross_compatibility_warning": MessageLookupByLibrary.simpleMessage(
      "CUDA 互換性は未確認",
    ),
    "albatross_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross に接続済み",
    ),
    "albatross_connecting": MessageLookupByLibrary.simpleMessage("接続中"),
    "albatross_copy_all_logs": MessageLookupByLibrary.simpleMessage(
      "すべてのログをコピー",
    ),
    "albatross_cuda_not_detected": MessageLookupByLibrary.simpleMessage(
      "CUDA 情報はまだ検出されていません",
    ),
    "albatross_download_binary": MessageLookupByLibrary.simpleMessage(
      "バイナリをダウンロード",
    ),
    "albatross_download_tokenizer": MessageLookupByLibrary.simpleMessage(
      "トークナイザーをダウンロード",
    ),
    "albatross_drop_files": MessageLookupByLibrary.simpleMessage(
      "exe、PTH、トークナイザー、モデルフォルダをドロップ",
    ),
    "albatross_early_stage_notice": MessageLookupByLibrary.simpleMessage(
      "Albatross は現在、非常に初期の反復開発段階にあります。画面表示と利用可能な機能は今後も調整され、一部のプラットフォームでは設定、確認、ログなどの補助機能のみを提供します。",
    ),
    "albatross_endpoint": MessageLookupByLibrary.simpleMessage("エンドポイント"),
    "albatross_enter_chat": MessageLookupByLibrary.simpleMessage("チャットへ"),
    "albatross_exit_code": MessageLookupByLibrary.simpleMessage("終了コード"),
    "albatross_export_logs_txt": MessageLookupByLibrary.simpleMessage(
      "ログを .txt にエクスポート",
    ),
    "albatross_external_service": MessageLookupByLibrary.simpleMessage(
      "外部サービス",
    ),
    "albatross_host": MessageLookupByLibrary.simpleMessage("Host"),
    "albatross_last_error": MessageLookupByLibrary.simpleMessage("最新エラー"),
    "albatross_launch_command": MessageLookupByLibrary.simpleMessage("起動コマンド"),
    "albatross_launch_config": MessageLookupByLibrary.simpleMessage("起動設定"),
    "albatross_launch_config_hint": MessageLookupByLibrary.simpleMessage(
      "Host とポートはローカル Albatross サービスへの接続に使われ、実行中は変更できません",
    ),
    "albatross_launched_by_app": MessageLookupByLibrary.simpleMessage(
      "RWKV Chat から起動",
    ),
    "albatross_missing_runtime_dlls": m4,
    "albatross_model": MessageLookupByLibrary.simpleMessage("モデル"),
    "albatross_model_management": MessageLookupByLibrary.simpleMessage(
      "PTH モデル",
    ),
    "albatross_model_required": MessageLookupByLibrary.simpleMessage(
      "先に PTH モデルを選択してください",
    ),
    "albatross_no_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "ダウンロード済み PTH モデルがありません",
    ),
    "albatross_no_logs": MessageLookupByLibrary.simpleMessage("ログはまだありません"),
    "albatross_no_pth_candidates": MessageLookupByLibrary.simpleMessage(
      "利用可能な PTH モデルはまだありません。ローカル PTH ファイルを選択できます",
    ),
    "albatross_not_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross 未接続",
    ),
    "albatross_not_selected": MessageLookupByLibrary.simpleMessage("未選択"),
    "albatross_open_resource_failed": MessageLookupByLibrary.simpleMessage(
      "リソースリンクを開けませんでした",
    ),
    "albatross_parameter_hint": MessageLookupByLibrary.simpleMessage(
      "Albatross は現在チャットのサンプリング設定を使用します",
    ),
    "albatross_parameters": MessageLookupByLibrary.simpleMessage("実行パラメータ"),
    "albatross_pick_binary": MessageLookupByLibrary.simpleMessage("バイナリを選択"),
    "albatross_pick_model_folder": MessageLookupByLibrary.simpleMessage(
      "モデルフォルダを選択",
    ),
    "albatross_pick_pth": MessageLookupByLibrary.simpleMessage("PTH を選択"),
    "albatross_pick_tokenizer": MessageLookupByLibrary.simpleMessage(
      "トークナイザーを選択",
    ),
    "albatross_port": MessageLookupByLibrary.simpleMessage("ポート"),
    "albatross_preflight_failed": MessageLookupByLibrary.simpleMessage(
      "ハイライトされた Albatross 設定セクションを確認してください",
    ),
    "albatross_probe_service": MessageLookupByLibrary.simpleMessage("サービス確認"),
    "albatross_pth_source": MessageLookupByLibrary.simpleMessage("PTH ファイル"),
    "albatross_refresh_cuda_info": MessageLookupByLibrary.simpleMessage(
      "CUDA 情報を更新",
    ),
    "albatross_restart_runtime": MessageLookupByLibrary.simpleMessage(
      "Runtime を再起動",
    ),
    "albatross_runtime_assets": MessageLookupByLibrary.simpleMessage(
      "Runtime、トークナイザー、PTH モデル",
    ),
    "albatross_runtime_assets_hint": MessageLookupByLibrary.simpleMessage(
      "ローカルのバイナリ、トークナイザー、PTH モデルを選択してください",
    ),
    "albatross_runtime_logs": MessageLookupByLibrary.simpleMessage("実行ログ"),
    "albatross_runtime_management": MessageLookupByLibrary.simpleMessage(
      "Runtime 管理",
    ),
    "albatross_select_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "ダウンロード済み PTH を選択",
    ),
    "albatross_select_this_model": MessageLookupByLibrary.simpleMessage(
      "このモデルを選択",
    ),
    "albatross_selected_model": MessageLookupByLibrary.simpleMessage("選択済み"),
    "albatross_service_not_running": MessageLookupByLibrary.simpleMessage(
      "Albatross サービスは実行されていません",
    ),
    "albatross_start_chat": MessageLookupByLibrary.simpleMessage("起動してチャットへ"),
    "albatross_stop_runtime": MessageLookupByLibrary.simpleMessage(
      "Runtime を停止",
    ),
    "albatross_system_info": MessageLookupByLibrary.simpleMessage("このコンピューター"),
    "albatross_tokenizer": MessageLookupByLibrary.simpleMessage("トークナイザー"),
    "albatross_tokenizer_config_missing": MessageLookupByLibrary.simpleMessage(
      "Albatross トークナイザーのダウンロード設定がありません",
    ),
    "albatross_tokenizer_required": MessageLookupByLibrary.simpleMessage(
      "先にトークナイザーを選択してください",
    ),
    "albatross_use_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "ダウンロード済み PTH を使用",
    ),
    "all": MessageLookupByLibrary.simpleMessage("すべて"),
    "all_done": MessageLookupByLibrary.simpleMessage("すべて完了"),
    "all_prompt": MessageLookupByLibrary.simpleMessage("すべてのプロンプト"),
    "all_the_same": MessageLookupByLibrary.simpleMessage("すべて同じ"),
    "allow_background_downloads": MessageLookupByLibrary.simpleMessage(
      "バックグラウンドでのダウンロードを許可",
    ),
    "already_using_this_directory": MessageLookupByLibrary.simpleMessage(
      "既にこのディレクトリを使用しています",
    ),
    "analysing_result": MessageLookupByLibrary.simpleMessage("検索結果を分析中"),
    "api_server": MessageLookupByLibrary.simpleMessage("APIサーバー"),
    "api_server_active_request_no": MessageLookupByLibrary.simpleMessage(
      "進行中のリクエスト: なし",
    ),
    "api_server_active_request_stopped": MessageLookupByLibrary.simpleMessage(
      "進行中のリクエストを停止しました",
    ),
    "api_server_active_request_yes": MessageLookupByLibrary.simpleMessage(
      "進行中のリクエスト: あり",
    ),
    "api_server_android_foreground_hint": MessageLookupByLibrary.simpleMessage(
      "アプリを前面に保ち、PC とスマートフォンを同じ Wi-Fi に接続してください。",
    ),
    "api_server_chat_empty_hint": MessageLookupByLibrary.simpleMessage(
      "API をテストするためにメッセージを送信",
    ),
    "api_server_chat_error": m5,
    "api_server_chat_input_hint": MessageLookupByLibrary.simpleMessage(
      "メッセージを入力...",
    ),
    "api_server_chat_test": MessageLookupByLibrary.simpleMessage("チャットテスト"),
    "api_server_curl_hint": MessageLookupByLibrary.simpleMessage("使用例"),
    "api_server_description": MessageLookupByLibrary.simpleMessage(
      "OpenAI互換のローカルサーバーを起動",
    ),
    "api_server_docs": MessageLookupByLibrary.simpleMessage("API ドキュメント"),
    "api_server_failed_to_start": m6,
    "api_server_logs": MessageLookupByLibrary.simpleMessage("リクエストログ"),
    "api_server_no_active_request": MessageLookupByLibrary.simpleMessage(
      "進行中のリクエストはありません",
    ),
    "api_server_no_lan_address": MessageLookupByLibrary.simpleMessage(
      "PC から使える LAN アドレスが見つかりません",
    ),
    "api_server_no_model": MessageLookupByLibrary.simpleMessage("モデル未読込"),
    "api_server_open_dashboard": MessageLookupByLibrary.simpleMessage(
      "ダッシュボードを開く",
    ),
    "api_server_port": MessageLookupByLibrary.simpleMessage("ポート"),
    "api_server_request_count": MessageLookupByLibrary.simpleMessage("リクエスト数"),
    "api_server_running": MessageLookupByLibrary.simpleMessage("サーバー稼働中"),
    "api_server_select_model_first": MessageLookupByLibrary.simpleMessage(
      "先にチャットモデルを選択してください",
    ),
    "api_server_send": MessageLookupByLibrary.simpleMessage("送信"),
    "api_server_start": MessageLookupByLibrary.simpleMessage("サーバー起動"),
    "api_server_started_on_port": m7,
    "api_server_starting": MessageLookupByLibrary.simpleMessage("サーバー起動中"),
    "api_server_stop": MessageLookupByLibrary.simpleMessage("サーバー停止"),
    "api_server_stopped": MessageLookupByLibrary.simpleMessage("サーバー停止中"),
    "api_server_url": MessageLookupByLibrary.simpleMessage("サーバーURL"),
    "app_is_already_up_to_date": MessageLookupByLibrary.simpleMessage(
      "アプリは既に最新です",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("外観"),
    "appearance_mode": MessageLookupByLibrary.simpleMessage("外観モード"),
    "application_cache_cleared": MessageLookupByLibrary.simpleMessage(
      "キャッシュをクリアしました。完全に反映するにはアプリを再起動してください。",
    ),
    "application_internal_test_group": MessageLookupByLibrary.simpleMessage(
      "アプリケーション内部テストグループ",
    ),
    "application_language": MessageLookupByLibrary.simpleMessage("アプリケーション言語"),
    "application_mode": MessageLookupByLibrary.simpleMessage("アプリケーションモード"),
    "application_settings": MessageLookupByLibrary.simpleMessage("アプリケーション設定"),
    "apply": MessageLookupByLibrary.simpleMessage("適用"),
    "are_you_sure_you_want_to_delete_this_model":
        MessageLookupByLibrary.simpleMessage("このモデルを削除してもよろしいですか？"),
    "ask": MessageLookupByLibrary.simpleMessage("質問"),
    "ask_me_anything": MessageLookupByLibrary.simpleMessage("何でも聞いてください..."),
    "assistant": MessageLookupByLibrary.simpleMessage("RWKV："),
    "auto": MessageLookupByLibrary.simpleMessage("自動"),
    "auto_detect": MessageLookupByLibrary.simpleMessage("自動検出"),
    "back_to_chat": MessageLookupByLibrary.simpleMessage("チャットに戻る"),
    "background_color": MessageLookupByLibrary.simpleMessage("背景色"),
    "balanced": MessageLookupByLibrary.simpleMessage("バランス"),
    "batch_completion": MessageLookupByLibrary.simpleMessage("バッチ補完"),
    "batch_completion_settings": MessageLookupByLibrary.simpleMessage(
      "バッチ補完設定",
    ),
    "batch_inference": MessageLookupByLibrary.simpleMessage("並列推論"),
    "batch_inference_button": m8,
    "batch_inference_count": MessageLookupByLibrary.simpleMessage("並列推論数"),
    "batch_inference_count_detail": m9,
    "batch_inference_count_detail_2": m10,
    "batch_inference_detail": MessageLookupByLibrary.simpleMessage(
      "並列推論を有効にすると、RWKVは同時に複数の回答を生成できます",
    ),
    "batch_inference_enable_or_not": MessageLookupByLibrary.simpleMessage(
      "並列推論を有効または無効にする",
    ),
    "batch_inference_running": m11,
    "batch_inference_selected": m12,
    "batch_inference_settings": MessageLookupByLibrary.simpleMessage("並列推論設定"),
    "batch_inference_short": MessageLookupByLibrary.simpleMessage("並列"),
    "batch_inference_width": MessageLookupByLibrary.simpleMessage("メッセージ表示幅"),
    "batch_inference_width_2": MessageLookupByLibrary.simpleMessage("結果表示幅"),
    "batch_inference_width_detail": MessageLookupByLibrary.simpleMessage(
      "並列推論の各メッセージの幅",
    ),
    "batch_inference_width_detail_2": MessageLookupByLibrary.simpleMessage(
      "各結果の幅",
    ),
    "beginner": MessageLookupByLibrary.simpleMessage("初心者"),
    "below_are_your_local_folders": MessageLookupByLibrary.simpleMessage(
      "以下はローカルフォルダです",
    ),
    "benchmark": MessageLookupByLibrary.simpleMessage("ベンチマーク"),
    "benchmark_batch": m13,
    "benchmark_batch_not_supported_by_model":
        MessageLookupByLibrary.simpleMessage("モデルが非対応"),
    "benchmark_batch_plan_range": m14,
    "benchmark_batch_plan_single": MessageLookupByLibrary.simpleMessage(
      "Batch 1",
    ),
    "benchmark_batch_result": m15,
    "benchmark_batch_supported_up_to": m16,
    "benchmark_batch_waiting_for_backend": MessageLookupByLibrary.simpleMessage(
      "バックエンド情報待ち",
    ),
    "benchmark_best_bw": MessageLookupByLibrary.simpleMessage("最高帯域"),
    "benchmark_best_decode": MessageLookupByLibrary.simpleMessage("最高 Decode"),
    "benchmark_best_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "最高 Decode / Batch",
    ),
    "benchmark_best_flops": MessageLookupByLibrary.simpleMessage("最高 FLOPS"),
    "benchmark_current": MessageLookupByLibrary.simpleMessage("現在"),
    "benchmark_current_batch": m17,
    "benchmark_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "Decode / Batch",
    ),
    "benchmark_decode_progress_speed": m18,
    "benchmark_info_app_version": MessageLookupByLibrary.simpleMessage(
      "アプリバージョン",
    ),
    "benchmark_info_backend": MessageLookupByLibrary.simpleMessage("バックエンド"),
    "benchmark_info_build_mode": MessageLookupByLibrary.simpleMessage("ビルドモード"),
    "benchmark_info_cpu_name": MessageLookupByLibrary.simpleMessage("CPU"),
    "benchmark_info_device_model": MessageLookupByLibrary.simpleMessage(
      "デバイスモデル",
    ),
    "benchmark_info_file_size": MessageLookupByLibrary.simpleMessage("ファイルサイズ"),
    "benchmark_info_gpu_name": MessageLookupByLibrary.simpleMessage("GPU"),
    "benchmark_info_os": MessageLookupByLibrary.simpleMessage("OS"),
    "benchmark_info_os_version": MessageLookupByLibrary.simpleMessage(
      "OS バージョン",
    ),
    "benchmark_info_soc_brand": MessageLookupByLibrary.simpleMessage(
      "SoC ブランド",
    ),
    "benchmark_info_soc_name": MessageLookupByLibrary.simpleMessage("SoC 名"),
    "benchmark_info_total_memory": MessageLookupByLibrary.simpleMessage("総メモリ"),
    "benchmark_info_total_vram": MessageLookupByLibrary.simpleMessage("総 VRAM"),
    "benchmark_peak_decode": m19,
    "benchmark_plan": MessageLookupByLibrary.simpleMessage("テスト計画"),
    "benchmark_progress": MessageLookupByLibrary.simpleMessage("ベンチマーク進捗"),
    "benchmark_progress_speed": m20,
    "benchmark_result": MessageLookupByLibrary.simpleMessage("ベンチマーク結果"),
    "benchmark_result_speed_line": m21,
    "benchmark_run": MessageLookupByLibrary.simpleMessage("実行"),
    "benchmark_run_status": m22,
    "benchmark_support": MessageLookupByLibrary.simpleMessage("対応状況"),
    "benchmark_total_decode": MessageLookupByLibrary.simpleMessage("合計 Decode"),
    "black": MessageLookupByLibrary.simpleMessage("黒"),
    "black_score": MessageLookupByLibrary.simpleMessage("黒のスコア"),
    "black_wins": MessageLookupByLibrary.simpleMessage("黒の勝ち！"),
    "bot_message_edited": MessageLookupByLibrary.simpleMessage(
      "ボットメッセージが編集されました。新しいメッセージを送信できます。",
    ),
    "branch_switcher_tooltip_first": MessageLookupByLibrary.simpleMessage(
      "すでに最初のメッセージです",
    ),
    "branch_switcher_tooltip_last": MessageLookupByLibrary.simpleMessage(
      "すでに最後のメッセージです",
    ),
    "branch_switcher_tooltip_next": MessageLookupByLibrary.simpleMessage(
      "次のメッセージ",
    ),
    "branch_switcher_tooltip_prev": MessageLookupByLibrary.simpleMessage(
      "前のメッセージ",
    ),
    "browser_status": MessageLookupByLibrary.simpleMessage("ブラウザのステータス"),
    "cached_translations_disk": MessageLookupByLibrary.simpleMessage(
      "キャッシュされた翻訳（ディスク）",
    ),
    "cached_translations_memory": MessageLookupByLibrary.simpleMessage(
      "キャッシュされた翻訳（メモリ）",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("カメラ"),
    "can_not_generate": MessageLookupByLibrary.simpleMessage("生成できません"),
    "cancel": MessageLookupByLibrary.simpleMessage("キャンセル"),
    "cancel_all_selection": MessageLookupByLibrary.simpleMessage("すべて選択を解除"),
    "cancel_download": MessageLookupByLibrary.simpleMessage("ダウンロードをキャンセル"),
    "cancel_update": MessageLookupByLibrary.simpleMessage("今すぐ更新しない"),
    "change": MessageLookupByLibrary.simpleMessage("変更"),
    "change_selected_image": MessageLookupByLibrary.simpleMessage("画像を変更"),
    "chat": MessageLookupByLibrary.simpleMessage("チャット"),
    "chat_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "クリップボードにコピーされました",
    ),
    "chat_empty_message": MessageLookupByLibrary.simpleMessage(
      "メッセージ内容を入力してください",
    ),
    "chat_history": MessageLookupByLibrary.simpleMessage("チャット履歴"),
    "chat_mode": MessageLookupByLibrary.simpleMessage("チャットモード"),
    "chat_model_name": MessageLookupByLibrary.simpleMessage("モデル名"),
    "chat_please_select_a_model": MessageLookupByLibrary.simpleMessage(
      "モデルを選択してください",
    ),
    "chat_resume": MessageLookupByLibrary.simpleMessage("再開"),
    "chat_title": MessageLookupByLibrary.simpleMessage("RWKVチャット"),
    "chat_welcome_to_use": m23,
    "chat_with_rwkv_model": MessageLookupByLibrary.simpleMessage(
      "RWKVモデルとチャット",
    ),
    "chat_you_need_download_model_if_you_want_to_use_it":
        MessageLookupByLibrary.simpleMessage("使用するには、まずモデルをダウンロードする必要があります"),
    "chatting": MessageLookupByLibrary.simpleMessage("チャット中"),
    "check_for_updates": MessageLookupByLibrary.simpleMessage("更新を確認"),
    "chinese": MessageLookupByLibrary.simpleMessage("中国語"),
    "chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "中国語思考モードテンプレート",
    ),
    "chinese_translation_result": MessageLookupByLibrary.simpleMessage(
      "中国語翻訳結果",
    ),
    "chinese_web_search_template": MessageLookupByLibrary.simpleMessage(
      "中国語ウェブ検索テンプレート",
    ),
    "choose_prebuilt_character": MessageLookupByLibrary.simpleMessage(
      "プリセットキャラクターを選択",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("クリア"),
    "clear_application_cache": MessageLookupByLibrary.simpleMessage(
      "キャッシュをクリア",
    ),
    "clear_application_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "アプリ設定とローカル設定キャッシュをクリアしますか？チャット履歴、エクスポートファイル、重みファイルは削除されません。カスタムモデルフォルダのリンクは保持されます。",
    ),
    "clear_memory_cache": MessageLookupByLibrary.simpleMessage("メモリキャッシュをクリア"),
    "clear_text": MessageLookupByLibrary.simpleMessage("テキストを消去"),
    "click_here_to_select_a_new_model": MessageLookupByLibrary.simpleMessage(
      "ここをクリックして新しいモデルを選択",
    ),
    "click_here_to_start_a_new_chat": MessageLookupByLibrary.simpleMessage(
      "ここをクリックして新しいチャットを開始",
    ),
    "click_plus_add_local_folder": MessageLookupByLibrary.simpleMessage(
      "+ をクリックしてローカルフォルダを追加。RWKV Chat がフォルダ内の .pth ファイルと RWKV .gguf ファイルをスキャンし、読み込み可能な重みとして表示します",
    ),
    "click_plus_to_add_more_folders": MessageLookupByLibrary.simpleMessage(
      "+ をクリックしてローカルフォルダを追加",
    ),
    "click_to_load_image": MessageLookupByLibrary.simpleMessage("画像をクリックしてロード"),
    "click_to_select_model": MessageLookupByLibrary.simpleMessage(
      "モデルを選択するにはクリック",
    ),
    "close": MessageLookupByLibrary.simpleMessage("閉じる"),
    "code_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "コードがクリップボードにコピーされました",
    ),
    "colon": MessageLookupByLibrary.simpleMessage("："),
    "color_theme_follow_system": MessageLookupByLibrary.simpleMessage(
      "カラーテーマはシステムに従う",
    ),
    "completion": MessageLookupByLibrary.simpleMessage("補完"),
    "completion_mode": MessageLookupByLibrary.simpleMessage("補完モード"),
    "completion_options": MessageLookupByLibrary.simpleMessage("生成設定"),
    "completion_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "生成設定（思考モード）",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("確認"),
    "confirm_delete_file_message": MessageLookupByLibrary.simpleMessage(
      "このファイルはローカルディスクから完全に削除されます",
    ),
    "confirm_delete_file_title": MessageLookupByLibrary.simpleMessage(
      "このファイルを削除しますか？",
    ),
    "confirm_forget_location_message": MessageLookupByLibrary.simpleMessage(
      "忘れると、このフォルダはローカルフォルダ一覧に表示されなくなります",
    ),
    "confirm_forget_location_title": MessageLookupByLibrary.simpleMessage(
      "この場所を忘れますか？",
    ),
    "continue2": MessageLookupByLibrary.simpleMessage("続きを生成"),
    "continue_download": MessageLookupByLibrary.simpleMessage("ダウンロードを続行"),
    "continue_using_smaller_model": MessageLookupByLibrary.simpleMessage(
      "より小さいモデルの使用を続行",
    ),
    "conversation_management": MessageLookupByLibrary.simpleMessage("管理"),
    "conversation_name_cannot_be_empty": MessageLookupByLibrary.simpleMessage(
      "会話名は空にできません",
    ),
    "conversation_name_cannot_be_longer_than_30_characters": m24,
    "conversation_token_count": MessageLookupByLibrary.simpleMessage(
      "現在の会話のトークン数",
    ),
    "conversation_token_limit_hint_short": MessageLookupByLibrary.simpleMessage(
      "新しいチャットを推奨",
    ),
    "conversation_token_limit_recommend_new_chat":
        MessageLookupByLibrary.simpleMessage(
          "この会話は 8,000 トークンを超えています。新しいチャットを開始することをおすすめします。",
        ),
    "conversations": MessageLookupByLibrary.simpleMessage("会話"),
    "copy_code": MessageLookupByLibrary.simpleMessage("コードをコピー"),
    "copy_text": MessageLookupByLibrary.simpleMessage("テキストをコピー"),
    "correct_count": MessageLookupByLibrary.simpleMessage("正解数"),
    "create_a_new_one_by_clicking_the_button_above":
        MessageLookupByLibrary.simpleMessage("上のボタンをクリックして新しいセッションを作成"),
    "created_at": MessageLookupByLibrary.simpleMessage("作成日時"),
    "creative_recommended": MessageLookupByLibrary.simpleMessage("クリエイティブ（推奨）"),
    "creative_recommended_short": MessageLookupByLibrary.simpleMessage(
      "クリエイティブ",
    ),
    "ctx_length_label": m25,
    "current_folder_has_no_local_models": MessageLookupByLibrary.simpleMessage(
      "このフォルダに Chat で使用できるローカルモデルはありません",
    ),
    "current_model": m26,
    "current_model_from_latest_json_not_pth":
        MessageLookupByLibrary.simpleMessage(
          "現在のモデルは latest.json の設定から読み込まれており、ローカルモデルファイルは読み込まれていません",
        ),
    "current_progress": m27,
    "current_task_tab_id": MessageLookupByLibrary.simpleMessage("現在のタスクのタブID"),
    "current_task_text_length": MessageLookupByLibrary.simpleMessage(
      "現在のタスクのテキスト長",
    ),
    "current_task_url": MessageLookupByLibrary.simpleMessage("現在のタスクのURL"),
    "current_test_item": m28,
    "current_turn": MessageLookupByLibrary.simpleMessage("現在のターン"),
    "current_version": MessageLookupByLibrary.simpleMessage("現在のバージョン"),
    "custom_difficulty": MessageLookupByLibrary.simpleMessage("カスタム難易度"),
    "custom_directory_set": MessageLookupByLibrary.simpleMessage(
      "カスタムディレクトリを設定しました",
    ),
    "dark_mode": MessageLookupByLibrary.simpleMessage("ダークモード"),
    "dark_mode_theme": MessageLookupByLibrary.simpleMessage("ダークモードテーマ"),
    "decode": MessageLookupByLibrary.simpleMessage("デコード"),
    "decode_param": MessageLookupByLibrary.simpleMessage("デコードパラメータ"),
    "decode_param_comprehensive": MessageLookupByLibrary.simpleMessage(
      "包括的（試す価値あり）",
    ),
    "decode_param_comprehensive_short": MessageLookupByLibrary.simpleMessage(
      "包括的",
    ),
    "decode_param_conservative": MessageLookupByLibrary.simpleMessage(
      "保守的（数学やコードに最適）",
    ),
    "decode_param_conservative_short": MessageLookupByLibrary.simpleMessage(
      "保守的",
    ),
    "decode_param_creative": MessageLookupByLibrary.simpleMessage(
      "クリエイティブ（執筆向き、繰り返し少）",
    ),
    "decode_param_creative_short": MessageLookupByLibrary.simpleMessage(
      "クリエイティブ",
    ),
    "decode_param_custom": MessageLookupByLibrary.simpleMessage("カスタム（手動設定）"),
    "decode_param_custom_short": MessageLookupByLibrary.simpleMessage("カスタム"),
    "decode_param_default_": MessageLookupByLibrary.simpleMessage(
      "デフォルト（デフォルト設定）",
    ),
    "decode_param_default_short": MessageLookupByLibrary.simpleMessage("デフォルト"),
    "decode_param_fixed": MessageLookupByLibrary.simpleMessage("固定（最も保守的）"),
    "decode_param_fixed_short": MessageLookupByLibrary.simpleMessage("固定"),
    "decode_param_fixed_warning": MessageLookupByLibrary.simpleMessage(
      "固定モードではモデルの出力が非常に保守的になり、多様性が低くなります。意図に合っているか確認してください。",
    ),
    "decode_param_select_message": MessageLookupByLibrary.simpleMessage(
      "デコードパラメータを通じて RWKV の出力スタイルを制御できます",
    ),
    "decode_param_select_title": MessageLookupByLibrary.simpleMessage(
      "デコードパラメータを選択してください",
    ),
    "decode_params_for_each_message": MessageLookupByLibrary.simpleMessage(
      "各メッセージのデコードパラメータ",
    ),
    "decode_params_for_each_message_detail":
        MessageLookupByLibrary.simpleMessage(
          "バッチ推論における各メッセージのデコードパラメータ。クリックして編集できます。",
        ),
    "decode_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "デコード速度（1秒あたりのトークン数）",
    ),
    "default_font": MessageLookupByLibrary.simpleMessage("デフォルト"),
    "delete": MessageLookupByLibrary.simpleMessage("削除"),
    "delete_all": MessageLookupByLibrary.simpleMessage("すべて削除"),
    "delete_branch_confirmation_message": MessageLookupByLibrary.simpleMessage(
      "これは危険な操作です。現在のメッセージとそのすべての子ノード、さらに関連するデータベース記録を完全に削除します。この操作は元に戻せません。続行しますか？",
    ),
    "delete_branch_title": MessageLookupByLibrary.simpleMessage("現在のメッセージを削除"),
    "delete_conversation": MessageLookupByLibrary.simpleMessage("会話を削除"),
    "delete_conversation_message": MessageLookupByLibrary.simpleMessage(
      "会話を削除してもよろしいですか？",
    ),
    "delete_conversations_failed": MessageLookupByLibrary.simpleMessage(
      "会話の削除に失敗しました",
    ),
    "delete_conversations_message": m29,
    "delete_current_branch": MessageLookupByLibrary.simpleMessage(
      "現在のメッセージを削除",
    ),
    "delete_finished": MessageLookupByLibrary.simpleMessage("削除が完了しました"),
    "delete_mlx_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "この MLX/CoreML キャッシュを削除しますか？",
    ),
    "difficulty": MessageLookupByLibrary.simpleMessage("難易度"),
    "difficulty_must_be_greater_than_0": MessageLookupByLibrary.simpleMessage(
      "難易度は0より大きくなければなりません",
    ),
    "difficulty_must_be_less_than_81": MessageLookupByLibrary.simpleMessage(
      "難易度は81より小さくなければなりません",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("無効"),
    "discord": MessageLookupByLibrary.simpleMessage("Discord"),
    "display": MessageLookupByLibrary.simpleMessage("表示設定"),
    "dont_ask_again": MessageLookupByLibrary.simpleMessage("次回から表示しない"),
    "download_all": MessageLookupByLibrary.simpleMessage("すべてダウンロード"),
    "download_all_missing": MessageLookupByLibrary.simpleMessage(
      "不足しているファイルをすべてダウンロード",
    ),
    "download_app": MessageLookupByLibrary.simpleMessage("アプリをダウンロード"),
    "download_failed": MessageLookupByLibrary.simpleMessage("ダウンロードに失敗しました"),
    "download_from_browser": MessageLookupByLibrary.simpleMessage(
      "ブラウザからダウンロード",
    ),
    "download_missing": MessageLookupByLibrary.simpleMessage(
      "不足しているファイルをダウンロード",
    ),
    "download_model": MessageLookupByLibrary.simpleMessage("モデルをダウンロード"),
    "download_now": MessageLookupByLibrary.simpleMessage("今すぐダウンロード"),
    "download_server_": MessageLookupByLibrary.simpleMessage(
      "ダウンロードサーバー（どれが速いか試してください）",
    ),
    "download_source": MessageLookupByLibrary.simpleMessage("ダウンロード元"),
    "downloading": MessageLookupByLibrary.simpleMessage("ダウンロード中"),
    "drag_local_model_file_to_add_folder": MessageLookupByLibrary.simpleMessage(
      ".pth ファイル、RWKV .gguf ファイル、またはフォルダをここにドラッグすると、そのフォルダをスキャンパスに追加できます",
    ),
    "draw": MessageLookupByLibrary.simpleMessage("引き分け！"),
    "dump_see_files": MessageLookupByLibrary.simpleMessage("自動ダンプメッセージ履歴"),
    "dump_see_files_alert_message": m30,
    "dump_see_files_subtitle": MessageLookupByLibrary.simpleMessage(
      "アルゴリズム改善にご協力ください",
    ),
    "dump_started": MessageLookupByLibrary.simpleMessage("自動ダンプが開始されました"),
    "dump_stopped": MessageLookupByLibrary.simpleMessage("自動ダンプが停止しました"),
    "edit": MessageLookupByLibrary.simpleMessage("編集"),
    "edit_original_question": MessageLookupByLibrary.simpleMessage("元の質問を編集"),
    "editing": MessageLookupByLibrary.simpleMessage("編集中"),
    "en_to_zh": MessageLookupByLibrary.simpleMessage("英->中"),
    "enable_system_proxy": MessageLookupByLibrary.simpleMessage(
      "システムプロキシを有効にする",
    ),
    "enabled": MessageLookupByLibrary.simpleMessage("有効"),
    "end": MessageLookupByLibrary.simpleMessage("終"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "english_translation_result": MessageLookupByLibrary.simpleMessage(
      "英語翻訳結果",
    ),
    "ensure_you_have_enough_memory_to_load_the_model":
        MessageLookupByLibrary.simpleMessage(
          "デバイスのメモリが十分であることを確認してください。そうでない場合、アプリケーションがクラッシュする可能性があります。",
        ),
    "enter_text_to_expand": MessageLookupByLibrary.simpleMessage(
      "続きを生成するテキストを入力",
    ),
    "enter_text_to_translate": MessageLookupByLibrary.simpleMessage(
      "翻訳するテキストを入力...",
    ),
    "escape_characters_rendered": MessageLookupByLibrary.simpleMessage(
      "改行文字が表示されました",
    ),
    "exit_editing": MessageLookupByLibrary.simpleMessage("編集を終了"),
    "experimental_features": MessageLookupByLibrary.simpleMessage("試験的な機能"),
    "experimental_features_description": MessageLookupByLibrary.simpleMessage(
      "これらの機能はテスト中であり、今後のバージョンで動作が変更される場合があります。",
    ),
    "expert": MessageLookupByLibrary.simpleMessage("専門家"),
    "explore_rwkv": MessageLookupByLibrary.simpleMessage("RWKVを探索"),
    "exploring": MessageLookupByLibrary.simpleMessage("探索中..."),
    "export_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "すべての重みファイルをエクスポート",
    ),
    "export_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "ダウンロード済みのすべての重みファイルが個別のファイルとして選択したディレクトリにエクスポートされます。同じ名前のファイルはスキップされます。",
    ),
    "export_conversation_failed": MessageLookupByLibrary.simpleMessage(
      "会話のエクスポートに失敗しました",
    ),
    "export_conversation_to_txt": MessageLookupByLibrary.simpleMessage(
      "会話を.txtファイルにエクスポート",
    ),
    "export_data": MessageLookupByLibrary.simpleMessage("データのエクスポート"),
    "export_debug_panels_to_txt": MessageLookupByLibrary.simpleMessage(
      "デバッグパネルを .txt にエクスポート",
    ),
    "export_failed": MessageLookupByLibrary.simpleMessage("エクスポート失敗"),
    "export_markdown_archive": MessageLookupByLibrary.simpleMessage(
      "Markdown アーカイブをエクスポート",
    ),
    "export_sqlite_database": MessageLookupByLibrary.simpleMessage(
      "SQLite データベースをエクスポート",
    ),
    "export_success": MessageLookupByLibrary.simpleMessage("エクスポート成功"),
    "export_title": MessageLookupByLibrary.simpleMessage("会話のタイトル："),
    "export_weight_file": MessageLookupByLibrary.simpleMessage("重みファイルをエクスポート"),
    "extra_large": MessageLookupByLibrary.simpleMessage("特大 (130%)"),
    "failed_to_check_for_updates": MessageLookupByLibrary.simpleMessage(
      "更新の確認に失敗しました",
    ),
    "failed_to_create_directory": MessageLookupByLibrary.simpleMessage(
      "ディレクトリの作成に失敗しました",
    ),
    "failed_to_delete_file": m31,
    "fake_batch_inference_benchmark": MessageLookupByLibrary.simpleMessage(
      "並列推論 UI Benchmark",
    ),
    "file_already_exists": MessageLookupByLibrary.simpleMessage("ファイルは既に存在します"),
    "file_not_found": MessageLookupByLibrary.simpleMessage("ファイルが見つかりません"),
    "file_not_supported": MessageLookupByLibrary.simpleMessage(
      "このファイルはまだサポートされていません。ファイル名が正しいか確認してください",
    ),
    "file_path_not_found": MessageLookupByLibrary.simpleMessage(
      "ファイルパスが見つかりません",
    ),
    "files": MessageLookupByLibrary.simpleMessage("ファイル"),
    "files_moved_with_failures": m32,
    "filter": MessageLookupByLibrary.simpleMessage(
      "こんにちは、この質問にはまだお答えできません。別の話題について話しましょう。",
    ),
    "finish_recording": MessageLookupByLibrary.simpleMessage("録音完了"),
    "folder_already_added": MessageLookupByLibrary.simpleMessage(
      "このフォルダは既に追加されています",
    ),
    "folder_not_accessible_check_permission":
        MessageLookupByLibrary.simpleMessage(
          "このフォルダにアクセスできません。フォルダの権限を確認してください",
        ),
    "folder_not_found_on_device": MessageLookupByLibrary.simpleMessage(
      "お使いのデバイスでこのフォルダが見つかりませんでした",
    ),
    "follow_system": MessageLookupByLibrary.simpleMessage("システムに従う"),
    "follow_us_on_twitter": MessageLookupByLibrary.simpleMessage(
      "Twitterでフォロー",
    ),
    "font_preview_markdown_asset": MessageLookupByLibrary.simpleMessage(
      "assets/lib/font_preview/font_preview_ja.md",
    ),
    "font_preview_user_message": MessageLookupByLibrary.simpleMessage(
      "Hello! こんにちは！これはユーザーメッセージのプレビューです。\n2 行目も選択した行間に合わせて変わります。",
    ),
    "font_setting": MessageLookupByLibrary.simpleMessage("フォント設定"),
    "font_size": MessageLookupByLibrary.simpleMessage("フォントサイズ"),
    "font_size_default": MessageLookupByLibrary.simpleMessage("デフォルト (100%)"),
    "font_size_follow_system": MessageLookupByLibrary.simpleMessage(
      "フォントサイズをシステムに従う",
    ),
    "foo_bar": MessageLookupByLibrary.simpleMessage("foo bar"),
    "force_dark_mode": MessageLookupByLibrary.simpleMessage("強制ダークモード"),
    "force_import": MessageLookupByLibrary.simpleMessage("強制インポート"),
    "force_import_model_message": MessageLookupByLibrary.simpleMessage(
      "このファイルは RWKV GGUF と認識されましたが、アプリのカタログには登録されていません。強制インポート後に読み込めない、または正常に動作しない可能性があり、アプリは動作を保証しません。続行しますか？",
    ),
    "force_import_model_title": MessageLookupByLibrary.simpleMessage(
      "未登録モデルを強制インポートしますか？",
    ),
    "forget_location_success": MessageLookupByLibrary.simpleMessage("場所を忘れました"),
    "forget_this_location": MessageLookupByLibrary.simpleMessage("この場所を忘れる"),
    "found_new_version_available": MessageLookupByLibrary.simpleMessage(
      "新しいバージョンが見つかりました",
    ),
    "frequency_penalty_with_value": m33,
    "from_model": MessageLookupByLibrary.simpleMessage("モデルから: %s"),
    "gallery": MessageLookupByLibrary.simpleMessage("ギャラリー"),
    "game_over": MessageLookupByLibrary.simpleMessage("ゲームオーバー！"),
    "generate": MessageLookupByLibrary.simpleMessage("生成"),
    "generate_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("世界で最も難しい数独を生成"),
    "generate_random_sudoku_puzzle": MessageLookupByLibrary.simpleMessage(
      "ランダムな数独パズルを生成",
    ),
    "generated_questions": MessageLookupByLibrary.simpleMessage("生成される質問"),
    "generating": MessageLookupByLibrary.simpleMessage("生成中..."),
    "github_repository": MessageLookupByLibrary.simpleMessage("Githubリポジトリ"),
    "go_to_home_page": MessageLookupByLibrary.simpleMessage("ホームページへ"),
    "go_to_settings": MessageLookupByLibrary.simpleMessage("設定に移動"),
    "got_it": MessageLookupByLibrary.simpleMessage("了解"),
    "hello_ask_me_anything": MessageLookupByLibrary.simpleMessage(
      "こんにちは、\n何でも聞いてください...",
    ),
    "hide_stack": MessageLookupByLibrary.simpleMessage("思考チェーンスタックを隠す"),
    "hide_translations": MessageLookupByLibrary.simpleMessage("翻訳を非表示"),
    "hint_chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "デフォルトでは\'<think>好的\'を使用します。2025-09-21より前にリリースされたモデルでは、自動的に\'<think>嗯\'が使用されます",
    ),
    "hint_system_prompt": MessageLookupByLibrary.simpleMessage(
      "例：System: あなたは強力なRWKV大規模言語モデルで、常にユーザーの質問に辛抱強く答えます。",
    ),
    "hold_to_record_release_to_send": MessageLookupByLibrary.simpleMessage(
      "長押しで録音、離して送信",
    ),
    "home": MessageLookupByLibrary.simpleMessage("ホーム"),
    "http_service_port": m34,
    "human": MessageLookupByLibrary.simpleMessage("人間"),
    "hyphen": MessageLookupByLibrary.simpleMessage("-"),
    "i_want_rwkv_to_say": MessageLookupByLibrary.simpleMessage(
      "RWKVに言わせたいのは...",
    ),
    "idle": MessageLookupByLibrary.simpleMessage("待機中"),
    "imitate": m35,
    "imitate_fle": m36,
    "imitate_target": MessageLookupByLibrary.simpleMessage("使用"),
    "import_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "すべての重みファイルをインポート",
    ),
    "import_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "このアプリからエクスポートされたZIPファイルを選択してください。ZIPファイル内のすべての重みファイルがインポートされます。同じ名前のファイルが存在する場合、既存のファイルが上書きされます。",
    ),
    "import_all_weight_files_success": m37,
    "import_failed": MessageLookupByLibrary.simpleMessage("インポート失敗"),
    "import_success": MessageLookupByLibrary.simpleMessage("インポート成功"),
    "import_weight_file": MessageLookupByLibrary.simpleMessage("重みファイルをインポート"),
    "in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2":
        MessageLookupByLibrary.simpleMessage(
          "検索深度と検索幅の両方が2より大きい場合、インコンテキスト検索がアクティブになります",
        ),
    "inference_engine": MessageLookupByLibrary.simpleMessage("推論エンジン"),
    "inference_engine_version": m38,
    "inference_is_done": MessageLookupByLibrary.simpleMessage("🎉 推論完了"),
    "inference_is_running": MessageLookupByLibrary.simpleMessage("推論中"),
    "input_chinese_text_here": MessageLookupByLibrary.simpleMessage(
      "ここに中国語のテキストを入力",
    ),
    "input_english_text_here": MessageLookupByLibrary.simpleMessage(
      "ここに英語のテキストを入力",
    ),
    "intonations": MessageLookupByLibrary.simpleMessage("イントネーション"),
    "intro": MessageLookupByLibrary.simpleMessage(
      "RWKV v7 シリーズ大規模言語モデル（0.1B/0.4B/1.5B/2.9Bパラメータバージョンを含む）をぜひお試しください。モバイルデバイスに最適化されており、ロード後は完全にオフラインで動作し、サーバーとの通信は不要です。",
    ),
    "invalid_puzzle": MessageLookupByLibrary.simpleMessage("無効な数独"),
    "invalid_value": MessageLookupByLibrary.simpleMessage("無効な値"),
    "invalid_zip_file": MessageLookupByLibrary.simpleMessage(
      "無効なZIPファイルまたはファイル形式が認識されません",
    ),
    "its_your_turn": MessageLookupByLibrary.simpleMessage("あなたの番です〜"),
    "japanese": MessageLookupByLibrary.simpleMessage("日本語"),
    "join_our_discord_server": MessageLookupByLibrary.simpleMessage(
      "Discordサーバーに参加",
    ),
    "join_the_community": MessageLookupByLibrary.simpleMessage("コミュニティに参加"),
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
    "just_watch_me": MessageLookupByLibrary.simpleMessage(
      "😎 私のパフォーマンスを見てください！",
    ),
    "korean": MessageLookupByLibrary.simpleMessage("한국어"),
    "lambada_test": MessageLookupByLibrary.simpleMessage("LAMBADA テスト"),
    "lan_server": MessageLookupByLibrary.simpleMessage("LANサーバー"),
    "large": MessageLookupByLibrary.simpleMessage("大 (120%)"),
    "latest_version": MessageLookupByLibrary.simpleMessage("最新バージョン"),
    "lazy": MessageLookupByLibrary.simpleMessage("怠惰"),
    "lazy_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "怠惰な思考モードテンプレート",
    ),
    "less_than_01_gb": MessageLookupByLibrary.simpleMessage("0.01 GB 未満"),
    "license": MessageLookupByLibrary.simpleMessage("オープンソースライセンス"),
    "life_span": MessageLookupByLibrary.simpleMessage("Life Span"),
    "light_mode": MessageLookupByLibrary.simpleMessage("ライトモード"),
    "line_break_rendered": MessageLookupByLibrary.simpleMessage("改行文字が表示されました"),
    "line_break_symbol_settings": MessageLookupByLibrary.simpleMessage(
      "改行記号設定",
    ),
    "load_": MessageLookupByLibrary.simpleMessage("ロード"),
    "load_data": MessageLookupByLibrary.simpleMessage("データをロード"),
    "loaded": MessageLookupByLibrary.simpleMessage("ロード済み"),
    "loading": MessageLookupByLibrary.simpleMessage("ロード中..."),
    "loading_progress_percent": m39,
    "local_folder_name": m40,
    "local_models_unverified": MessageLookupByLibrary.simpleMessage(
      "ローカルモデル（未検証）",
    ),
    "local_pth_files_section_title": MessageLookupByLibrary.simpleMessage(
      "ローカルモデルファイル",
    ),
    "local_pth_option_files_in_config": MessageLookupByLibrary.simpleMessage(
      "設定ファイルの重み",
    ),
    "local_pth_option_local_pth_files": MessageLookupByLibrary.simpleMessage(
      "ローカルモデルファイル",
    ),
    "local_pth_you_can_select": MessageLookupByLibrary.simpleMessage(
      "ローカルの .pth ファイルまたは RWKV .gguf ファイルを選択して読み込めます",
    ),
    "medium": MessageLookupByLibrary.simpleMessage("中 (110%)"),
    "memory_used": m41,
    "message_content": MessageLookupByLibrary.simpleMessage("メッセージ内容"),
    "message_in_queue": m42,
    "message_line_height": MessageLookupByLibrary.simpleMessage("メッセージ行間"),
    "message_line_height_default_hint": MessageLookupByLibrary.simpleMessage(
      "デフォルトはフォントとレンダラー本来の行間を使うため、固定の 1.0x ではありません。ここでのカスタム範囲は 1.0x から 2.0x です。",
    ),
    "message_token_count": MessageLookupByLibrary.simpleMessage("メッセージのトークン数"),
    "mimic": MessageLookupByLibrary.simpleMessage("ミミック"),
    "mlx_cache": MessageLookupByLibrary.simpleMessage("MLX/CoreML キャッシュ"),
    "mlx_cache_notice": MessageLookupByLibrary.simpleMessage(
      "MLX/CoreML キャッシュを削除すると容量を解放できますが、次回の MLX/CoreML モデル読み込みが遅くなります。",
    ),
    "mode": MessageLookupByLibrary.simpleMessage("モード"),
    "model": MessageLookupByLibrary.simpleMessage("モデル"),
    "model_configuration_not_loaded": MessageLookupByLibrary.simpleMessage(
      "モデル設定がまだ読み込まれていません。しばらくしてから再試行してください。",
    ),
    "model_import_size_mismatch": MessageLookupByLibrary.simpleMessage(
      "ファイルサイズがカタログと一致しないため、インポートしませんでした。",
    ),
    "model_item_ios18_weight_hint": MessageLookupByLibrary.simpleMessage(
      "iOS 18以降にアップグレードすると、このウェイトが使え、より速く省電力になります",
    ),
    "model_loading": MessageLookupByLibrary.simpleMessage("モデルを読み込み中..."),
    "model_output": m43,
    "model_picker_local": MessageLookupByLibrary.simpleMessage("ローカルモデル"),
    "model_picker_prebuilt": MessageLookupByLibrary.simpleMessage("量子化済みモデル"),
    "model_settings": MessageLookupByLibrary.simpleMessage("モデル設定"),
    "model_size_increased_please_open_a_new_conversation":
        MessageLookupByLibrary.simpleMessage(
          "モデルサイズが大きくなりました。会話の品質を向上させるために、新しい会話を開始してください",
        ),
    "monospace_font_setting": MessageLookupByLibrary.simpleMessage("等幅フォント設定"),
    "more": MessageLookupByLibrary.simpleMessage("その他"),
    "more_questions": MessageLookupByLibrary.simpleMessage("その他の質問"),
    "moving_files": MessageLookupByLibrary.simpleMessage("ファイルを移動中..."),
    "multi_question_continue": MessageLookupByLibrary.simpleMessage("会話を続ける"),
    "multi_question_entry_detail": MessageLookupByLibrary.simpleMessage(
      "複数の質問を同時に送信し、並列で回答を取得",
    ),
    "multi_question_input_hint": MessageLookupByLibrary.simpleMessage(
      "質問を入力...",
    ),
    "multi_question_no_answer": MessageLookupByLibrary.simpleMessage(
      "まだ回答がありません",
    ),
    "multi_question_send_all": MessageLookupByLibrary.simpleMessage("すべて送信"),
    "multi_question_title": MessageLookupByLibrary.simpleMessage("複数質問の並列処理"),
    "multi_thread": MessageLookupByLibrary.simpleMessage("マルチスレッド"),
    "my_voice": MessageLookupByLibrary.simpleMessage("私の声"),
    "neko": MessageLookupByLibrary.simpleMessage("ネコ"),
    "network_error": MessageLookupByLibrary.simpleMessage("ネットワークエラー"),
    "new_chat": MessageLookupByLibrary.simpleMessage("新しいチャット"),
    "new_chat_started": MessageLookupByLibrary.simpleMessage("新しいチャットを開始しました"),
    "new_chat_template": MessageLookupByLibrary.simpleMessage("新しいチャットテンプレート"),
    "new_chat_template_helper_text": MessageLookupByLibrary.simpleMessage(
      "これは新しい会話ごとに2つの改行で区切られて挿入されます。例：\nこんにちは、あなたは誰ですか？\n\nこんにちは、私はRWKVです。何かお手伝いできることはありますか？",
    ),
    "new_conversation": MessageLookupByLibrary.simpleMessage("新しい会話"),
    "new_game": MessageLookupByLibrary.simpleMessage("新しいゲーム"),
    "new_version_available": MessageLookupByLibrary.simpleMessage(
      "新しいバージョンが利用可能です",
    ),
    "new_version_found": MessageLookupByLibrary.simpleMessage("新バージョンが見つかりました"),
    "no_audio_file": MessageLookupByLibrary.simpleMessage("音声ファイルがありません"),
    "no_browser_windows_connected": MessageLookupByLibrary.simpleMessage(
      "接続されているブラウザウィンドウはありません",
    ),
    "no_cell_available": MessageLookupByLibrary.simpleMessage("置けるマスがありません"),
    "no_conversation_yet": MessageLookupByLibrary.simpleMessage("まだ会話はありません"),
    "no_conversations_yet": MessageLookupByLibrary.simpleMessage("まだ会話はありません"),
    "no_data": MessageLookupByLibrary.simpleMessage("データなし"),
    "no_files_in_zip": MessageLookupByLibrary.simpleMessage(
      "ZIPファイル内に有効な重みファイルが見つかりませんでした",
    ),
    "no_latest_version_info": MessageLookupByLibrary.simpleMessage(
      "最新バージョン情報がありません",
    ),
    "no_local_folders": MessageLookupByLibrary.simpleMessage(
      "モデルファイルを含むローカルフォルダをまだ追加していません",
    ),
    "no_local_pth_loaded_yet": MessageLookupByLibrary.simpleMessage(
      "読み込み済みのローカルモデルファイルはありません",
    ),
    "no_message_to_export": MessageLookupByLibrary.simpleMessage(
      "エクスポートするメッセージがありません",
    ),
    "no_model_selected": MessageLookupByLibrary.simpleMessage("モデルが選択されていません"),
    "no_puzzle": MessageLookupByLibrary.simpleMessage("数独なし"),
    "no_weight_files_guide_message": MessageLookupByLibrary.simpleMessage(
      "まだ重みファイルをダウンロードしていません。ホームページに移動してダウンロードし、アプリを体験してください。",
    ),
    "no_weight_files_guide_title": MessageLookupByLibrary.simpleMessage(
      "重みファイルがありません",
    ),
    "no_weight_files_to_export": MessageLookupByLibrary.simpleMessage(
      "エクスポートする重みファイルがありません",
    ),
    "not_all_the_same": MessageLookupByLibrary.simpleMessage("すべて同じではない"),
    "not_syncing": MessageLookupByLibrary.simpleMessage("非同期"),
    "npu_not_supported_title": m44,
    "npu_recommendation_divider": MessageLookupByLibrary.simpleMessage(
      "上の NPU モデルの選択をおすすめします",
    ),
    "number": MessageLookupByLibrary.simpleMessage("数字"),
    "nyan_nyan": MessageLookupByLibrary.simpleMessage("にゃん~~、にゃん~~"),
    "ocr_guide_text": m45,
    "ocr_title": MessageLookupByLibrary.simpleMessage("OCR"),
    "off": MessageLookupByLibrary.simpleMessage("オフ"),
    "offline_translator": MessageLookupByLibrary.simpleMessage("オフライン翻訳"),
    "offline_translator_detail": MessageLookupByLibrary.simpleMessage(
      "デバイス上でテキストを翻訳",
    ),
    "offline_translator_server": MessageLookupByLibrary.simpleMessage(
      "オフライン翻訳サーバー",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "open_containing_folder": MessageLookupByLibrary.simpleMessage(
      "保存先フォルダを開く",
    ),
    "open_database_folder": MessageLookupByLibrary.simpleMessage(
      "データベースフォルダを開く",
    ),
    "open_debug_log_panel": MessageLookupByLibrary.simpleMessage(
      "デバッグログパネルを開く",
    ),
    "open_folder": MessageLookupByLibrary.simpleMessage("フォルダを開く"),
    "open_folder_create_failed": m46,
    "open_folder_created_success": MessageLookupByLibrary.simpleMessage(
      "空のフォルダの作成に成功しました。",
    ),
    "open_folder_creating_empty": MessageLookupByLibrary.simpleMessage(
      "フォルダが存在しないため、空のフォルダを作成しています。",
    ),
    "open_folder_path_is_null": MessageLookupByLibrary.simpleMessage(
      "フォルダパスが空です。",
    ),
    "open_folder_unsupported_on_platform": m47,
    "open_official_download_page": MessageLookupByLibrary.simpleMessage(
      "公式ダウンロードページを開く",
    ),
    "open_state_panel": MessageLookupByLibrary.simpleMessage("状態パネルを開く"),
    "or_select_a_wav_file_to_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage(
          "または、RWKVにコピーさせるためにwavファイルを選択できます。",
        ),
    "or_you_can_start_a_new_empty_chat": MessageLookupByLibrary.simpleMessage(
      "または、新しい空のチャットを開始できます",
    ),
    "othello_title": MessageLookupByLibrary.simpleMessage("RWKV オセロ"),
    "other_files": MessageLookupByLibrary.simpleMessage(
      "その他のファイル (これらのファイルは期限切れまたはサポートされなくなった重みファイルであり、RWKV Chat ではもう使用されていない可能性があります)",
    ),
    "other_settings": MessageLookupByLibrary.simpleMessage("その他の設定"),
    "output": MessageLookupByLibrary.simpleMessage("出力"),
    "overseas": MessageLookupByLibrary.simpleMessage("(海外)"),
    "overwrite": MessageLookupByLibrary.simpleMessage("上書き"),
    "overwrite_file_confirmation": MessageLookupByLibrary.simpleMessage(
      "ファイルは既に存在します。上書きしますか？",
    ),
    "parameter_description": MessageLookupByLibrary.simpleMessage("パラメータ説明"),
    "parameter_description_detail": MessageLookupByLibrary.simpleMessage(
      "Temperature: 出力のランダム性を制御します。高い値（例: 0.8）はより創造的でランダムに、低い値（例: 0.2）はより集中的で決定的になります。\n\nTop P: 出力の多様性を制御します。モデルは累積確率がTop Pに達するトークンのみを考慮します。低い値（例: 0.5）は低確率の単語を無視し、関連性を高めます。\n\nPresence Penalty: トークンがテキスト内に既に出現しているかどうかに基づいてペナルティを与えます。正の値は新しいトピックについて話す可能性を高めます。\n\nFrequency Penalty: テキスト内での出現頻度に基づいてペナルティを与えます。正の値は同じ行を逐語的に繰り返す可能性を減らします。\n\nPenalty Decay: 距離に応じたペナルティの減衰を制御します。",
    ),
    "parameter_help_frequency_penalty": MessageLookupByLibrary.simpleMessage(
      "トークン（テキストの断片）の出現回数に応じて繰り返しを抑えます。頻繁に出るものほど強く抑えられます。\n\n高くする：同じ表現の繰り返しをより強く抑えます。\n低くする：繰り返しを許容しやすくなります。\n\n高すぎると文章のつながりが不自然になることがあります。",
    ),
    "parameter_help_label": m48,
    "parameter_help_max_length": MessageLookupByLibrary.simpleMessage(
      "1 回の回答で生成できるトークン数の上限です。生成される思考内容も含みます。トークンはテキストの断片で、文字数や単語数とは異なります。\n\n低くする：上限に早く達し、回答が途中で切れることがあります。\n高くする：長い出力が可能になり、時間がかかることがあります。\n\nあくまで上限なので、モデルはそれより前に終了することもあります。",
    ),
    "parameter_help_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "生成が進むにつれて、繰り返しへのペナルティが弱まる速さを調整します。\n\n低くする（例：0.990）：早く弱まり、前に出た表現を再び使いやすくなります。\n高くする（例：0.999）：ゆっくり弱まり、繰り返しを抑える効果が長く続きます。\n\nモデルが覚えておける文脈の長さは変わりません。",
    ),
    "parameter_help_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "すでに出てきたトークン（テキストの断片）を再び使う傾向を抑えます。\n\n高くする：別の表現を選びやすくなります。\n低くする：前の表現を繰り返しやすくなります。\n\n高すぎると、名前・用語・コードを繰り返す必要がある内容に影響することがあります。",
    ),
    "parameter_help_temperature": MessageLookupByLibrary.simpleMessage(
      "次のトークン（テキストの断片）を選ぶときのランダムさを調整します。\n\n低くする：定番の表現を選びやすくなります。\n高くする：表現が多様になりますが、話題からそれやすくなります。\n\n迷ったら初期値を使ってください。低くしても回答の正しさは保証されません。",
    ),
    "parameter_help_top_p": MessageLookupByLibrary.simpleMessage(
      "次に選ぶトークン（テキストの断片）の候補を絞ります。確率の高い順に、合計確率が Top P に達するまで候補を残します。\n\n低くする：候補を絞ります。\n高くする：より多様な表現を許可します。\n\n例えば 0.5 は合計確率が約 50% という意味で、語彙の半分を使うという意味ではありません。",
    ),
    "path_label": m49,
    "pause": MessageLookupByLibrary.simpleMessage("一時停止"),
    "paused_reply_edit_hint": MessageLookupByLibrary.simpleMessage(
      "回答を一時停止しました。先ほどの質問を調整する場合は、元の質問を編集して再生成すると、より正確な回答を得やすくなります。",
    ),
    "paused_reply_guidance_feature": MessageLookupByLibrary.simpleMessage(
      "回答の一時停止後に質問の修正を提案",
    ),
    "paused_reply_guidance_feature_description":
        MessageLookupByLibrary.simpleMessage(
          "回答を一時停止した後、元の質問を編集して再生成するよう案内します。",
        ),
    "penalty_decay_with_value": m50,
    "performance_test": MessageLookupByLibrary.simpleMessage("パフォーマンステスト"),
    "performance_test_description": MessageLookupByLibrary.simpleMessage(
      "速度と精度をテスト",
    ),
    "perplexity": MessageLookupByLibrary.simpleMessage("困惑度"),
    "players": MessageLookupByLibrary.simpleMessage("プレイヤー"),
    "playing_partial_generated_audio": MessageLookupByLibrary.simpleMessage(
      "部分的に生成された音声を再生中",
    ),
    "please_check_the_result": MessageLookupByLibrary.simpleMessage(
      "結果を確認してください",
    ),
    "please_enter_a_number_0_means_empty": MessageLookupByLibrary.simpleMessage(
      "数字を入力してください。0は空を意味します。",
    ),
    "please_enter_conversation_name": MessageLookupByLibrary.simpleMessage(
      "会話名を入力してください",
    ),
    "please_enter_text_to_generate_tts": MessageLookupByLibrary.simpleMessage(
      "TTS を生成するテキストを入力してください",
    ),
    "please_enter_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "難易度を入力してください",
    ),
    "please_entry_some_text_to_continue": MessageLookupByLibrary.simpleMessage(
      "続きを生成するテキストを入力してください",
    ),
    "please_grant_permission_to_use_microphone":
        MessageLookupByLibrary.simpleMessage("マイクの使用許可を付与してください"),
    "please_load_model_first": MessageLookupByLibrary.simpleMessage(
      "まずモデルをロードしてください",
    ),
    "please_manually_migrate_files": MessageLookupByLibrary.simpleMessage(
      "パスを更新しました。ファイルの移動が必要な場合は手動で行ってください。",
    ),
    "please_select_a_branch_to_continue_the_conversation":
        MessageLookupByLibrary.simpleMessage("会話を続けるにはブランチを選択してください"),
    "please_select_a_spk_or_a_wav_file": MessageLookupByLibrary.simpleMessage(
      "プリセット音声を選択するか、自分の声を録音してください",
    ),
    "please_select_a_world_type": MessageLookupByLibrary.simpleMessage(
      "タスクの種類を選択してください",
    ),
    "please_select_an_image_first": MessageLookupByLibrary.simpleMessage(
      "まず画像を選択してください",
    ),
    "please_select_an_image_from_the_following_options":
        MessageLookupByLibrary.simpleMessage("以下のオプションから画像を選択してください"),
    "please_select_application_language": MessageLookupByLibrary.simpleMessage(
      "アプリケーション言語を選択してください",
    ),
    "please_select_font_size": MessageLookupByLibrary.simpleMessage(
      "フォントサイズを選択してください",
    ),
    "please_select_model": MessageLookupByLibrary.simpleMessage("モデルを選択してください"),
    "please_select_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "難易度を選択してください",
    ),
    "please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index":
        m51,
    "please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages":
        MessageLookupByLibrary.simpleMessage(
          "すべてのメッセージに設定するサンプラーとペナルティパラメータを選択してください",
        ),
    "please_wait_for_it_to_finish": MessageLookupByLibrary.simpleMessage(
      "推論の完了を待ってください",
    ),
    "please_wait_for_the_model_to_finish_generating":
        MessageLookupByLibrary.simpleMessage("モデルの生成完了を待ってください"),
    "please_wait_for_the_model_to_generate":
        MessageLookupByLibrary.simpleMessage("モデルの生成を待ってください"),
    "please_wait_for_the_model_to_load": MessageLookupByLibrary.simpleMessage(
      "モデルのロードを待ってください",
    ),
    "power_user": MessageLookupByLibrary.simpleMessage("パワーユーザー"),
    "prebuilt": MessageLookupByLibrary.simpleMessage("プリセット"),
    "prebuilt_models_intro": MessageLookupByLibrary.simpleMessage(
      "以下は RWKV Chat が事前に量子化したモデルです",
    ),
    "prebuilt_voices": MessageLookupByLibrary.simpleMessage("プリセット音声"),
    "prefer": MessageLookupByLibrary.simpleMessage("使用"),
    "prefer_chinese": MessageLookupByLibrary.simpleMessage("中国語での推論を使用"),
    "prefill": MessageLookupByLibrary.simpleMessage("事前入力"),
    "prefill_progress_percent": m52,
    "prefill_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "プレフィル速度（1秒あたりのトークン数）",
    ),
    "prefix_bank": MessageLookupByLibrary.simpleMessage("前置きグループ"),
    "prefix_examples": MessageLookupByLibrary.simpleMessage("前置きの例"),
    "presence_penalty_with_value": m53,
    "preview": MessageLookupByLibrary.simpleMessage("プレビュー"),
    "processing_image": MessageLookupByLibrary.simpleMessage("画像を処理中..."),
    "prompt": MessageLookupByLibrary.simpleMessage("プロンプト"),
    "prompt_template": MessageLookupByLibrary.simpleMessage("プロンプトテンプレート"),
    "qq_group_1": MessageLookupByLibrary.simpleMessage("QQグループ1"),
    "qq_group_2": MessageLookupByLibrary.simpleMessage("QQグループ2"),
    "quantization": MessageLookupByLibrary.simpleMessage("量子化"),
    "question": MessageLookupByLibrary.simpleMessage("質問"),
    "question_generator": MessageLookupByLibrary.simpleMessage("質問ジェネレーター"),
    "question_generator_context_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage(
          "空欄のままにすると、RWKV が文脈に基づいて質問を生成します。",
        ),
    "question_generator_count": MessageLookupByLibrary.simpleMessage("生成数"),
    "question_generator_empty_chat_batch_hint":
        MessageLookupByLibrary.simpleMessage(
          "上の書き出しを選んでから「生成」を押すと、RWKV がそのまま聞ける質問をいくつか考えてくれます。",
        ),
    "question_generator_empty_chat_hint": MessageLookupByLibrary.simpleMessage(
      "上の書き出しを選んでから「生成」を押すと、RWKV がそのまま聞ける質問を 1 つ考えてくれます。",
    ),
    "question_generator_language_switched_hint":
        MessageLookupByLibrary.simpleMessage(
          "言語を切り替えると、上に並ぶ書き出しも一緒に切り替わります。気になるものを選んで、その続きから考えてもらいましょう。",
        ),
    "question_generator_mock_batch_description":
        MessageLookupByLibrary.simpleMessage(
          "少しヒントが欲しいときは、RWKV にいくつか質問を考えてもらいましょう。",
        ),
    "question_generator_mock_description": MessageLookupByLibrary.simpleMessage(
      "どう聞き始めればいいか迷ったら、まずは RWKV に 1 つ考えてもらいましょう。",
    ),
    "question_generator_prefix_guide": MessageLookupByLibrary.simpleMessage(
      "下の書き出しをいろいろ試すと、RWKV がその続きから質問を作ってくれます。下の入力欄を直接編集して、自分らしい書き出しにすることもできます。",
    ),
    "question_generator_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage("ここに質問の書き出しを書いてみましょう..."),
    "question_generator_prefix_required": MessageLookupByLibrary.simpleMessage(
      "先に質問の書き出しを入力してください",
    ),
    "question_generator_prefixes": MessageLookupByLibrary.simpleMessage(
      "質問の書き出し",
    ),
    "question_generator_question_action_guide":
        MessageLookupByLibrary.simpleMessage(
          "生成された質問をタップすると、チャット入力欄にそのまま入れられます。",
        ),
    "question_generator_tap_generate_hint": m54,
    "question_language": MessageLookupByLibrary.simpleMessage(
      "RWKV にこの言語で質問してほしい...",
    ),
    "queued_x": m55,
    "quick_thinking": MessageLookupByLibrary.simpleMessage("高速思考"),
    "quick_thinking_enabled": MessageLookupByLibrary.simpleMessage(
      "高速思考が有効になりました",
    ),
    "reached_bottom": MessageLookupByLibrary.simpleMessage("お楽しみに"),
    "real_time_update": MessageLookupByLibrary.simpleMessage("リアルタイム更新"),
    "reason": MessageLookupByLibrary.simpleMessage("推論"),
    "reasoning_enabled": MessageLookupByLibrary.simpleMessage("推論モード"),
    "recording_your_voice": MessageLookupByLibrary.simpleMessage("音声を録音中..."),
    "reference_source": MessageLookupByLibrary.simpleMessage("検索ソース"),
    "refresh": MessageLookupByLibrary.simpleMessage("更新"),
    "refresh_complete": MessageLookupByLibrary.simpleMessage("更新完了"),
    "refreshed": MessageLookupByLibrary.simpleMessage("更新"),
    "regenerate": MessageLookupByLibrary.simpleMessage("再生成"),
    "remaining": MessageLookupByLibrary.simpleMessage("残り時間："),
    "rename": MessageLookupByLibrary.simpleMessage("名前を変更"),
    "render_newline_directly": MessageLookupByLibrary.simpleMessage(
      "改行をそのままレンダリング",
    ),
    "render_space_symbol": MessageLookupByLibrary.simpleMessage("空白記号をレンダリング"),
    "report_an_issue_on_github": MessageLookupByLibrary.simpleMessage(
      "Githubで問題を報告",
    ),
    "reselect_model": MessageLookupByLibrary.simpleMessage("モデルを再選択"),
    "reset": MessageLookupByLibrary.simpleMessage("リセット"),
    "reset_to_default": MessageLookupByLibrary.simpleMessage("デフォルトに戻す"),
    "reset_to_default_directory": MessageLookupByLibrary.simpleMessage(
      "デフォルトディレクトリに戻しました",
    ),
    "response_style": MessageLookupByLibrary.simpleMessage("回答方法"),
    "response_style_auto_switched_to_jin": MessageLookupByLibrary.simpleMessage(
      "自動的に今スタイルへ切り替えました",
    ),
    "response_style_batch_not_supported": m56,
    "response_style_button": MessageLookupByLibrary.simpleMessage("スタイル"),
    "response_style_keep_one": MessageLookupByLibrary.simpleMessage(
      "少なくとも 1 つの応答スタイルを有効にしてください",
    ),
    "response_style_many": MessageLookupByLibrary.simpleMessage("複数スタイル"),
    "response_style_random_questions": m57,
    "response_style_random_questions_not_enough": m58,
    "response_style_route_en": MessageLookupByLibrary.simpleMessage("英語回答"),
    "response_style_route_en_detail": MessageLookupByLibrary.simpleMessage(
      "最終回答は英語のみ",
    ),
    "response_style_route_gu": MessageLookupByLibrary.simpleMessage("古"),
    "response_style_route_gu_detail": MessageLookupByLibrary.simpleMessage(
      "文語調で回答",
    ),
    "response_style_route_ja_detail": MessageLookupByLibrary.simpleMessage(
      "日本語のみ",
    ),
    "response_style_route_jin": MessageLookupByLibrary.simpleMessage("今"),
    "response_style_route_jin_detail": MessageLookupByLibrary.simpleMessage(
      "自然に直接回答",
    ),
    "response_style_route_mao": MessageLookupByLibrary.simpleMessage("猫"),
    "response_style_route_mao_detail": MessageLookupByLibrary.simpleMessage(
      "かわいい猫口調",
    ),
    "response_style_route_yue_detail": MessageLookupByLibrary.simpleMessage(
      "書き言葉の広東語",
    ),
    "restore_default": MessageLookupByLibrary.simpleMessage("デフォルトに戻す"),
    "result": MessageLookupByLibrary.simpleMessage("結果"),
    "resume": MessageLookupByLibrary.simpleMessage("再開"),
    "role_play": MessageLookupByLibrary.simpleMessage("ロールプレイ"),
    "role_play_intro": MessageLookupByLibrary.simpleMessage("お気に入りのキャラクターを演じる"),
    "runtime_log_panel": MessageLookupByLibrary.simpleMessage("実行ログパネル"),
    "russian": MessageLookupByLibrary.simpleMessage("Русский"),
    "rwkv": MessageLookupByLibrary.simpleMessage("RWKV"),
    "rwkv_chat": MessageLookupByLibrary.simpleMessage("RWKV チャット"),
    "rwkv_othello": MessageLookupByLibrary.simpleMessage("RWKV オセロ"),
    "sampler_options": MessageLookupByLibrary.simpleMessage("サンプリング設定"),
    "sampler_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "サンプリング設定（思考モード）",
    ),
    "save": MessageLookupByLibrary.simpleMessage("保存"),
    "scan_qrcode": MessageLookupByLibrary.simpleMessage("QRコードをスキャン"),
    "scanning_folder_for_pth": MessageLookupByLibrary.simpleMessage(
      "このフォルダ内の .pth ファイルと RWKV .gguf ファイルをスキャン中",
    ),
    "screen_orientation": MessageLookupByLibrary.simpleMessage("画面の向き"),
    "screen_rotation": MessageLookupByLibrary.simpleMessage("画面回転"),
    "screen_rotation_subtitle": MessageLookupByLibrary.simpleMessage(
      "縦向きと横向きのレイアウトを許可",
    ),
    "screen_width": MessageLookupByLibrary.simpleMessage("画面幅"),
    "search": MessageLookupByLibrary.simpleMessage("検索"),
    "search_breadth": MessageLookupByLibrary.simpleMessage("検索幅"),
    "search_depth": MessageLookupByLibrary.simpleMessage("検索深度"),
    "search_failed": MessageLookupByLibrary.simpleMessage("検索に失敗しました"),
    "searching": MessageLookupByLibrary.simpleMessage("検索中..."),
    "see": MessageLookupByLibrary.simpleMessage("画像Q&A"),
    "select_a_model": MessageLookupByLibrary.simpleMessage("モデルを選択"),
    "select_a_world_type": MessageLookupByLibrary.simpleMessage("タスクの種類を選択"),
    "select_all": MessageLookupByLibrary.simpleMessage("すべて選択"),
    "select_from_file": MessageLookupByLibrary.simpleMessage("画像ファイルを選択"),
    "select_from_library": MessageLookupByLibrary.simpleMessage("ライブラリから選択"),
    "select_image": MessageLookupByLibrary.simpleMessage("画像を選択"),
    "select_local_pth_file_button": MessageLookupByLibrary.simpleMessage(
      "ローカルモデルファイルを選択",
    ),
    "select_model": MessageLookupByLibrary.simpleMessage("モデルを選択"),
    "select_new_image": MessageLookupByLibrary.simpleMessage("画像を選択"),
    "select_the_decode_parameters_to_set_all_to_for_index":
        MessageLookupByLibrary.simpleMessage(
          "以下からプリセットを選択するか、「カスタム」をタップして手動で設定してください",
        ),
    "select_weights_or_local_pth_hint": MessageLookupByLibrary.simpleMessage(
      "設定ファイルの重みまたはローカルモデルファイルを選択",
    ),
    "selected_count": m59,
    "send_message_to_rwkv": MessageLookupByLibrary.simpleMessage(
      "RWKVにメッセージを送信",
    ),
    "server_error": MessageLookupByLibrary.simpleMessage("サーバーエラー"),
    "session_configuration": MessageLookupByLibrary.simpleMessage("セッション構成"),
    "set_all_batch_params": MessageLookupByLibrary.simpleMessage(
      "すべてのバッチパラメータを設定",
    ),
    "set_all_to_question_mark": MessageLookupByLibrary.simpleMessage(
      "すべて???に設定",
    ),
    "set_custom_directory": MessageLookupByLibrary.simpleMessage(
      "カスタムディレクトリを設定",
    ),
    "set_the_value_of_grid": MessageLookupByLibrary.simpleMessage("グリッドの値を設定"),
    "settings": MessageLookupByLibrary.simpleMessage("設定"),
    "share": MessageLookupByLibrary.simpleMessage("共有"),
    "share_chat": MessageLookupByLibrary.simpleMessage("チャットを共有"),
    "show_prefill_log_only": MessageLookupByLibrary.simpleMessage(
      "Prefill ログのみ表示",
    ),
    "show_stack": MessageLookupByLibrary.simpleMessage("思考チェーンスタックを表示"),
    "show_translations": MessageLookupByLibrary.simpleMessage("翻訳を表示"),
    "single_thread": MessageLookupByLibrary.simpleMessage("シングルスレッド"),
    "size_recommendation": MessageLookupByLibrary.simpleMessage(
      "少なくとも1.5Bモデルを選択することをお勧めします。より大きい2.9Bモデルの方が優れています。",
    ),
    "skip_this_version": MessageLookupByLibrary.simpleMessage("このバージョンをスキップ"),
    "small": MessageLookupByLibrary.simpleMessage("小さい (90%)"),
    "source_code": MessageLookupByLibrary.simpleMessage("ソースコード"),
    "source_text": m60,
    "space_rendered": MessageLookupByLibrary.simpleMessage("スペースが表示されました"),
    "space_symbol_settings": MessageLookupByLibrary.simpleMessage("スペース記号設定"),
    "space_symbol_style": MessageLookupByLibrary.simpleMessage("スペース記号スタイル"),
    "space_symbols_rendered": MessageLookupByLibrary.simpleMessage(
      "スペース記号が表示されました",
    ),
    "speed": MessageLookupByLibrary.simpleMessage("ダウンロード速度："),
    "start": MessageLookupByLibrary.simpleMessage("開始"),
    "start_a_new_chat": MessageLookupByLibrary.simpleMessage("新しいチャットを開始"),
    "start_a_new_chat_by_clicking_the_button_below":
        MessageLookupByLibrary.simpleMessage("下のボタンをクリックして新しいチャットを開始"),
    "start_a_new_game": MessageLookupByLibrary.simpleMessage("ゲーム開始"),
    "start_download_updates_": MessageLookupByLibrary.simpleMessage(
      "アップデートのバックグラウンドダウンロードを開始...",
    ),
    "start_service": MessageLookupByLibrary.simpleMessage("サービスを開始"),
    "start_service_and_open_browser": MessageLookupByLibrary.simpleMessage(
      "サービスを開始し、サポートされているブラウザページを開いてください。",
    ),
    "start_test": MessageLookupByLibrary.simpleMessage("テスト開始"),
    "start_testing": MessageLookupByLibrary.simpleMessage("テストを開始"),
    "start_to_chat": MessageLookupByLibrary.simpleMessage("チャットを開始"),
    "start_to_inference": MessageLookupByLibrary.simpleMessage("推論を開始"),
    "starting": MessageLookupByLibrary.simpleMessage("開始中..."),
    "state_list": MessageLookupByLibrary.simpleMessage("State リスト"),
    "state_panel": MessageLookupByLibrary.simpleMessage("状態パネル"),
    "status": MessageLookupByLibrary.simpleMessage("ステータス"),
    "stop": MessageLookupByLibrary.simpleMessage("停止"),
    "stop_service": MessageLookupByLibrary.simpleMessage("サービスを停止"),
    "stop_test": MessageLookupByLibrary.simpleMessage("テスト停止"),
    "stopping": MessageLookupByLibrary.simpleMessage("停止中..."),
    "storage_permission_not_granted": MessageLookupByLibrary.simpleMessage(
      "ストレージ権限が許可されていません",
    ),
    "str_downloading_info": MessageLookupByLibrary.simpleMessage(
      "ダウンロード %.1f% 速度 %.1fMB/s 残り %s",
    ),
    "str_model_selection_dialog_hint": MessageLookupByLibrary.simpleMessage(
      "少なくとも1.5Bモデルを選択することをお勧めします。より大きい2.9Bモデルの方が優れています。",
    ),
    "str_please_disable_battery_opt_": MessageLookupByLibrary.simpleMessage(
      "バックグラウンドでのダウンロードを許可するには、バッテリーの最適化を無効にしてください。そうしないと、他のアプリに切り替えたときにダウンロードが一時停止することがあります。",
    ),
    "str_please_select_app_mode_": MessageLookupByLibrary.simpleMessage(
      "AIとLLMの習熟度に応じてアプリモードを選択してください。",
    ),
    "style": MessageLookupByLibrary.simpleMessage("スタイル"),
    "submit": MessageLookupByLibrary.simpleMessage("送信"),
    "sudoku_easy": MessageLookupByLibrary.simpleMessage("入門"),
    "sudoku_hard": MessageLookupByLibrary.simpleMessage("エキスパート"),
    "sudoku_medium": MessageLookupByLibrary.simpleMessage("普通"),
    "suggest": MessageLookupByLibrary.simpleMessage("提案"),
    "switch_to_creative_mode_for_better_exp":
        MessageLookupByLibrary.simpleMessage(
          "より良い体験のために「クリエイティブモード」への切り替えをお勧めします",
        ),
    "syncing": MessageLookupByLibrary.simpleMessage("同期中"),
    "system_mode": MessageLookupByLibrary.simpleMessage("システムに従う"),
    "system_prompt": MessageLookupByLibrary.simpleMessage("システムプロンプト"),
    "tag_date": MessageLookupByLibrary.simpleMessage("日付"),
    "tag_day_of_week": MessageLookupByLibrary.simpleMessage("曜日"),
    "tag_time": MessageLookupByLibrary.simpleMessage("時刻"),
    "take_photo": MessageLookupByLibrary.simpleMessage("写真を撮る"),
    "target_text": m61,
    "technical_research_group": MessageLookupByLibrary.simpleMessage(
      "技術研究グループ",
    ),
    "temperature_with_value": m62,
    "test_data": MessageLookupByLibrary.simpleMessage("テストデータ"),
    "test_result": MessageLookupByLibrary.simpleMessage("テスト結果"),
    "test_results": MessageLookupByLibrary.simpleMessage("テスト結果"),
    "testing": MessageLookupByLibrary.simpleMessage("テスト中..."),
    "text": MessageLookupByLibrary.simpleMessage("テキスト"),
    "text_color": MessageLookupByLibrary.simpleMessage("文字色"),
    "text_completion_mode": MessageLookupByLibrary.simpleMessage("テキスト補完モード"),
    "the_puzzle_is_not_valid": MessageLookupByLibrary.simpleMessage("数独が無効です"),
    "theme_classic": MessageLookupByLibrary.simpleMessage("クラシック"),
    "theme_dim": MessageLookupByLibrary.simpleMessage("暗い"),
    "theme_forest": MessageLookupByLibrary.simpleMessage("松林"),
    "theme_glacier": MessageLookupByLibrary.simpleMessage("氷河"),
    "theme_light": MessageLookupByLibrary.simpleMessage("明るい"),
    "theme_lights_out": MessageLookupByLibrary.simpleMessage("黒"),
    "theme_midnight": MessageLookupByLibrary.simpleMessage("ミッドナイト"),
    "theme_paper": MessageLookupByLibrary.simpleMessage("ペーパー"),
    "theme_save_failed": MessageLookupByLibrary.simpleMessage(
      "テーマを保存できませんでした。もう一度選択してください。",
    ),
    "theme_styles": MessageLookupByLibrary.simpleMessage("テーマ"),
    "theme_styles_hint": MessageLookupByLibrary.simpleMessage(
      "アプリ全体のデザインを選択します。ライトとダークの切り替えは表示設定で行えます。",
    ),
    "then_you_can_start_to_chat_with_rwkv":
        MessageLookupByLibrary.simpleMessage("これでRWKVとのチャットを開始できます"),
    "think_button_mode_en": m63,
    "think_button_mode_en_long": m64,
    "think_button_mode_en_short": m65,
    "think_button_mode_fast": m66,
    "think_mode_selector_message": MessageLookupByLibrary.simpleMessage(
      "推論モードは、モデルの推論時のパフォーマンスに影響します",
    ),
    "think_mode_selector_recommendation": MessageLookupByLibrary.simpleMessage(
      "少なくとも「推論-速い」を選択することをおすすめします",
    ),
    "think_mode_selector_title": MessageLookupByLibrary.simpleMessage(
      "推論モードを選択してください",
    ),
    "thinking": MessageLookupByLibrary.simpleMessage("思考中..."),
    "thinking_mode_alert_footer": MessageLookupByLibrary.simpleMessage("モード"),
    "thinking_mode_auto": m67,
    "thinking_mode_button_auto": MessageLookupByLibrary.simpleMessage("自動"),
    "thinking_mode_button_en": MessageLookupByLibrary.simpleMessage("英語"),
    "thinking_mode_button_en_long": MessageLookupByLibrary.simpleMessage(
      "英語 長",
    ),
    "thinking_mode_button_en_short": MessageLookupByLibrary.simpleMessage(
      "英語 短",
    ),
    "thinking_mode_button_fast": MessageLookupByLibrary.simpleMessage("速い"),
    "thinking_mode_button_high": MessageLookupByLibrary.simpleMessage("高"),
    "thinking_mode_button_off": MessageLookupByLibrary.simpleMessage("none"),
    "thinking_mode_high": m68,
    "thinking_mode_off": m69,
    "thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "思考モードテンプレート",
    ),
    "thinking_tag_preview": MessageLookupByLibrary.simpleMessage(
      "思考過程の表示をコンパクト化",
    ),
    "thinking_tag_preview_subtitle": MessageLookupByLibrary.simpleMessage(
      "思考内容を5行のプレビューパネルで表示します",
    ),
    "thinking_tag_rendering": MessageLookupByLibrary.simpleMessage("思考タグ"),
    "this_is_the_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("これは世界で最も難しい数独です"),
    "this_model_does_not_support_batch_inference":
        MessageLookupByLibrary.simpleMessage(
          "このモデルは並列推論をサポートしていません。「batch」タグのあるモデルを選択してください",
        ),
    "thought_result": MessageLookupByLibrary.simpleMessage("思考結果"),
    "top_p_with_value": m70,
    "total_count": MessageLookupByLibrary.simpleMessage("総数"),
    "total_disk_usage": MessageLookupByLibrary.simpleMessage("ストレージ使用量"),
    "total_test_items": m71,
    "translate": MessageLookupByLibrary.simpleMessage("翻訳"),
    "translating": MessageLookupByLibrary.simpleMessage("翻訳中..."),
    "translation": MessageLookupByLibrary.simpleMessage("翻訳"),
    "translator_debug_info": MessageLookupByLibrary.simpleMessage("翻訳者デバッグ情報"),
    "tts": MessageLookupByLibrary.simpleMessage("テキスト読み上げ"),
    "tts_detail": MessageLookupByLibrary.simpleMessage("RWKVに音声を出力させる"),
    "tts_is_running_please_wait": MessageLookupByLibrary.simpleMessage(
      "TTS を実行中です。完了するまでお待ちください。",
    ),
    "tts_voice_source_file_panel_hint": MessageLookupByLibrary.simpleMessage(
      "下の音声ファイルの声で音声を生成します",
    ),
    "tts_voice_source_file_subtitle": MessageLookupByLibrary.simpleMessage(
      "RWKV にまねさせたい WAV ファイルを選択",
    ),
    "tts_voice_source_file_title": MessageLookupByLibrary.simpleMessage(
      "音声ファイル",
    ),
    "tts_voice_source_my_voice_subtitle": MessageLookupByLibrary.simpleMessage(
      "自分の声を録音して、RWKV にまねさせる",
    ),
    "tts_voice_source_my_voice_title": MessageLookupByLibrary.simpleMessage(
      "自分の声",
    ),
    "tts_voice_source_preset_subtitle": MessageLookupByLibrary.simpleMessage(
      "RWKV に組み込まれたプリセット音声から選ぶ",
    ),
    "tts_voice_source_preset_title": MessageLookupByLibrary.simpleMessage(
      "プリセット音声",
    ),
    "tts_voice_source_sheet_subtitle": MessageLookupByLibrary.simpleMessage(
      "次のいずれかの方法で音声サンプルを選択してください",
    ),
    "tts_voice_source_sheet_title": MessageLookupByLibrary.simpleMessage(
      "RWKV がまねる声を選択",
    ),
    "turn_transfer": MessageLookupByLibrary.simpleMessage("ターンの移行"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "ui_font_setting": MessageLookupByLibrary.simpleMessage("UI フォント設定"),
    "ultra_large": MessageLookupByLibrary.simpleMessage("超大 (140%)"),
    "unknown": MessageLookupByLibrary.simpleMessage("不明"),
    "unzipping": MessageLookupByLibrary.simpleMessage("展開中"),
    "update_now": MessageLookupByLibrary.simpleMessage("今すぐ更新"),
    "updated_at": MessageLookupByLibrary.simpleMessage("更新日時"),
    "use_default_line_height": MessageLookupByLibrary.simpleMessage(
      "デフォルトの行間を使う",
    ),
    "use_it_now": MessageLookupByLibrary.simpleMessage("今すぐ使用"),
    "user": MessageLookupByLibrary.simpleMessage("ユーザー："),
    "user_message_actions_panel_empty": MessageLookupByLibrary.simpleMessage(
      "このメッセージで利用できる操作はありません",
    ),
    "user_message_actions_panel_switch_branch_subtitle":
        MessageLookupByLibrary.simpleMessage("前へ / 次へ で隣接するブランチを切り替えます"),
    "user_message_actions_panel_switch_branch_title":
        MessageLookupByLibrary.simpleMessage("ブランチ切り替え"),
    "user_message_actions_panel_title": MessageLookupByLibrary.simpleMessage(
      "メッセージ操作",
    ),
    "user_message_branch_switched": MessageLookupByLibrary.simpleMessage(
      "分岐を切り替えました",
    ),
    "using_custom_directory": MessageLookupByLibrary.simpleMessage(
      "カスタムディレクトリを使用中",
    ),
    "using_default_directory": MessageLookupByLibrary.simpleMessage(
      "デフォルトディレクトリを使用中",
    ),
    "value_must_be_between_0_and_9": MessageLookupByLibrary.simpleMessage(
      "値は0から9の間である必要があります",
    ),
    "very_small": MessageLookupByLibrary.simpleMessage("非常に小さい (80%)"),
    "visual_understanding_and_ocr": MessageLookupByLibrary.simpleMessage(
      "視覚理解とOCR",
    ),
    "voice_cloning": MessageLookupByLibrary.simpleMessage("音声クローン"),
    "we_support_npu_socs": MessageLookupByLibrary.simpleMessage(
      "現在、以下の SoC チップの NPU に対応しています",
    ),
    "web_demo_backend_local_albatross": MessageLookupByLibrary.simpleMessage(
      "ローカル Albatross",
    ),
    "web_demo_backend_local_rwkv_mobile": MessageLookupByLibrary.simpleMessage(
      "ローカル RWKV Mobile",
    ),
    "web_demo_backend_official_cloud": m72,
    "web_demo_cloud": MessageLookupByLibrary.simpleMessage("クラウド"),
    "web_demo_concurrency": MessageLookupByLibrary.simpleMessage("同時実行数"),
    "web_demo_continue_editing": MessageLookupByLibrary.simpleMessage("編集を続ける"),
    "web_demo_copy_result": MessageLookupByLibrary.simpleMessage("結果をコピー"),
    "web_demo_count_penalty": MessageLookupByLibrary.simpleMessage(
      "Count Penalty",
    ),
    "web_demo_custom_prompt": MessageLookupByLibrary.simpleMessage("カスタムプロンプト"),
    "web_demo_empty_description": MessageLookupByLibrary.simpleMessage(
      "生成済みのページはまだありません。",
    ),
    "web_demo_empty_title": MessageLookupByLibrary.simpleMessage(
      "HTML グリッドを生成して候補を比較します。",
    ),
    "web_demo_endpoint_key_missing": MessageLookupByLibrary.simpleMessage(
      "公式 Web Demo エンドポイントのキーが設定されていません",
    ),
    "web_demo_failed": m73,
    "web_demo_failed_to_open_html": MessageLookupByLibrary.simpleMessage(
      "HTML を開けませんでした",
    ),
    "web_demo_generate_html_grid": MessageLookupByLibrary.simpleMessage(
      "HTML グリッドを生成",
    ),
    "web_demo_html_attached": MessageLookupByLibrary.simpleMessage(
      "選択した HTML を次のリクエストに添付しました。",
    ),
    "web_demo_html_context_ready": MessageLookupByLibrary.simpleMessage(
      "HTML コンテキストの準備ができました",
    ),
    "web_demo_html_saved": MessageLookupByLibrary.simpleMessage("HTML を保存しました"),
    "web_demo_inline_preview_unavailable": MessageLookupByLibrary.simpleMessage(
      "このプラットフォームではインラインプレビューを利用できません。",
    ),
    "web_demo_max_tokens": MessageLookupByLibrary.simpleMessage("最大トークン数"),
    "web_demo_no_html_found": MessageLookupByLibrary.simpleMessage(
      "HTML が見つかりません",
    ),
    "web_demo_no_key": MessageLookupByLibrary.simpleMessage("キーなし"),
    "web_demo_no_source_to_copy": MessageLookupByLibrary.simpleMessage(
      "コピーできるソースがありません",
    ),
    "web_demo_open_in_browser": MessageLookupByLibrary.simpleMessage("ブラウザで開く"),
    "web_demo_pages_status": m74,
    "web_demo_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "Penalty Decay",
    ),
    "web_demo_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "Presence Penalty",
    ),
    "web_demo_preset_animation": MessageLookupByLibrary.simpleMessage(
      "動物のいる森を走る車の 3D アニメーション",
    ),
    "web_demo_preset_dashboard": MessageLookupByLibrary.simpleMessage(
      "SaaS ダッシュボード",
    ),
    "web_demo_preset_product": MessageLookupByLibrary.simpleMessage("製品ページ"),
    "web_demo_preview_scale_percent": MessageLookupByLibrary.simpleMessage(
      "プレビュー倍率 %",
    ),
    "web_demo_preview_scroll_seconds": MessageLookupByLibrary.simpleMessage(
      "プレビューのスクロール秒数",
    ),
    "web_demo_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "生成する Web ページを説明してください...",
    ),
    "web_demo_response_missing_content": MessageLookupByLibrary.simpleMessage(
      "RWKV Lightning の応答にコンテンツが含まれていません",
    ),
    "web_demo_result_copied": MessageLookupByLibrary.simpleMessage(
      "結果をコピーしました",
    ),
    "web_demo_result_label": m75,
    "web_demo_save_html": MessageLookupByLibrary.simpleMessage("HTML を保存"),
    "web_demo_source_title": m76,
    "web_demo_status_complete": MessageLookupByLibrary.simpleMessage("完了"),
    "web_demo_status_live": MessageLookupByLibrary.simpleMessage("ライブ"),
    "web_demo_status_parsing": MessageLookupByLibrary.simpleMessage("解析中"),
    "web_demo_status_waiting": MessageLookupByLibrary.simpleMessage("待機中"),
    "web_demo_temperature": MessageLookupByLibrary.simpleMessage("Temperature"),
    "web_demo_tokens_and_bytes": m77,
    "web_demo_top_p": MessageLookupByLibrary.simpleMessage("Top P"),
    "web_demo_view_source": MessageLookupByLibrary.simpleMessage("ソースを表示"),
    "web_demo_waiting_for_first_tokens": MessageLookupByLibrary.simpleMessage(
      "最初のトークンを待っています...",
    ),
    "web_demo_waiting_for_html_document": MessageLookupByLibrary.simpleMessage(
      "HTML ドキュメントを待っています",
    ),
    "web_search": MessageLookupByLibrary.simpleMessage("ウェブ検索"),
    "web_search_allowance_notice": MessageLookupByLibrary.simpleMessage(
      "無料枠は変更される場合があります。制限と超過料金はサービスのアカウントと公式料金に従います。",
    ),
    "web_search_anysearch_notice": MessageLookupByLibrary.simpleMessage(
      "API キーは不要です。匿名の無料枠は IP アドレスごとに共有されます。利用枠とレート制限は AnySearch が定めます。",
    ),
    "web_search_balance": MessageLookupByLibrary.simpleMessage(
      "サービスの残高またはクレジットが不足しています。サービス側で残高を確認してから再試行してください。",
    ),
    "web_search_brave_allowance": MessageLookupByLibrary.simpleMessage(
      "毎月の無料枠：5 米ドル分の credits。検索料金は 1,000 回につき 5 米ドル。",
    ),
    "web_search_browser": MessageLookupByLibrary.simpleMessage("ブラウザー検索"),
    "web_search_browser_notice": MessageLookupByLibrary.simpleMessage(
      "デスクトップのブラウザ検索に API キーは不要です。ブラウザの準備ができていない場合は、少し待って再試行してください。",
    ),
    "web_search_deepseek_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. DeepSeek プラットフォームにログインし、API keys ページで個人キーを作成してコピーします。\n2. アカウント残高と検索の利用権限を確認します。\n3. ここにキーを貼り付け、「検証して有効化」を押します。検証に成功すると検索が有効になります。",
    ),
    "web_search_exa_allowance": MessageLookupByLibrary.simpleMessage(
      "毎月 10 米ドル分の無料 credits と登録時の 10 米ドル特典。消費量は検索・コンテンツ設定によります。",
    ),
    "web_search_firecrawl_allowance": MessageLookupByLibrary.simpleMessage(
      "無料プラン：毎月 1,000 credits、本文取得なしの検索で最大 500 回。レート制限が適用されます。",
    ),
    "web_search_generic_key_steps": MessageLookupByLibrary.simpleMessage(
      "1.「個人キーを取得」から自分のサービスアカウントにログインまたは登録します。\n2. API キーを作成し、検索権限と無料枠を確認します。\n3. ここにキーを貼り付け、「検証して有効化」を押します。検証に成功すると検索が有効になります。",
    ),
    "web_search_get_key": MessageLookupByLibrary.simpleMessage("個人キーを取得"),
    "web_search_invalid_query": MessageLookupByLibrary.simpleMessage(
      "検索語が空か、長さの上限を超えています。メッセージを短くして再試行してください。",
    ),
    "web_search_invalid_response": MessageLookupByLibrary.simpleMessage(
      "検索サービスの応答形式に対応していません。",
    ),
    "web_search_key_auto_apply": MessageLookupByLibrary.simpleMessage(
      "Bearer を付けずに個人のキーを貼り付け、「確認して有効化」を選択してください。",
    ),
    "web_search_key_configured": MessageLookupByLibrary.simpleMessage(
      "キーを設定済み",
    ),
    "web_search_key_help_title": MessageLookupByLibrary.simpleMessage(
      "キーの取得と設定",
    ),
    "web_search_link_failed": MessageLookupByLibrary.simpleMessage(
      "公式ページを開けませんでした。後でもう一度お試しください。",
    ),
    "web_search_missing_key": MessageLookupByLibrary.simpleMessage(
      "個人 API キーを入力してから、このサービスを検証して有効にしてください。",
    ),
    "web_search_no_results": MessageLookupByLibrary.simpleMessage(
      "検索結果がありません。モデルはウェブの参考資料なしで回答します。",
    ),
    "web_search_official_docs": MessageLookupByLibrary.simpleMessage("公式ガイド"),
    "web_search_optional_key_notice": MessageLookupByLibrary.simpleMessage(
      "Firecrawl はキーなしの匿名検索に対応しますが、レート制限は低くなります。任意の個人キーを設定すると自分のアカウント枠を利用できます。",
    ),
    "web_search_own_key_notice": MessageLookupByLibrary.simpleMessage(
      "自分のアカウントのキーを使用してください。利用枠と料金はそのアカウントに適用されます。RWKV Chat は共有キーを提供しません。",
    ),
    "web_search_pricing": MessageLookupByLibrary.simpleMessage("無料枠と料金"),
    "web_search_privacy_notice": MessageLookupByLibrary.simpleMessage(
      "有効にすると、現在のメッセージから抽出した検索語を選択したサービスに送信します。過去の会話は送信しません。回答はローカルの RWKV が生成します。サービス料金が発生する場合があります。",
    ),
    "web_search_provider": MessageLookupByLibrary.simpleMessage("検索サービス"),
    "web_search_quota": MessageLookupByLibrary.simpleMessage(
      "検索の利用枠を使い切りました。サービスの利用枠を確認し、回復後に再試行してください。",
    ),
    "web_search_rate_limit": MessageLookupByLibrary.simpleMessage(
      "リクエストが多すぎるか、サービスの上限に達しました。しばらく待ち、利用枠を確認してください。",
    ),
    "web_search_report_copy_all": MessageLookupByLibrary.simpleMessage(
      "4つの項目をすべてコピー",
    ),
    "web_search_report_details_action": MessageLookupByLibrary.simpleMessage(
      "詳細",
    ),
    "web_search_report_error": MessageLookupByLibrary.simpleMessage("検索エラー"),
    "web_search_report_full_response": MessageLookupByLibrary.simpleMessage(
      "完全なレスポンス",
    ),
    "web_search_report_injected_prompt": MessageLookupByLibrary.simpleMessage(
      "検索情報を追加したユーザーメッセージ（モデル入力の一部）",
    ),
    "web_search_report_input": MessageLookupByLibrary.simpleMessage(
      "3. 最終モデル入力",
    ),
    "web_search_report_input_missing": MessageLookupByLibrary.simpleMessage(
      "この回答の完全なエンジン入力は記録されていません。保存済みの検索情報付きユーザーメッセージがある場合も、入力の一部のみです。",
    ),
    "web_search_report_input_note": MessageLookupByLibrary.simpleMessage(
      "モデルへ実際に送ったメッセージ原文を送信順に表示します。",
    ),
    "web_search_report_model_batch": m78,
    "web_search_report_model_call": m79,
    "web_search_report_native_note": MessageLookupByLibrary.simpleMessage(
      "ネイティブ実行時のチャットテンプレート適用後のテキストとトークナイザー入力は記録されていません。",
    ),
    "web_search_report_output": MessageLookupByLibrary.simpleMessage(
      "4. モデル出力",
    ),
    "web_search_report_output_complete": MessageLookupByLibrary.simpleMessage(
      "生成が終了しました。",
    ),
    "web_search_report_output_empty": MessageLookupByLibrary.simpleMessage(
      "モデル出力は空です。",
    ),
    "web_search_report_output_generating": MessageLookupByLibrary.simpleMessage(
      "生成中です。以下の出力は引き続き更新されます。",
    ),
    "web_search_report_output_paused": MessageLookupByLibrary.simpleMessage(
      "停止または一時停止しました。出力が未完了の可能性があります。",
    ),
    "web_search_report_output_unavailable":
        MessageLookupByLibrary.simpleMessage("関連する回答が利用できないため、モデル出力を読み取れません。"),
    "web_search_report_query": MessageLookupByLibrary.simpleMessage("検索語"),
    "web_search_report_request": MessageLookupByLibrary.simpleMessage(
      "1. 検索リクエスト",
    ),
    "web_search_report_request_details": MessageLookupByLibrary.simpleMessage(
      "リクエストの詳細",
    ),
    "web_search_report_request_missing": MessageLookupByLibrary.simpleMessage(
      "この回答の検索リクエストは記録されていません。",
    ),
    "web_search_report_response_missing": MessageLookupByLibrary.simpleMessage(
      "この検索の完全な API レスポンスは記録されていません。保存済みの参考資料のみ表示します。",
    ),
    "web_search_report_results": MessageLookupByLibrary.simpleMessage(
      "2. 検索結果",
    ),
    "web_search_report_title": MessageLookupByLibrary.simpleMessage("検索の詳細"),
    "web_search_report_user_query": MessageLookupByLibrary.simpleMessage(
      "ユーザーメッセージ",
    ),
    "web_search_searchapi_allowance": MessageLookupByLibrary.simpleMessage(
      "登録時の試用枠：100 回の無料リクエスト。毎月更新される枠ではありません。",
    ),
    "web_search_serpapi_allowance": MessageLookupByLibrary.simpleMessage(
      "毎月の無料枠：250 回の検索。アカウントのレート制限も適用されます。",
    ),
    "web_search_serper_allowance": MessageLookupByLibrary.simpleMessage(
      "登録時の試用枠：2,500 回の無料検索。毎月更新される枠ではありません。",
    ),
    "web_search_session_key_notice": MessageLookupByLibrary.simpleMessage(
      "キーはアプリ実行中のメモリにのみ保持され、ディスクやシステムのキーチェーンには保存されません。再起動後は再入力してください。",
    ),
    "web_search_settings": MessageLookupByLibrary.simpleMessage("検索設定"),
    "web_search_tavily_allowance": MessageLookupByLibrary.simpleMessage(
      "毎月の無料枠：1,000 credits。基本検索は 1 回につき 1 credit。",
    ),
    "web_search_template": MessageLookupByLibrary.simpleMessage("ウェブ検索テンプレート"),
    "web_search_timeout": MessageLookupByLibrary.simpleMessage(
      "検索がタイムアウトしました。再試行してください。",
    ),
    "web_search_unauthorized": MessageLookupByLibrary.simpleMessage(
      "キーが無効、期限切れ、取り消し済み、または権限がありません。キーを更新するかアカウントの権限を確認してください。",
    ),
    "web_search_unavailable": MessageLookupByLibrary.simpleMessage(
      "検索を利用できません。接続を確認して再試行してください。",
    ),
    "web_search_validate_enable": MessageLookupByLibrary.simpleMessage(
      "検証して有効化",
    ),
    "web_search_validating": MessageLookupByLibrary.simpleMessage("接続を検証中…"),
    "web_search_validation_notice": MessageLookupByLibrary.simpleMessage(
      "テストクエリ「RWKV」をこのサービスに送信するため、検索枠を 1 回分消費する場合があります。検証に成功すると検索を有効にします。",
    ),
    "web_search_validation_success": MessageLookupByLibrary.simpleMessage(
      "接続の検証に成功しました。",
    ),
    "web_search_zhihu_global": MessageLookupByLibrary.simpleMessage("知乎 · ウェブ"),
    "web_search_zhihu_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. 知乎データプラットフォームにログインし、個人センターで Access Secret を生成してコピーします。\n2. 選択した検索サービスの利用権限と利用枠を確認します。\n3. ここにキーを貼り付け、「検証して有効化」を押します。検証に成功すると検索が有効になります。",
    ),
    "web_search_zhihu_site": MessageLookupByLibrary.simpleMessage("知乎 · サイト内"),
    "web_search_zhihu_site_description": MessageLookupByLibrary.simpleMessage(
      "知乎内：コミュニティの質問、回答、記事。",
    ),
    "web_search_zhihu_web_description": MessageLookupByLibrary.simpleMessage(
      "Web 全体：公式サイト、ニュース、その他の Web 情報。",
    ),
    "websocket_service_port": m80,
    "weights_mangement": MessageLookupByLibrary.simpleMessage("重みファイル管理"),
    "weights_saving_directory": MessageLookupByLibrary.simpleMessage(
      "重みファイル保存ディレクトリ",
    ),
    "welcome_to_rwkv_chat": MessageLookupByLibrary.simpleMessage(
      "RWKVチャットへようこそ",
    ),
    "welcome_to_use_rwkv": MessageLookupByLibrary.simpleMessage("RWKVへようこそ"),
    "what_is_pth_file_message": MessageLookupByLibrary.simpleMessage(
      "ローカルモデルファイルは、ダウンロードサーバーを経由せず、ローカルファイルシステムから直接読み込む重みファイルです。\n\nRWKV Chat はローカル .pth ファイルと RWKV GGUF ファイルの読み込みに対応しています。他のモデルファミリーの GGUF ファイルは読み込み可能なモデルとして表示されません。",
    ),
    "what_is_pth_file_title": MessageLookupByLibrary.simpleMessage(
      "ローカルモデルファイルとは？",
    ),
    "white": MessageLookupByLibrary.simpleMessage("白"),
    "white_score": MessageLookupByLibrary.simpleMessage("白のスコア"),
    "white_wins": MessageLookupByLibrary.simpleMessage("白の勝ち！"),
    "window_id": m81,
    "windows_architecture_mismatch_dialog_message": m82,
    "windows_architecture_mismatch_dialog_title":
        MessageLookupByLibrary.simpleMessage("アーキテクチャ不一致"),
    "windows_architecture_mismatch_warning": m83,
    "workspace_create": MessageLookupByLibrary.simpleMessage("作成と探索"),
    "workspace_data": MessageLookupByLibrary.simpleMessage("データとストレージ"),
    "workspace_tools": MessageLookupByLibrary.simpleMessage("ツール"),
    "world": MessageLookupByLibrary.simpleMessage("See"),
    "x_message_selected": MessageLookupByLibrary.simpleMessage(
      "%d件のメッセージが選択されました",
    ),
    "x_pages_found": MessageLookupByLibrary.simpleMessage("%d 件のソース"),
    "x_tabs": m84,
    "you_are_now_using": m85,
    "you_can_now_start_to_chat_with_rwkv": MessageLookupByLibrary.simpleMessage(
      "これでRWKVとのチャットを開始できます",
    ),
    "you_can_record_your_voice_and_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage("音声を録音して、RWKVにそれをコピーさせることができます。"),
    "you_can_select_a_role_to_chat": MessageLookupByLibrary.simpleMessage(
      "チャットする役割を選択できます",
    ),
    "your_device": MessageLookupByLibrary.simpleMessage("お使いのデバイス："),
    "your_voice_is_empty": MessageLookupByLibrary.simpleMessage(
      "音声データが空です。マイクを確認してください",
    ),
    "your_voice_is_too_short": MessageLookupByLibrary.simpleMessage(
      "音声が短すぎます。ボタンを長く押して音声を録音してください。",
    ),
    "zh_to_en": MessageLookupByLibrary.simpleMessage("中->英"),
  };
}
