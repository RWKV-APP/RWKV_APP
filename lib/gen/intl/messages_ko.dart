// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko locale. All the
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
  String get localeName => 'ko';

  static String m0(completed, total, passed, failed, invalid) =>
      "완료 ${completed}/${total} · 통과 ${passed} · 실패 ${failed} · 무효 ${invalid}";

  static String m1(current, total, name) =>
      "실행 중 ${current}/${total} · ${name}";

  static String m2(tools) => "도구: ${tools}";

  static String m3(turn, title) => "턴 ${turn} · ${title}";

  static String m4(dlls) =>
      "누락된 런타임 DLL: ${dlls}\n완전한 Albatross bundle을 사용하고 lib 폴더를 실행 파일과 같은 디렉터리에 두세요";

  static String m5(error) => "오류: ${error}";

  static String m6(error) => "API 서버 시작에 실패했습니다: ${error}";

  static String m7(port) => "포트 ${port}에서 API 서버를 시작했습니다";

  static String m8(count) => "병렬 × ${count}";

  static String m9(count) => "각 추론마다 ${count}개의 메시지가 생성됩니다";

  static String m10(count) => "각 추론에서 ${count}개의 결과를 생성";

  static String m11(count) => "병렬 추론: ${count}개 출력";

  static String m12(index) => "${index}번 출력 선택됨";

  static String m13(batch) => "Batch ${batch}";

  static String m14(first, last, count) => "Batch ${first}-${last} (${count}회)";

  static String m15(batch) => "Batch ${batch}";

  static String m16(count) => "Batch ${count}까지 지원";

  static String m17(batch, current, total) =>
      "Batch ${batch} · ${current}/${total}";

  static String m18(current, total, speed) =>
      "${current}/${total} · ${speed} t/s";

  static String m19(speed) => "Decode 최고값: ${speed} t/s";

  static String m20(progress, speed) => "${progress}% · ${speed} t/s";

  static String m21(prefillSpeed, decodeSpeed) =>
      "Prefill ${prefillSpeed} t/s · Decode ${decodeSpeed} t/s";

  static String m22(current, total, phase) => "${current}/${total} · ${phase}";

  static String m23(demoName) => "${demoName}을(를) 탐험해 보세요";

  static String m24(maxLength) => "대화 이름은 ${maxLength}자를 초과할 수 없습니다";

  static String m25(length) => "ctx ${length}";

  static String m26(modelName) => "현재 모델: ${modelName}";

  static String m27(current, total) => "현재 진행률: ${current}/${total}";

  static String m28(current, total) => "현재 테스트 항목 (${current}/${total})";

  static String m29(count) => "대화 ${count}개를 삭제하시겠습니까?";

  static String m30(path) => "메시지 기록은 다음 폴더에 저장됩니다:\n ${path}";

  static String m31(error) => "파일 삭제에 실패했습니다: ${error}";

  static String m32(successCount, failCount) =>
      "${successCount}개 파일 이동됨, ${failCount}개 실패";

  static String m33(value) => "Frequency Penalty: ${value}";

  static String m34(port) => "HTTP 서비스 (포트: ${port})";

  static String m35(flag, nameCN, nameEN) =>
      "${flag} ${nameCN}(${nameEN})의 목소리를 모방";

  static String m36(fileName) => "${fileName} 모방";

  static String m37(count) => "가져오기 성공: ${count} 개의 파일을 가져왔습니다";

  static String m38(commitId) => "추론 엔진 버전: ${commitId}";

  static String m39(percent) => "로딩 ${percent}%";

  static String m40(folderName) => "로컬 폴더: ${folderName}";

  static String m41(memUsed, memFree) =>
      "사용된 메모리: ${memUsed}, 남은 메모리: ${memFree}";

  static String m42(count) => "대기열에 ${count}개의 메시지가 있습니다";

  static String m43(text) => "모델 출력: ${text}";

  static String m44(socName) => "귀하의 칩 ${socName}에 대한 NPU 지원은 아직 사용할 수 없습니다";

  static String m45(takePhoto) => "${takePhoto}를 클릭하세요. RWKV가 이미지의 텍스트를 번역합니다.";

  static String m46(error) => "빈 폴더 생성 실패: ${error}";

  static String m47(os) => "현재 OS(${os})에서는 폴더 열기 작업을 지원하지 않습니다.";

  static String m48(name) => "${name} 알아보기";

  static String m49(path) => "경로: ${path}";

  static String m50(value) => "Penalty Decay: ${value}";

  static String m51(index) => "메시지 ${index}에 설정할 샘플러 및 페널티 매개변수를 선택하세요";

  static String m52(percent) => "프리필 진행률 ${percent}";

  static String m53(value) => "Presence Penalty: ${value}";

  static String m54(count) =>
      "생성을 누르면 RWKV가 고른 질문 시작을 바탕으로 최대 ${count}개의 질문 아이디어를 만들어 줍니다.";

  static String m55(count) => "대기열: ${count}";

  static String m56(count) => "이 모델은 ${count}개의 응답 스타일을 지원하지 않습니다";

  static String m57(count) => "동시에 무작위 질문 ${count}개에 답변";

  static String m58(count) => "무작위 질문 ${count}개를 만들 프리셋이 부족합니다";

  static String m59(count) => "선택됨 ${count}";

  static String m60(text) => "소스 텍스트: ${text}";

  static String m61(text) => "타겟 텍스트: ${text}";

  static String m62(value) => "Temperature: ${value}";

  static String m63(footer) => "추론${footer}-영어";

  static String m64(footer) => "추론${footer}-영어 길게";

  static String m65(footer) => "추론${footer}-영어 짧게";

  static String m66(footer) => "추론${footer}-빠름";

  static String m67(footer) => "추론${footer}-자동";

  static String m68(footer) => "추론${footer}-높음";

  static String m69(footer) => "추론${footer}-바보";

  static String m70(value) => "Top P: ${value}";

  static String m71(count) => "총 테스트 항목: ${count}";

  static String m72(model) => "공식 클라우드 ${model}";

  static String m73(error) => "Web Demo 실패: ${error}";

  static String m74(count, backend) => "${count}개 페이지 · ${backend}";

  static String m75(index) => "웹 ${index}";

  static String m76(label) => "${label} 소스";

  static String m77(tokens, bytes) => "${tokens} tokens, ${bytes} bytes";

  static String m78(index) => "병렬 대화 ${index}";

  static String m79(index) => "모델 호출 ${index}";

  static String m80(port) => "WebSocket 서비스 (포트: ${port})";

  static String m81(id) => "창 ${id}";

  static String m82(buildArchitecture, operatingSystemArchitecture, url) =>
      "현재 앱의 Build Architecture는 ${buildArchitecture}이고, Windows Operating System의 Architecture는 ${operatingSystemArchitecture}입니다.\n\n공식 다운로드 페이지에서 아키텍처에 맞는 실행 파일을 다운로드하세요:\n${url}";

  static String m83(buildArchitecture, operatingSystemArchitecture, url) =>
      "아키텍처 불일치가 감지되었습니다: 현재 앱의 Build Architecture는 ${buildArchitecture}이고, Windows Operating System의 Architecture는 ${operatingSystemArchitecture}입니다. 공식 다운로드 페이지에서 일치하는 버전을 다운로드하세요: ${url}";

  static String m84(count) => "${count}개의 탭";

  static String m85(modelName) => "현재 ${modelName}을(를) 사용 중입니다";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("정보"),
    "according_to_the_following_audio_file":
        MessageLookupByLibrary.simpleMessage("다음 오디오 파일에 따라:"),
    "accuracy": MessageLookupByLibrary.simpleMessage("정확도"),
    "adapting_more_inference_chips": MessageLookupByLibrary.simpleMessage(
      "더 많은 추론 칩에 대한 지원을 지속적으로 추가하고 있습니다. 기대해 주세요.",
    ),
    "add_local_folder": MessageLookupByLibrary.simpleMessage("로컬 폴더 추가"),
    "advance_settings": MessageLookupByLibrary.simpleMessage("고급 설정"),
    "agent_eval_active_model_unknown": MessageLookupByLibrary.simpleMessage(
      "Agent 능력 평가에서 현재 채팅 모델을 확인할 수 없습니다",
    ),
    "agent_eval_assisted_pass": MessageLookupByLibrary.simpleMessage("보조 후 통과"),
    "agent_eval_case": MessageLookupByLibrary.simpleMessage("케이스"),
    "agent_eval_completed": m0,
    "agent_eval_export": MessageLookupByLibrary.simpleMessage("보고서 내보내기"),
    "agent_eval_export_title": MessageLookupByLibrary.simpleMessage(
      "Agent 능력 평가 보고서 내보내기",
    ),
    "agent_eval_fail": MessageLookupByLibrary.simpleMessage("실패"),
    "agent_eval_invalid": MessageLookupByLibrary.simpleMessage("무효"),
    "agent_eval_mode": MessageLookupByLibrary.simpleMessage("채점 모드"),
    "agent_eval_mode_assisted": MessageLookupByLibrary.simpleMessage("보조"),
    "agent_eval_mode_assisted_description":
        MessageLookupByLibrary.simpleMessage(
          "진단을 위해 감사 기록이 남는 호스트 복구를 허용하고 엄격 점수와 보조 점수를 함께 보고합니다.",
        ),
    "agent_eval_mode_strict": MessageLookupByLibrary.simpleMessage("엄격"),
    "agent_eval_mode_strict_description": MessageLookupByLibrary.simpleMessage(
      "모델의 원시 동작을 채점합니다. 호스트 복구, 형식 변환, 잘라내기 또는 강제 도구 호출은 엄격 채점에서 실패로 처리됩니다.",
    ),
    "agent_eval_no_report": MessageLookupByLibrary.simpleMessage(
      "사용 가능한 Agent 능력 평가 보고서가 아직 없습니다",
    ),
    "agent_eval_repeats": MessageLookupByLibrary.simpleMessage("반복 횟수"),
    "agent_eval_run_all": MessageLookupByLibrary.simpleMessage("모두 실행"),
    "agent_eval_running": m1,
    "agent_eval_sandbox_description": MessageLookupByLibrary.simpleMessage(
      "평가 파일은 메모리에만 보관됩니다. 파일 실행, 테스트, AWK, 권한 및 일정은 결정론적 시뮬레이션입니다. Lua는 종료 가능한 별도 Isolate에서 2초 제한으로 실행되며 네트워크, 호스트 파일, 시스템 명령, 모듈 또는 디버그 API에 접근할 수 없습니다. 이는 프로세스 격리이며 엄격한 메모리 할당량은 아닙니다.",
    ),
    "agent_eval_sandbox_title": MessageLookupByLibrary.simpleMessage(
      "제한된 평가 샌드박스",
    ),
    "agent_eval_strict_pass": MessageLookupByLibrary.simpleMessage("통과"),
    "agent_eval_tools": m2,
    "agent_eval_turn": m3,
    "agent_local_approval_title": MessageLookupByLibrary.simpleMessage(
      "Agent가 실제 파일 변경을 요청합니다",
    ),
    "agent_local_approve": MessageLookupByLibrary.simpleMessage("한 번 승인"),
    "agent_local_chat_cancelled": MessageLookupByLibrary.simpleMessage(
      "로컬 파일 작업이 취소되었습니다.",
    ),
    "agent_local_chat_failed": MessageLookupByLibrary.simpleMessage(
      "로컬 파일 작업에 실패했습니다.",
    ),
    "agent_local_chat_running": MessageLookupByLibrary.simpleMessage(
      "요청한 로컬 파일 작업을 처리하고 있습니다…",
    ),
    "agent_local_content": MessageLookupByLibrary.simpleMessage("제안된 내용"),
    "agent_local_description": MessageLookupByLibrary.simpleMessage(
      "Agent는 선택한 폴더의 실제 UTF-8 텍스트 파일을 읽을 수 있습니다. 생성, 수정, 삭제할 때마다 승인을 기다립니다.",
    ),
    "agent_local_final_answer": MessageLookupByLibrary.simpleMessage(
      "Agent 결과",
    ),
    "agent_local_no_workspace": MessageLookupByLibrary.simpleMessage(
      "선택된 작업 공간이 없습니다",
    ),
    "agent_local_operation_create": MessageLookupByLibrary.simpleMessage("생성"),
    "agent_local_operation_delete": MessageLookupByLibrary.simpleMessage("삭제"),
    "agent_local_operation_update": MessageLookupByLibrary.simpleMessage("수정"),
    "agent_local_path": MessageLookupByLibrary.simpleMessage("상대 경로"),
    "agent_local_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "예: RWKV-Agent-Test.txt를 만들고 읽은 뒤 내용을 수정하고 검증된 결과를 보고하세요.",
    ),
    "agent_local_prompt_required": MessageLookupByLibrary.simpleMessage(
      "먼저 로컬 파일 작업을 입력하세요",
    ),
    "agent_local_reject": MessageLookupByLibrary.simpleMessage("거부"),
    "agent_local_run": MessageLookupByLibrary.simpleMessage("로컬 Agent 실행"),
    "agent_local_select_workspace": MessageLookupByLibrary.simpleMessage(
      "Agent 작업 공간 선택",
    ),
    "agent_local_select_workspace_first": MessageLookupByLibrary.simpleMessage(
      "먼저 작업 공간을 선택하고 승인하세요",
    ),
    "agent_local_title": MessageLookupByLibrary.simpleMessage(
      "실제 로컬 파일(Debug)",
    ),
    "agent_local_windows_debug_only": MessageLookupByLibrary.simpleMessage(
      "실제 로컬 Agent 파일 작업은 Windows Debug App에서만 사용할 수 있습니다",
    ),
    "agent_local_workspace_authorized": MessageLookupByLibrary.simpleMessage(
      "현재 App 세션에 작업 공간이 승인되었습니다",
    ),
    "agent_local_workspace_failed": MessageLookupByLibrary.simpleMessage(
      "선택한 작업 공간을 승인할 수 없습니다",
    ),
    "agent_test": MessageLookupByLibrary.simpleMessage("Agent 능력 평가"),
    "albatross_backend_unsupported": MessageLookupByLibrary.simpleMessage(
      "현재 Albatross 백엔드는 이 기능을 지원하지 않습니다",
    ),
    "albatross_binary": MessageLookupByLibrary.simpleMessage("바이너리"),
    "albatross_binary_compile_hint": MessageLookupByLibrary.simpleMessage(
      "Binary는 사용 중인 머신 환경에 맞게 직접 컴파일해야 할 수 있습니다. 로컬 AI Agent로 맞는 Binary를 빌드하는 것을 권장합니다.",
    ),
    "albatross_binary_config_missing": MessageLookupByLibrary.simpleMessage(
      "Albatross 바이너리 다운로드 설정이 없습니다",
    ),
    "albatross_binary_required": MessageLookupByLibrary.simpleMessage(
      "먼저 Albatross 바이너리를 선택하세요",
    ),
    "albatross_binary_tokenizer_source": MessageLookupByLibrary.simpleMessage(
      "Binary 및 Tokenizer 소스",
    ),
    "albatross_chat": MessageLookupByLibrary.simpleMessage("Albatross Chat"),
    "albatross_chat_description": MessageLookupByLibrary.simpleMessage(
      "로컬 Albatross CUDA 백엔드로 채팅",
    ),
    "albatross_checking_service": MessageLookupByLibrary.simpleMessage("확인 중"),
    "albatross_compatibility_ok": MessageLookupByLibrary.simpleMessage(
      "CUDA 백엔드 사용 가능",
    ),
    "albatross_compatibility_warning": MessageLookupByLibrary.simpleMessage(
      "CUDA 호환성이 확인되지 않음",
    ),
    "albatross_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross 연결됨",
    ),
    "albatross_connecting": MessageLookupByLibrary.simpleMessage("연결 중"),
    "albatross_copy_all_logs": MessageLookupByLibrary.simpleMessage("전체 로그 복사"),
    "albatross_cuda_not_detected": MessageLookupByLibrary.simpleMessage(
      "아직 CUDA 정보를 감지하지 못했습니다",
    ),
    "albatross_download_binary": MessageLookupByLibrary.simpleMessage(
      "바이너리 다운로드",
    ),
    "albatross_download_tokenizer": MessageLookupByLibrary.simpleMessage(
      "토크나이저 다운로드",
    ),
    "albatross_drop_files": MessageLookupByLibrary.simpleMessage(
      "exe, PTH, 토크나이저 또는 모델 폴더를 끌어오세요",
    ),
    "albatross_early_stage_notice": MessageLookupByLibrary.simpleMessage(
      "Albatross는 현재 매우 초기의 반복 개발 단계에 있습니다. 화면 표시와 사용 가능한 기능은 계속 조정될 수 있으며, 일부 플랫폼에서는 설정, 확인, 로그 같은 보조 기능만 제공합니다.",
    ),
    "albatross_endpoint": MessageLookupByLibrary.simpleMessage("엔드포인트"),
    "albatross_enter_chat": MessageLookupByLibrary.simpleMessage("채팅으로 이동"),
    "albatross_exit_code": MessageLookupByLibrary.simpleMessage("종료 코드"),
    "albatross_export_logs_txt": MessageLookupByLibrary.simpleMessage(
      "로그를 .txt로 내보내기",
    ),
    "albatross_external_service": MessageLookupByLibrary.simpleMessage(
      "외부 서비스",
    ),
    "albatross_host": MessageLookupByLibrary.simpleMessage("Host"),
    "albatross_last_error": MessageLookupByLibrary.simpleMessage("최근 오류"),
    "albatross_launch_command": MessageLookupByLibrary.simpleMessage("실행 명령"),
    "albatross_launch_config": MessageLookupByLibrary.simpleMessage("실행 설정"),
    "albatross_launch_config_hint": MessageLookupByLibrary.simpleMessage(
      "Host와 포트는 로컬 Albatross 서비스 연결에 사용되며 실행 중에는 변경할 수 없습니다",
    ),
    "albatross_launched_by_app": MessageLookupByLibrary.simpleMessage(
      "RWKV Chat에서 실행됨",
    ),
    "albatross_missing_runtime_dlls": m4,
    "albatross_model": MessageLookupByLibrary.simpleMessage("모델"),
    "albatross_model_management": MessageLookupByLibrary.simpleMessage(
      "PTH 모델",
    ),
    "albatross_model_required": MessageLookupByLibrary.simpleMessage(
      "먼저 PTH 모델을 선택하세요",
    ),
    "albatross_no_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "다운로드한 PTH 모델이 없습니다",
    ),
    "albatross_no_logs": MessageLookupByLibrary.simpleMessage("아직 로그가 없습니다"),
    "albatross_no_pth_candidates": MessageLookupByLibrary.simpleMessage(
      "사용 가능한 PTH 모델이 없습니다. 로컬 PTH 파일을 선택할 수 있습니다",
    ),
    "albatross_not_connected": MessageLookupByLibrary.simpleMessage(
      "Albatross 연결 안 됨",
    ),
    "albatross_not_selected": MessageLookupByLibrary.simpleMessage("선택 안 됨"),
    "albatross_open_resource_failed": MessageLookupByLibrary.simpleMessage(
      "리소스 링크를 열지 못했습니다",
    ),
    "albatross_parameter_hint": MessageLookupByLibrary.simpleMessage(
      "Albatross는 현재 채팅 샘플링 설정을 사용합니다",
    ),
    "albatross_parameters": MessageLookupByLibrary.simpleMessage("실행 파라미터"),
    "albatross_pick_binary": MessageLookupByLibrary.simpleMessage("바이너리 선택"),
    "albatross_pick_model_folder": MessageLookupByLibrary.simpleMessage(
      "모델 폴더 선택",
    ),
    "albatross_pick_pth": MessageLookupByLibrary.simpleMessage("PTH 선택"),
    "albatross_pick_tokenizer": MessageLookupByLibrary.simpleMessage(
      "토크나이저 선택",
    ),
    "albatross_port": MessageLookupByLibrary.simpleMessage("포트"),
    "albatross_preflight_failed": MessageLookupByLibrary.simpleMessage(
      "강조 표시된 Albatross 설정 영역을 확인하세요",
    ),
    "albatross_probe_service": MessageLookupByLibrary.simpleMessage("서비스 확인"),
    "albatross_pth_source": MessageLookupByLibrary.simpleMessage("PTH 파일"),
    "albatross_refresh_cuda_info": MessageLookupByLibrary.simpleMessage(
      "CUDA 정보 새로고침",
    ),
    "albatross_restart_runtime": MessageLookupByLibrary.simpleMessage(
      "Runtime 재시작",
    ),
    "albatross_runtime_assets": MessageLookupByLibrary.simpleMessage(
      "Runtime, 토크나이저 및 PTH 모델",
    ),
    "albatross_runtime_assets_hint": MessageLookupByLibrary.simpleMessage(
      "로컬 바이너리, 토크나이저, PTH 모델을 선택하세요",
    ),
    "albatross_runtime_logs": MessageLookupByLibrary.simpleMessage("실행 로그"),
    "albatross_runtime_management": MessageLookupByLibrary.simpleMessage(
      "Runtime 관리",
    ),
    "albatross_select_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "다운로드한 PTH 선택",
    ),
    "albatross_select_this_model": MessageLookupByLibrary.simpleMessage(
      "이 모델 선택",
    ),
    "albatross_selected_model": MessageLookupByLibrary.simpleMessage("선택됨"),
    "albatross_service_not_running": MessageLookupByLibrary.simpleMessage(
      "Albatross 서비스가 실행 중이 아닙니다",
    ),
    "albatross_start_chat": MessageLookupByLibrary.simpleMessage(
      "시작하고 채팅으로 이동",
    ),
    "albatross_stop_runtime": MessageLookupByLibrary.simpleMessage(
      "Runtime 중지",
    ),
    "albatross_system_info": MessageLookupByLibrary.simpleMessage("현재 컴퓨터"),
    "albatross_tokenizer": MessageLookupByLibrary.simpleMessage("토크나이저"),
    "albatross_tokenizer_config_missing": MessageLookupByLibrary.simpleMessage(
      "Albatross 토크나이저 다운로드 설정이 없습니다",
    ),
    "albatross_tokenizer_required": MessageLookupByLibrary.simpleMessage(
      "먼저 토크나이저를 선택하세요",
    ),
    "albatross_use_downloaded_pth": MessageLookupByLibrary.simpleMessage(
      "다운로드한 PTH 사용",
    ),
    "all": MessageLookupByLibrary.simpleMessage("모두"),
    "all_done": MessageLookupByLibrary.simpleMessage("모두 완료"),
    "all_prompt": MessageLookupByLibrary.simpleMessage("모든 프롬프트"),
    "all_the_same": MessageLookupByLibrary.simpleMessage("모두 같음"),
    "allow_background_downloads": MessageLookupByLibrary.simpleMessage(
      "백그라운드 다운로드 허용",
    ),
    "already_using_this_directory": MessageLookupByLibrary.simpleMessage(
      "이미 이 디렉토리를 사용 중입니다",
    ),
    "analysing_result": MessageLookupByLibrary.simpleMessage("검색 결과 분석 중"),
    "api_server": MessageLookupByLibrary.simpleMessage("API 서버"),
    "api_server_active_request_no": MessageLookupByLibrary.simpleMessage(
      "진행 중인 요청: 없음",
    ),
    "api_server_active_request_stopped": MessageLookupByLibrary.simpleMessage(
      "진행 중인 요청을 중지했습니다",
    ),
    "api_server_active_request_yes": MessageLookupByLibrary.simpleMessage(
      "진행 중인 요청: 있음",
    ),
    "api_server_android_foreground_hint": MessageLookupByLibrary.simpleMessage(
      "앱을 전면에 유지하고 컴퓨터와 휴대폰을 같은 Wi-Fi에 연결하세요.",
    ),
    "api_server_chat_empty_hint": MessageLookupByLibrary.simpleMessage(
      "API를 테스트하려면 메시지를 보내세요",
    ),
    "api_server_chat_error": m5,
    "api_server_chat_input_hint": MessageLookupByLibrary.simpleMessage(
      "메시지를 입력하세요...",
    ),
    "api_server_chat_test": MessageLookupByLibrary.simpleMessage("채팅 테스트"),
    "api_server_curl_hint": MessageLookupByLibrary.simpleMessage("사용 예시"),
    "api_server_description": MessageLookupByLibrary.simpleMessage(
      "OpenAI 호환 로컬 서버 시작",
    ),
    "api_server_docs": MessageLookupByLibrary.simpleMessage("API 문서"),
    "api_server_failed_to_start": m6,
    "api_server_logs": MessageLookupByLibrary.simpleMessage("요청 로그"),
    "api_server_no_active_request": MessageLookupByLibrary.simpleMessage(
      "진행 중인 요청이 없습니다",
    ),
    "api_server_no_lan_address": MessageLookupByLibrary.simpleMessage(
      "컴퓨터에서 사용할 수 있는 LAN 주소를 찾지 못했습니다",
    ),
    "api_server_no_model": MessageLookupByLibrary.simpleMessage("모델 미로드"),
    "api_server_open_dashboard": MessageLookupByLibrary.simpleMessage(
      "대시보드 열기",
    ),
    "api_server_port": MessageLookupByLibrary.simpleMessage("포트"),
    "api_server_request_count": MessageLookupByLibrary.simpleMessage("요청 수"),
    "api_server_running": MessageLookupByLibrary.simpleMessage("서버 실행 중"),
    "api_server_select_model_first": MessageLookupByLibrary.simpleMessage(
      "먼저 채팅 모델을 선택하세요",
    ),
    "api_server_send": MessageLookupByLibrary.simpleMessage("보내기"),
    "api_server_start": MessageLookupByLibrary.simpleMessage("서버 시작"),
    "api_server_started_on_port": m7,
    "api_server_starting": MessageLookupByLibrary.simpleMessage("서버 시작 중"),
    "api_server_stop": MessageLookupByLibrary.simpleMessage("서버 중지"),
    "api_server_stopped": MessageLookupByLibrary.simpleMessage("서버 중지됨"),
    "api_server_url": MessageLookupByLibrary.simpleMessage("서버 URL"),
    "app_is_already_up_to_date": MessageLookupByLibrary.simpleMessage(
      "앱이 이미 최신 버전입니다",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("외관"),
    "appearance_mode": MessageLookupByLibrary.simpleMessage("외관 모드"),
    "application_cache_cleared": MessageLookupByLibrary.simpleMessage(
      "캐시를 지웠습니다. 완전히 적용하려면 앱을 다시 시작하세요.",
    ),
    "application_internal_test_group": MessageLookupByLibrary.simpleMessage(
      "응용 프로그램 내부 테스트 그룹",
    ),
    "application_language": MessageLookupByLibrary.simpleMessage("응용 프로그램 언어"),
    "application_mode": MessageLookupByLibrary.simpleMessage("애플리케이션 모드"),
    "application_settings": MessageLookupByLibrary.simpleMessage("응용 프로그램 설정"),
    "apply": MessageLookupByLibrary.simpleMessage("적용"),
    "are_you_sure_you_want_to_delete_this_model":
        MessageLookupByLibrary.simpleMessage("이 모델을 삭제하시겠습니까?"),
    "ask": MessageLookupByLibrary.simpleMessage("질문"),
    "ask_me_anything": MessageLookupByLibrary.simpleMessage("무엇이든 물어보세요..."),
    "assistant": MessageLookupByLibrary.simpleMessage("RWKV:"),
    "auto": MessageLookupByLibrary.simpleMessage("자동"),
    "auto_detect": MessageLookupByLibrary.simpleMessage("자동 감지"),
    "back_to_chat": MessageLookupByLibrary.simpleMessage("채팅으로 돌아가기"),
    "background_color": MessageLookupByLibrary.simpleMessage("배경 색상"),
    "balanced": MessageLookupByLibrary.simpleMessage("균형"),
    "batch_completion": MessageLookupByLibrary.simpleMessage("배치 완성"),
    "batch_completion_settings": MessageLookupByLibrary.simpleMessage(
      "배치 완성 설정",
    ),
    "batch_inference": MessageLookupByLibrary.simpleMessage("병렬 추론"),
    "batch_inference_button": m8,
    "batch_inference_count": MessageLookupByLibrary.simpleMessage("병렬 추론 수"),
    "batch_inference_count_detail": m9,
    "batch_inference_count_detail_2": m10,
    "batch_inference_detail": MessageLookupByLibrary.simpleMessage(
      "병렬 추론을 활성화하면 RWKV가 동시에 여러 답변을 생성할 수 있습니다",
    ),
    "batch_inference_enable_or_not": MessageLookupByLibrary.simpleMessage(
      "병렬 추론 활성화 또는 비활성화",
    ),
    "batch_inference_running": m11,
    "batch_inference_selected": m12,
    "batch_inference_settings": MessageLookupByLibrary.simpleMessage(
      "병렬 추론 설정",
    ),
    "batch_inference_short": MessageLookupByLibrary.simpleMessage("병렬"),
    "batch_inference_width": MessageLookupByLibrary.simpleMessage("메시지 표시 너비"),
    "batch_inference_width_2": MessageLookupByLibrary.simpleMessage("결과 표시 너비"),
    "batch_inference_width_detail": MessageLookupByLibrary.simpleMessage(
      "병렬 추론 각 메시지 너비",
    ),
    "batch_inference_width_detail_2": MessageLookupByLibrary.simpleMessage(
      "각 결과의 너비",
    ),
    "beginner": MessageLookupByLibrary.simpleMessage("초보자"),
    "below_are_your_local_folders": MessageLookupByLibrary.simpleMessage(
      "아래는 로컬 폴더입니다",
    ),
    "benchmark": MessageLookupByLibrary.simpleMessage("벤치마크"),
    "benchmark_batch": m13,
    "benchmark_batch_not_supported_by_model":
        MessageLookupByLibrary.simpleMessage("모델에서 지원하지 않음"),
    "benchmark_batch_plan_range": m14,
    "benchmark_batch_plan_single": MessageLookupByLibrary.simpleMessage(
      "Batch 1",
    ),
    "benchmark_batch_result": m15,
    "benchmark_batch_supported_up_to": m16,
    "benchmark_batch_waiting_for_backend": MessageLookupByLibrary.simpleMessage(
      "백엔드 정보 대기 중",
    ),
    "benchmark_best_bw": MessageLookupByLibrary.simpleMessage("최고 대역폭"),
    "benchmark_best_decode": MessageLookupByLibrary.simpleMessage("최고 Decode"),
    "benchmark_best_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "최고 Decode / Batch",
    ),
    "benchmark_best_flops": MessageLookupByLibrary.simpleMessage("최고 FLOPS"),
    "benchmark_current": MessageLookupByLibrary.simpleMessage("현재"),
    "benchmark_current_batch": m17,
    "benchmark_decode_per_batch": MessageLookupByLibrary.simpleMessage(
      "Decode / Batch",
    ),
    "benchmark_decode_progress_speed": m18,
    "benchmark_info_app_version": MessageLookupByLibrary.simpleMessage("앱 버전"),
    "benchmark_info_backend": MessageLookupByLibrary.simpleMessage("백엔드"),
    "benchmark_info_build_mode": MessageLookupByLibrary.simpleMessage("빌드 모드"),
    "benchmark_info_cpu_name": MessageLookupByLibrary.simpleMessage("CPU"),
    "benchmark_info_device_model": MessageLookupByLibrary.simpleMessage(
      "기기 모델",
    ),
    "benchmark_info_file_size": MessageLookupByLibrary.simpleMessage("파일 크기"),
    "benchmark_info_gpu_name": MessageLookupByLibrary.simpleMessage("GPU"),
    "benchmark_info_os": MessageLookupByLibrary.simpleMessage("OS"),
    "benchmark_info_os_version": MessageLookupByLibrary.simpleMessage("OS 버전"),
    "benchmark_info_soc_brand": MessageLookupByLibrary.simpleMessage("SoC 브랜드"),
    "benchmark_info_soc_name": MessageLookupByLibrary.simpleMessage("SoC 이름"),
    "benchmark_info_total_memory": MessageLookupByLibrary.simpleMessage(
      "전체 메모리",
    ),
    "benchmark_info_total_vram": MessageLookupByLibrary.simpleMessage(
      "전체 VRAM",
    ),
    "benchmark_peak_decode": m19,
    "benchmark_plan": MessageLookupByLibrary.simpleMessage("테스트 계획"),
    "benchmark_progress": MessageLookupByLibrary.simpleMessage("벤치마크 진행률"),
    "benchmark_progress_speed": m20,
    "benchmark_result": MessageLookupByLibrary.simpleMessage("벤치마크 결과"),
    "benchmark_result_speed_line": m21,
    "benchmark_run": MessageLookupByLibrary.simpleMessage("실행"),
    "benchmark_run_status": m22,
    "benchmark_support": MessageLookupByLibrary.simpleMessage("지원 상태"),
    "benchmark_total_decode": MessageLookupByLibrary.simpleMessage("전체 Decode"),
    "black": MessageLookupByLibrary.simpleMessage("흑"),
    "black_score": MessageLookupByLibrary.simpleMessage("흑 점수"),
    "black_wins": MessageLookupByLibrary.simpleMessage("흑이 이겼습니다!"),
    "bot_message_edited": MessageLookupByLibrary.simpleMessage(
      "봇 메시지가 편집되었습니다. 이제 새 메시지를 보낼 수 있습니다.",
    ),
    "branch_switcher_tooltip_first": MessageLookupByLibrary.simpleMessage(
      "이미 첫 번째 메시지입니다",
    ),
    "branch_switcher_tooltip_last": MessageLookupByLibrary.simpleMessage(
      "이미 마지막 메시지입니다",
    ),
    "branch_switcher_tooltip_next": MessageLookupByLibrary.simpleMessage(
      "다음 메시지",
    ),
    "branch_switcher_tooltip_prev": MessageLookupByLibrary.simpleMessage(
      "이전 메시지",
    ),
    "browser_status": MessageLookupByLibrary.simpleMessage("브라우저 상태"),
    "cached_translations_disk": MessageLookupByLibrary.simpleMessage(
      "캐시된 번역 (디스크)",
    ),
    "cached_translations_memory": MessageLookupByLibrary.simpleMessage(
      "캐시된 번역 (메모리)",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("카메라"),
    "can_not_generate": MessageLookupByLibrary.simpleMessage("생성할 수 없음"),
    "cancel": MessageLookupByLibrary.simpleMessage("취소"),
    "cancel_all_selection": MessageLookupByLibrary.simpleMessage("모두 선택 취소"),
    "cancel_download": MessageLookupByLibrary.simpleMessage("다운로드 취소"),
    "cancel_update": MessageLookupByLibrary.simpleMessage("지금은 업데이트 안 함"),
    "change": MessageLookupByLibrary.simpleMessage("변경"),
    "change_selected_image": MessageLookupByLibrary.simpleMessage("이미지 변경"),
    "chat": MessageLookupByLibrary.simpleMessage("채팅"),
    "chat_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "클립보드에 복사되었습니다",
    ),
    "chat_empty_message": MessageLookupByLibrary.simpleMessage(
      "메시지 내용을 입력해주세요",
    ),
    "chat_history": MessageLookupByLibrary.simpleMessage("채팅 기록"),
    "chat_mode": MessageLookupByLibrary.simpleMessage("채팅 모드"),
    "chat_model_name": MessageLookupByLibrary.simpleMessage("모델 이름"),
    "chat_please_select_a_model": MessageLookupByLibrary.simpleMessage(
      "모델을 선택해주세요",
    ),
    "chat_resume": MessageLookupByLibrary.simpleMessage("계속"),
    "chat_title": MessageLookupByLibrary.simpleMessage("RWKV 채팅"),
    "chat_welcome_to_use": m23,
    "chat_with_rwkv_model": MessageLookupByLibrary.simpleMessage("RWKV 모델과 채팅"),
    "chat_you_need_download_model_if_you_want_to_use_it":
        MessageLookupByLibrary.simpleMessage("사용하려면 먼저 모델을 다운로드해야 합니다"),
    "chatting": MessageLookupByLibrary.simpleMessage("채팅 중"),
    "check_for_updates": MessageLookupByLibrary.simpleMessage("업데이트 확인"),
    "chinese": MessageLookupByLibrary.simpleMessage("중국어"),
    "chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "중국어 사고 모드 템플릿",
    ),
    "chinese_translation_result": MessageLookupByLibrary.simpleMessage(
      "중국어 번역 결과",
    ),
    "chinese_web_search_template": MessageLookupByLibrary.simpleMessage(
      "중국어 웹 검색 템플릿",
    ),
    "choose_prebuilt_character": MessageLookupByLibrary.simpleMessage(
      "사전 정의된 캐릭터 선택",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("지우기"),
    "clear_application_cache": MessageLookupByLibrary.simpleMessage("캐시 지우기"),
    "clear_application_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "앱 설정과 로컬 구성 캐시를 지우시겠습니까? 채팅 기록, 내보낸 파일, 가중치 파일은 삭제되지 않습니다. 사용자 지정 모델 폴더 연결은 유지됩니다.",
    ),
    "clear_memory_cache": MessageLookupByLibrary.simpleMessage("메모리 캐시 지우기"),
    "clear_text": MessageLookupByLibrary.simpleMessage("텍스트 지우기"),
    "click_here_to_select_a_new_model": MessageLookupByLibrary.simpleMessage(
      "여기를 클릭하여 새 모델 선택",
    ),
    "click_here_to_start_a_new_chat": MessageLookupByLibrary.simpleMessage(
      "여기를 클릭하여 새 채팅 시작",
    ),
    "click_plus_add_local_folder": MessageLookupByLibrary.simpleMessage(
      "+ 를 클릭하여 로컬 폴더를 추가하세요. RWKV Chat 이 해당 폴더의 .pth 파일과 RWKV .gguf 파일을 스캔하여 로드 가능한 가중치로 표시합니다",
    ),
    "click_plus_to_add_more_folders": MessageLookupByLibrary.simpleMessage(
      "+ 를 클릭하여 로컬 폴더 추가",
    ),
    "click_to_load_image": MessageLookupByLibrary.simpleMessage(
      "이미지를 로드하려면 클릭하세요",
    ),
    "click_to_select_model": MessageLookupByLibrary.simpleMessage(
      "모델 선택을 클릭하세요",
    ),
    "close": MessageLookupByLibrary.simpleMessage("닫기"),
    "code_copied_to_clipboard": MessageLookupByLibrary.simpleMessage(
      "코드가 클립보드에 복사되었습니다",
    ),
    "colon": MessageLookupByLibrary.simpleMessage(": "),
    "color_theme_follow_system": MessageLookupByLibrary.simpleMessage(
      "색상 테마 시스템 설정 따르기",
    ),
    "completion": MessageLookupByLibrary.simpleMessage("완성"),
    "completion_mode": MessageLookupByLibrary.simpleMessage("완성 모드"),
    "completion_options": MessageLookupByLibrary.simpleMessage("생성 설정"),
    "completion_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "생성 설정(생각 모드)",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("확인"),
    "confirm_delete_file_message": MessageLookupByLibrary.simpleMessage(
      "이 파일은 로컬 디스크에서 영구적으로 삭제됩니다",
    ),
    "confirm_delete_file_title": MessageLookupByLibrary.simpleMessage(
      "이 파일을 삭제하시겠습니까?",
    ),
    "confirm_forget_location_message": MessageLookupByLibrary.simpleMessage(
      "잊으면 이 폴더는 로컬 폴더 목록에 더 이상 표시되지 않습니다",
    ),
    "confirm_forget_location_title": MessageLookupByLibrary.simpleMessage(
      "이 위치를 잊으시겠습니까?",
    ),
    "continue2": MessageLookupByLibrary.simpleMessage("이어 쓰기"),
    "continue_download": MessageLookupByLibrary.simpleMessage("다운로드 계속"),
    "continue_using_smaller_model": MessageLookupByLibrary.simpleMessage(
      "더 작은 모델 계속 사용",
    ),
    "conversation_management": MessageLookupByLibrary.simpleMessage("관리"),
    "conversation_name_cannot_be_empty": MessageLookupByLibrary.simpleMessage(
      "대화 이름은 비워둘 수 없습니다",
    ),
    "conversation_name_cannot_be_longer_than_30_characters": m24,
    "conversation_token_count": MessageLookupByLibrary.simpleMessage(
      "현재 대화 토큰 수",
    ),
    "conversation_token_limit_hint_short": MessageLookupByLibrary.simpleMessage(
      "새 대화 시작 권장",
    ),
    "conversation_token_limit_recommend_new_chat":
        MessageLookupByLibrary.simpleMessage(
          "현재 대화가 8,000 토큰을 초과했습니다. 새 대화를 시작하는 것을 권장합니다.",
        ),
    "conversations": MessageLookupByLibrary.simpleMessage("대화"),
    "copy_code": MessageLookupByLibrary.simpleMessage("코드 복사"),
    "copy_text": MessageLookupByLibrary.simpleMessage("텍스트 복사"),
    "correct_count": MessageLookupByLibrary.simpleMessage("정답 수"),
    "create_a_new_one_by_clicking_the_button_above":
        MessageLookupByLibrary.simpleMessage("위 버튼을 클릭하여 새로 생성"),
    "created_at": MessageLookupByLibrary.simpleMessage("생성 시간"),
    "creative_recommended": MessageLookupByLibrary.simpleMessage("창의적 (추천)"),
    "creative_recommended_short": MessageLookupByLibrary.simpleMessage("창의적"),
    "ctx_length_label": m25,
    "current_folder_has_no_local_models": MessageLookupByLibrary.simpleMessage(
      "이 폴더에 Chat에서 사용할 수 있는 로컬 모델이 없습니다",
    ),
    "current_model": m26,
    "current_model_from_latest_json_not_pth":
        MessageLookupByLibrary.simpleMessage(
          "현재 모델은 latest.json 설정에서 로드되었으며 로컬 모델 파일은 로드되지 않았습니다",
        ),
    "current_progress": m27,
    "current_task_tab_id": MessageLookupByLibrary.simpleMessage("현재 작업 탭 ID"),
    "current_task_text_length": MessageLookupByLibrary.simpleMessage(
      "현재 작업 텍스트 길이",
    ),
    "current_task_url": MessageLookupByLibrary.simpleMessage("현재 작업 URL"),
    "current_test_item": m28,
    "current_turn": MessageLookupByLibrary.simpleMessage("현재 차례"),
    "current_version": MessageLookupByLibrary.simpleMessage("현재 버전"),
    "custom_difficulty": MessageLookupByLibrary.simpleMessage("맞춤 난이도"),
    "custom_directory_set": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 디렉토리가 설정되었습니다",
    ),
    "dark_mode": MessageLookupByLibrary.simpleMessage("다크 모드"),
    "dark_mode_theme": MessageLookupByLibrary.simpleMessage("다크 모드 테마"),
    "decode": MessageLookupByLibrary.simpleMessage("디코딩"),
    "decode_param": MessageLookupByLibrary.simpleMessage("디코딩 매개변수"),
    "decode_param_comprehensive": MessageLookupByLibrary.simpleMessage(
      "종합 (시도해 볼 만함)",
    ),
    "decode_param_comprehensive_short": MessageLookupByLibrary.simpleMessage(
      "종합",
    ),
    "decode_param_conservative": MessageLookupByLibrary.simpleMessage(
      "보수적 (수학 및 코드에 적합)",
    ),
    "decode_param_conservative_short": MessageLookupByLibrary.simpleMessage(
      "보수적",
    ),
    "decode_param_creative": MessageLookupByLibrary.simpleMessage(
      "창의적 (글쓰기에 적합, 반복 감소)",
    ),
    "decode_param_creative_short": MessageLookupByLibrary.simpleMessage("창의적"),
    "decode_param_custom": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 (수동 설정)",
    ),
    "decode_param_custom_short": MessageLookupByLibrary.simpleMessage("사용자 지정"),
    "decode_param_default_": MessageLookupByLibrary.simpleMessage(
      "기본값 (기본 설정)",
    ),
    "decode_param_default_short": MessageLookupByLibrary.simpleMessage("기본값"),
    "decode_param_fixed": MessageLookupByLibrary.simpleMessage("고정 (가장 보수적)"),
    "decode_param_fixed_short": MessageLookupByLibrary.simpleMessage("고정"),
    "decode_param_fixed_warning": MessageLookupByLibrary.simpleMessage(
      "고정 모드는 모델 출력을 매우 보수적으로 만들고 다양성을 낮춥니다. 의도에 맞는지 확인해 주세요.",
    ),
    "decode_param_select_message": MessageLookupByLibrary.simpleMessage(
      "디코딩 매개변수를 통해 RWKV의 출력 스타일을 제어할 수 있습니다",
    ),
    "decode_param_select_title": MessageLookupByLibrary.simpleMessage(
      "디코딩 매개변수를 선택하세요",
    ),
    "decode_params_for_each_message": MessageLookupByLibrary.simpleMessage(
      "각 메시지의 디코딩 매개변수",
    ),
    "decode_params_for_each_message_detail":
        MessageLookupByLibrary.simpleMessage(
          "배치 추론에서 각 메시지의 디코딩 매개변수입니다. 클릭하여 편집할 수 있습니다.",
        ),
    "decode_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "디코딩 속도(초당 토큰 수)",
    ),
    "default_font": MessageLookupByLibrary.simpleMessage("기본값"),
    "delete": MessageLookupByLibrary.simpleMessage("삭제"),
    "delete_all": MessageLookupByLibrary.simpleMessage("모두 삭제"),
    "delete_branch_confirmation_message": MessageLookupByLibrary.simpleMessage(
      "이 작업은 위험합니다. 현재 메시지와 모든 하위 노드를 영구적으로 삭제하고, 관련 데이터베이스 기록도 함께 삭제합니다. 이 작업은 되돌릴 수 없습니다. 계속하시겠습니까?",
    ),
    "delete_branch_title": MessageLookupByLibrary.simpleMessage("현재 메시지 삭제"),
    "delete_conversation": MessageLookupByLibrary.simpleMessage("대화 삭제"),
    "delete_conversation_message": MessageLookupByLibrary.simpleMessage(
      "대화를 삭제하시겠습니까?",
    ),
    "delete_conversations_failed": MessageLookupByLibrary.simpleMessage(
      "대화 삭제에 실패했습니다",
    ),
    "delete_conversations_message": m29,
    "delete_current_branch": MessageLookupByLibrary.simpleMessage("현재 메시지 삭제"),
    "delete_finished": MessageLookupByLibrary.simpleMessage("삭제가 완료되었습니다"),
    "delete_mlx_cache_confirmation": MessageLookupByLibrary.simpleMessage(
      "이 MLX/CoreML 캐시를 삭제하시겠습니까?",
    ),
    "difficulty": MessageLookupByLibrary.simpleMessage("난이도"),
    "difficulty_must_be_greater_than_0": MessageLookupByLibrary.simpleMessage(
      "난이도는 0보다 커야 합니다",
    ),
    "difficulty_must_be_less_than_81": MessageLookupByLibrary.simpleMessage(
      "난이도는 81보다 작아야 합니다",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("비활성화됨"),
    "discord": MessageLookupByLibrary.simpleMessage("Discord"),
    "display": MessageLookupByLibrary.simpleMessage("디스플레이 설정"),
    "dont_ask_again": MessageLookupByLibrary.simpleMessage("다시 묻지 않음"),
    "download_all": MessageLookupByLibrary.simpleMessage("모두 다운로드"),
    "download_all_missing": MessageLookupByLibrary.simpleMessage(
      "누락된 파일 모두 다운로드",
    ),
    "download_app": MessageLookupByLibrary.simpleMessage("앱 다운로드"),
    "download_failed": MessageLookupByLibrary.simpleMessage("다운로드 실패"),
    "download_from_browser": MessageLookupByLibrary.simpleMessage(
      "브라우저에서 다운로드",
    ),
    "download_missing": MessageLookupByLibrary.simpleMessage("누락된 파일 다운로드"),
    "download_model": MessageLookupByLibrary.simpleMessage("모델 다운로드"),
    "download_now": MessageLookupByLibrary.simpleMessage("지금 다운로드"),
    "download_server_": MessageLookupByLibrary.simpleMessage(
      "다운로드 서버 (어떤 것이 빠른지 시도해보세요)",
    ),
    "download_source": MessageLookupByLibrary.simpleMessage("다운로드 소스"),
    "downloading": MessageLookupByLibrary.simpleMessage("다운로드 중"),
    "drag_local_model_file_to_add_folder": MessageLookupByLibrary.simpleMessage(
      ".pth 파일, RWKV .gguf 파일 또는 폴더를 여기로 드래그하면 해당 폴더를 스캔 경로에 추가합니다",
    ),
    "draw": MessageLookupByLibrary.simpleMessage("무승부!"),
    "dump_see_files": MessageLookupByLibrary.simpleMessage("자동 덤프 메시지 기록"),
    "dump_see_files_alert_message": m30,
    "dump_see_files_subtitle": MessageLookupByLibrary.simpleMessage(
      "알고리즘 개선에 도움을 주세요",
    ),
    "dump_started": MessageLookupByLibrary.simpleMessage("자동 덤프가 시작되었습니다"),
    "dump_stopped": MessageLookupByLibrary.simpleMessage("자동 덤프가 중지되었습니다"),
    "edit": MessageLookupByLibrary.simpleMessage("편집"),
    "edit_original_question": MessageLookupByLibrary.simpleMessage("원래 질문 수정"),
    "editing": MessageLookupByLibrary.simpleMessage("편집 중"),
    "en_to_zh": MessageLookupByLibrary.simpleMessage("영->중"),
    "enable_system_proxy": MessageLookupByLibrary.simpleMessage("시스템 프록시 사용"),
    "enabled": MessageLookupByLibrary.simpleMessage("활성화됨"),
    "end": MessageLookupByLibrary.simpleMessage("끝"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "english_translation_result": MessageLookupByLibrary.simpleMessage(
      "영어 번역 결과",
    ),
    "ensure_you_have_enough_memory_to_load_the_model":
        MessageLookupByLibrary.simpleMessage(
          "기기 메모리가 충분한지 확인하세요. 그렇지 않으면 앱이 충돌할 수 있습니다.",
        ),
    "enter_text_to_expand": MessageLookupByLibrary.simpleMessage(
      "이어 쓸 텍스트를 입력하세요",
    ),
    "enter_text_to_translate": MessageLookupByLibrary.simpleMessage(
      "번역할 텍스트 입력...",
    ),
    "escape_characters_rendered": MessageLookupByLibrary.simpleMessage(
      "새로운 줄 문자가 표시되었습니다",
    ),
    "exit_editing": MessageLookupByLibrary.simpleMessage("편집 종료"),
    "experimental_features": MessageLookupByLibrary.simpleMessage("실험적 기능"),
    "experimental_features_description": MessageLookupByLibrary.simpleMessage(
      "이 기능들은 테스트 중이며 향후 버전에서 동작이 변경될 수 있습니다.",
    ),
    "expert": MessageLookupByLibrary.simpleMessage("전문가"),
    "explore_rwkv": MessageLookupByLibrary.simpleMessage("RWKV 탐험"),
    "exploring": MessageLookupByLibrary.simpleMessage("탐험 중..."),
    "export_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "모든 가중치 파일 내보내기",
    ),
    "export_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "다운로드한 모든 가중치 파일이 개별 파일로 선택한 디렉토리에 내보내집니다. 같은 이름의 파일은 건너뜁니다.",
    ),
    "export_conversation_failed": MessageLookupByLibrary.simpleMessage(
      "대화 내보내기 실패",
    ),
    "export_conversation_to_txt": MessageLookupByLibrary.simpleMessage(
      "대화를 .txt 파일로 내보내기",
    ),
    "export_data": MessageLookupByLibrary.simpleMessage("데이터 내보내기"),
    "export_debug_panels_to_txt": MessageLookupByLibrary.simpleMessage(
      "디버그 패널을 .txt로 내보내기",
    ),
    "export_failed": MessageLookupByLibrary.simpleMessage("내보내기 실패"),
    "export_markdown_archive": MessageLookupByLibrary.simpleMessage(
      "Markdown 아카이브 내보내기",
    ),
    "export_sqlite_database": MessageLookupByLibrary.simpleMessage(
      "SQLite 데이터베이스 내보내기",
    ),
    "export_success": MessageLookupByLibrary.simpleMessage("내보내기 성공"),
    "export_title": MessageLookupByLibrary.simpleMessage("대화 제목:"),
    "export_weight_file": MessageLookupByLibrary.simpleMessage("가중치 파일 내보내기"),
    "extra_large": MessageLookupByLibrary.simpleMessage("매우 크게 (130%)"),
    "failed_to_check_for_updates": MessageLookupByLibrary.simpleMessage(
      "업데이트 확인 실패",
    ),
    "failed_to_create_directory": MessageLookupByLibrary.simpleMessage(
      "디렉토리 생성에 실패했습니다",
    ),
    "failed_to_delete_file": m31,
    "fake_batch_inference_benchmark": MessageLookupByLibrary.simpleMessage(
      "병렬 추론 UI Benchmark",
    ),
    "file_already_exists": MessageLookupByLibrary.simpleMessage("파일이 이미 존재합니다"),
    "file_not_found": MessageLookupByLibrary.simpleMessage("파일을 찾을 수 없습니다"),
    "file_not_supported": MessageLookupByLibrary.simpleMessage(
      "이 파일은 아직 지원되지 않습니다. 파일 이름이 올바른지 확인하세요",
    ),
    "file_path_not_found": MessageLookupByLibrary.simpleMessage(
      "파일 경로를 찾을 수 없습니다",
    ),
    "files": MessageLookupByLibrary.simpleMessage("개 파일"),
    "files_moved_with_failures": m32,
    "filter": MessageLookupByLibrary.simpleMessage(
      "안녕하세요, 이 질문에는 아직 답변할 수 없습니다. 다른 주제로 이야기해 볼까요?",
    ),
    "finish_recording": MessageLookupByLibrary.simpleMessage("녹음 완료"),
    "folder_already_added": MessageLookupByLibrary.simpleMessage(
      "이 폴더가 이미 추가되었습니다",
    ),
    "folder_not_accessible_check_permission":
        MessageLookupByLibrary.simpleMessage("이 폴더에 액세스할 수 없습니다. 폴더 권한을 확인하세요"),
    "folder_not_found_on_device": MessageLookupByLibrary.simpleMessage(
      "기기에서 이 폴더를 찾을 수 없습니다",
    ),
    "follow_system": MessageLookupByLibrary.simpleMessage("시스템 설정 따르기"),
    "follow_us_on_twitter": MessageLookupByLibrary.simpleMessage(
      "Twitter에서 저희를 팔로우하세요",
    ),
    "font_preview_markdown_asset": MessageLookupByLibrary.simpleMessage(
      "assets/lib/font_preview/font_preview_ko.md",
    ),
    "font_preview_user_message": MessageLookupByLibrary.simpleMessage(
      "Hello! 안녕하세요! 이것은 사용자 메시지의 미리보기입니다.\n두 번째 줄도 선택한 줄 간격에 맞춰 함께 바뀝니다.",
    ),
    "font_setting": MessageLookupByLibrary.simpleMessage("글꼴 설정"),
    "font_size": MessageLookupByLibrary.simpleMessage("글꼴 크기"),
    "font_size_default": MessageLookupByLibrary.simpleMessage("기본 (100%)"),
    "font_size_follow_system": MessageLookupByLibrary.simpleMessage(
      "글꼴 크기 시스템 설정 따르기",
    ),
    "foo_bar": MessageLookupByLibrary.simpleMessage("foo bar"),
    "force_dark_mode": MessageLookupByLibrary.simpleMessage("강제 다크 모드"),
    "force_import": MessageLookupByLibrary.simpleMessage("강제로 가져오기"),
    "force_import_model_message": MessageLookupByLibrary.simpleMessage(
      "이 파일은 RWKV GGUF로 인식되었지만 앱 카탈로그에 등록되어 있지 않습니다. 강제로 가져온 후 로드되지 않거나 정상적으로 실행되지 않을 수 있으며, 앱은 작동을 보장하지 않습니다. 계속할까요?",
    ),
    "force_import_model_title": MessageLookupByLibrary.simpleMessage(
      "미등록 모델을 강제로 가져올까요?",
    ),
    "forget_location_success": MessageLookupByLibrary.simpleMessage(
      "위치를 잊었습니다",
    ),
    "forget_this_location": MessageLookupByLibrary.simpleMessage("이 위치 잊기"),
    "found_new_version_available": MessageLookupByLibrary.simpleMessage(
      "새 버전 사용 가능함을 발견했습니다",
    ),
    "frequency_penalty_with_value": m33,
    "from_model": MessageLookupByLibrary.simpleMessage("모델에서: %s"),
    "gallery": MessageLookupByLibrary.simpleMessage("갤러리"),
    "game_over": MessageLookupByLibrary.simpleMessage("게임 오버!"),
    "generate": MessageLookupByLibrary.simpleMessage("생성"),
    "generate_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("세상에서 가장 어려운 스도쿠 생성"),
    "generate_random_sudoku_puzzle": MessageLookupByLibrary.simpleMessage(
      "무작위 스도쿠 퍼즐 생성",
    ),
    "generated_questions": MessageLookupByLibrary.simpleMessage("생성된 질문"),
    "generating": MessageLookupByLibrary.simpleMessage("생성 중..."),
    "github_repository": MessageLookupByLibrary.simpleMessage("Github 저장소"),
    "go_to_home_page": MessageLookupByLibrary.simpleMessage("홈 페이지로 이동"),
    "go_to_settings": MessageLookupByLibrary.simpleMessage("설정으로 이동"),
    "got_it": MessageLookupByLibrary.simpleMessage("이해했습니다"),
    "hello_ask_me_anything": MessageLookupByLibrary.simpleMessage(
      "안녕하세요, 무엇이든 \n물어보세요...",
    ),
    "hide_stack": MessageLookupByLibrary.simpleMessage("사고 체인 스택 숨기기"),
    "hide_translations": MessageLookupByLibrary.simpleMessage("번역 숨기기"),
    "hint_chinese_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "기본적으로 \'<think>好的\'를 사용하며, 2025-09-21 이전에 출시된 모델에서는 자동으로 \'<think>嗯\'을 사용합니다",
    ),
    "hint_system_prompt": MessageLookupByLibrary.simpleMessage(
      "예: System: 당신은 강력한 RWKV 대규모 언어 모델이며, 항상 사용자의 질문에 참을성 있게 답변합니다.",
    ),
    "hold_to_record_release_to_send": MessageLookupByLibrary.simpleMessage(
      "녹음을 위해 누르고, 보내려면 놓으세요",
    ),
    "home": MessageLookupByLibrary.simpleMessage("홈"),
    "http_service_port": m34,
    "human": MessageLookupByLibrary.simpleMessage("인간"),
    "hyphen": MessageLookupByLibrary.simpleMessage("-"),
    "i_want_rwkv_to_say": MessageLookupByLibrary.simpleMessage(
      "RWKV가 말하게 하고 싶어요...",
    ),
    "idle": MessageLookupByLibrary.simpleMessage("대기"),
    "imitate": m35,
    "imitate_fle": m36,
    "imitate_target": MessageLookupByLibrary.simpleMessage("사용"),
    "import_all_weight_files": MessageLookupByLibrary.simpleMessage(
      "모든 가중치 파일 가져오기",
    ),
    "import_all_weight_files_description": MessageLookupByLibrary.simpleMessage(
      "이 앱에서 내보낸 ZIP 파일을 선택하세요. ZIP 파일의 모든 가중치 파일이 가져와집니다. 같은 이름의 파일이 있으면 기존 파일이 덮어쓰기됩니다.",
    ),
    "import_all_weight_files_success": m37,
    "import_failed": MessageLookupByLibrary.simpleMessage("가져오기 실패"),
    "import_success": MessageLookupByLibrary.simpleMessage("가져오기 성공"),
    "import_weight_file": MessageLookupByLibrary.simpleMessage("가중치 파일 가져오기"),
    "in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2":
        MessageLookupByLibrary.simpleMessage(
          "검색 깊이와 폭이 모두 2보다 클 때 컨텍스트 검색이 활성화됩니다",
        ),
    "inference_engine": MessageLookupByLibrary.simpleMessage("추론 엔진"),
    "inference_engine_version": m38,
    "inference_is_done": MessageLookupByLibrary.simpleMessage("🎉 추론 완료"),
    "inference_is_running": MessageLookupByLibrary.simpleMessage("추론 중"),
    "input_chinese_text_here": MessageLookupByLibrary.simpleMessage(
      "여기에 중국어 텍스트 입력",
    ),
    "input_english_text_here": MessageLookupByLibrary.simpleMessage(
      "여기에 영어 텍스트 입력",
    ),
    "intonations": MessageLookupByLibrary.simpleMessage("억양"),
    "intro": MessageLookupByLibrary.simpleMessage(
      "모바일 장치에 최적화된 RWKV v7 시리즈 대규모 언어 모델(0.1B/0.4B/1.5B/2.9B 매개변수 버전 포함)을 탐색해 보세요. 로드 후 완전히 오프라인에서 실행되며 서버 통신이 필요 없습니다.",
    ),
    "invalid_puzzle": MessageLookupByLibrary.simpleMessage("유효하지 않은 스도쿠"),
    "invalid_value": MessageLookupByLibrary.simpleMessage("유효하지 않은 값"),
    "invalid_zip_file": MessageLookupByLibrary.simpleMessage(
      "잘못된 ZIP 파일이거나 파일 형식을 인식할 수 없습니다",
    ),
    "its_your_turn": MessageLookupByLibrary.simpleMessage("당신 차례입니다~"),
    "japanese": MessageLookupByLibrary.simpleMessage("日本語"),
    "join_our_discord_server": MessageLookupByLibrary.simpleMessage(
      "저희 Discord 서버에 가입하세요",
    ),
    "join_the_community": MessageLookupByLibrary.simpleMessage("커뮤니티 가입"),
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
    "just_watch_me": MessageLookupByLibrary.simpleMessage("😎 저를 보세요!"),
    "korean": MessageLookupByLibrary.simpleMessage("한국어"),
    "lambada_test": MessageLookupByLibrary.simpleMessage("LAMBADA 테스트"),
    "lan_server": MessageLookupByLibrary.simpleMessage("LAN 서버"),
    "large": MessageLookupByLibrary.simpleMessage("크게 (120%)"),
    "latest_version": MessageLookupByLibrary.simpleMessage("최신 버전"),
    "lazy": MessageLookupByLibrary.simpleMessage("게으른"),
    "lazy_thinking_mode_template": MessageLookupByLibrary.simpleMessage(
      "게으른 사고 모드 템플릿",
    ),
    "less_than_01_gb": MessageLookupByLibrary.simpleMessage("0.01 GB 미만"),
    "license": MessageLookupByLibrary.simpleMessage("오픈 소스 라이선스"),
    "life_span": MessageLookupByLibrary.simpleMessage("Life Span"),
    "light_mode": MessageLookupByLibrary.simpleMessage("라이트 모드"),
    "line_break_rendered": MessageLookupByLibrary.simpleMessage(
      "새로운 줄 문자가 표시되었습니다",
    ),
    "line_break_symbol_settings": MessageLookupByLibrary.simpleMessage(
      "줄바꿈 기호 설정",
    ),
    "load_": MessageLookupByLibrary.simpleMessage("로드"),
    "load_data": MessageLookupByLibrary.simpleMessage("데이터 로드"),
    "loaded": MessageLookupByLibrary.simpleMessage("로드됨"),
    "loading": MessageLookupByLibrary.simpleMessage("로드 중..."),
    "loading_progress_percent": m39,
    "local_folder_name": m40,
    "local_models_unverified": MessageLookupByLibrary.simpleMessage(
      "로컬 모델(미검증)",
    ),
    "local_pth_files_section_title": MessageLookupByLibrary.simpleMessage(
      "로컬 모델 파일",
    ),
    "local_pth_option_files_in_config": MessageLookupByLibrary.simpleMessage(
      "설정 파일의 가중치",
    ),
    "local_pth_option_local_pth_files": MessageLookupByLibrary.simpleMessage(
      "로컬 모델 파일",
    ),
    "local_pth_you_can_select": MessageLookupByLibrary.simpleMessage(
      "로컬 .pth 파일 또는 RWKV .gguf 파일을 선택하여 로드할 수 있습니다",
    ),
    "medium": MessageLookupByLibrary.simpleMessage("중간 (110%)"),
    "memory_used": m41,
    "message_content": MessageLookupByLibrary.simpleMessage("메시지 내용"),
    "message_in_queue": m42,
    "message_line_height": MessageLookupByLibrary.simpleMessage("메시지 줄 간격"),
    "message_line_height_default_hint": MessageLookupByLibrary.simpleMessage(
      "기본값은 글꼴과 렌더러 자체 줄 간격을 사용하므로 고정 1.0x가 아닙니다. 여기서의 사용자 지정 범위는 1.0x에서 2.0x입니다.",
    ),
    "message_token_count": MessageLookupByLibrary.simpleMessage("메시지 토큰 수"),
    "mimic": MessageLookupByLibrary.simpleMessage("미믹"),
    "mlx_cache": MessageLookupByLibrary.simpleMessage("MLX/CoreML 캐시"),
    "mlx_cache_notice": MessageLookupByLibrary.simpleMessage(
      "MLX/CoreML 캐시를 삭제하면 저장 공간을 확보할 수 있지만, 다음 MLX/CoreML 모델 로딩은 더 오래 걸립니다.",
    ),
    "mode": MessageLookupByLibrary.simpleMessage("모드"),
    "model": MessageLookupByLibrary.simpleMessage("모델"),
    "model_configuration_not_loaded": MessageLookupByLibrary.simpleMessage(
      "모델 설정이 아직 로드되지 않았습니다. 잠시 후 다시 시도하세요.",
    ),
    "model_import_size_mismatch": MessageLookupByLibrary.simpleMessage(
      "파일 크기가 카탈로그와 일치하지 않아 가져오지 않았습니다.",
    ),
    "model_item_ios18_weight_hint": MessageLookupByLibrary.simpleMessage(
      "iOS 18+로 업그레이드하면 이 가중치를 사용할 수 있으며, 더 빠르고 절전됩니다",
    ),
    "model_loading": MessageLookupByLibrary.simpleMessage("모델 로딩 중..."),
    "model_output": m43,
    "model_picker_local": MessageLookupByLibrary.simpleMessage("로컬 모델"),
    "model_picker_prebuilt": MessageLookupByLibrary.simpleMessage("사전 양자화 모델"),
    "model_settings": MessageLookupByLibrary.simpleMessage("모델 설정"),
    "model_size_increased_please_open_a_new_conversation":
        MessageLookupByLibrary.simpleMessage(
          "모델 크기가 증가했습니다. 대화 품질을 높이려면 새 대화를 시작해주세요",
        ),
    "monospace_font_setting": MessageLookupByLibrary.simpleMessage("고정폭 글꼴 설정"),
    "more": MessageLookupByLibrary.simpleMessage("더 보기"),
    "more_questions": MessageLookupByLibrary.simpleMessage("더 많은 질문"),
    "moving_files": MessageLookupByLibrary.simpleMessage("파일 이동 중..."),
    "multi_question_continue": MessageLookupByLibrary.simpleMessage("대화 계속하기"),
    "multi_question_entry_detail": MessageLookupByLibrary.simpleMessage(
      "여러 질문을 동시에 보내고 병렬로 답변 받기",
    ),
    "multi_question_input_hint": MessageLookupByLibrary.simpleMessage(
      "질문을 입력하세요...",
    ),
    "multi_question_no_answer": MessageLookupByLibrary.simpleMessage(
      "아직 답변이 없습니다",
    ),
    "multi_question_send_all": MessageLookupByLibrary.simpleMessage("전체 전송"),
    "multi_question_title": MessageLookupByLibrary.simpleMessage("다중 질문 병렬 처리"),
    "multi_thread": MessageLookupByLibrary.simpleMessage("다중 스레드"),
    "my_voice": MessageLookupByLibrary.simpleMessage("내 목소리"),
    "neko": MessageLookupByLibrary.simpleMessage("네코"),
    "network_error": MessageLookupByLibrary.simpleMessage("네트워크 오류"),
    "new_chat": MessageLookupByLibrary.simpleMessage("새 채팅"),
    "new_chat_started": MessageLookupByLibrary.simpleMessage("새 채팅 시작"),
    "new_chat_template": MessageLookupByLibrary.simpleMessage("새 채팅 템플릿"),
    "new_chat_template_helper_text": MessageLookupByLibrary.simpleMessage(
      "이 내용은 각 새 대화 시작 시 두 줄 바꿈으로 구분되어 삽입됩니다. 예:\n안녕하세요, 누구세요?\n\n안녕하세요, 저는 RWKV입니다. 무엇을 도와드릴까요?",
    ),
    "new_conversation": MessageLookupByLibrary.simpleMessage("새 대화"),
    "new_game": MessageLookupByLibrary.simpleMessage("새 게임"),
    "new_version_available": MessageLookupByLibrary.simpleMessage("새 버전 사용 가능"),
    "new_version_found": MessageLookupByLibrary.simpleMessage("새 버전 발견"),
    "no_audio_file": MessageLookupByLibrary.simpleMessage("오디오 파일 없음"),
    "no_browser_windows_connected": MessageLookupByLibrary.simpleMessage(
      "연결된 브라우저 창 없음",
    ),
    "no_cell_available": MessageLookupByLibrary.simpleMessage("놓을 수 있는 칸 없음"),
    "no_conversation_yet": MessageLookupByLibrary.simpleMessage("아직 대화가 없습니다"),
    "no_conversations_yet": MessageLookupByLibrary.simpleMessage("아직 대화가 없습니다"),
    "no_data": MessageLookupByLibrary.simpleMessage("데이터 없음"),
    "no_files_in_zip": MessageLookupByLibrary.simpleMessage(
      "ZIP 파일에서 유효한 가중치 파일을 찾을 수 없습니다",
    ),
    "no_latest_version_info": MessageLookupByLibrary.simpleMessage(
      "최신 버전 정보가 없습니다",
    ),
    "no_local_folders": MessageLookupByLibrary.simpleMessage(
      "모델 파일이 포함된 로컬 폴더를 아직 추가하지 않았습니다",
    ),
    "no_local_pth_loaded_yet": MessageLookupByLibrary.simpleMessage(
      "로드된 로컬 모델 파일이 없습니다",
    ),
    "no_message_to_export": MessageLookupByLibrary.simpleMessage("내보낼 메시지 없음"),
    "no_model_selected": MessageLookupByLibrary.simpleMessage("선택된 모델 없음"),
    "no_puzzle": MessageLookupByLibrary.simpleMessage("스도쿠 없음"),
    "no_weight_files_guide_message": MessageLookupByLibrary.simpleMessage(
      "아직 가중치 파일을 다운로드하지 않았습니다. 홈 페이지로 이동하여 다운로드하고 앱을 체험해보세요.",
    ),
    "no_weight_files_guide_title": MessageLookupByLibrary.simpleMessage(
      "가중치 파일 없음",
    ),
    "no_weight_files_to_export": MessageLookupByLibrary.simpleMessage(
      "내보낼 가중치 파일이 없습니다",
    ),
    "not_all_the_same": MessageLookupByLibrary.simpleMessage("모두 같지 않음"),
    "not_syncing": MessageLookupByLibrary.simpleMessage("동기화되지 않음"),
    "npu_not_supported_title": m44,
    "npu_recommendation_divider": MessageLookupByLibrary.simpleMessage(
      "위의 NPU 모델 선택을 권장합니다",
    ),
    "number": MessageLookupByLibrary.simpleMessage("숫자"),
    "nyan_nyan": MessageLookupByLibrary.simpleMessage("야옹~~, 야옹~~"),
    "ocr_guide_text": m45,
    "ocr_title": MessageLookupByLibrary.simpleMessage("OCR"),
    "off": MessageLookupByLibrary.simpleMessage("끔"),
    "offline_translator": MessageLookupByLibrary.simpleMessage("오프라인 번역기"),
    "offline_translator_detail": MessageLookupByLibrary.simpleMessage(
      "기기에서 텍스트 번역",
    ),
    "offline_translator_server": MessageLookupByLibrary.simpleMessage(
      "오프라인 번역 서버",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("확인"),
    "open_containing_folder": MessageLookupByLibrary.simpleMessage("포함 폴더 열기"),
    "open_database_folder": MessageLookupByLibrary.simpleMessage(
      "데이터베이스 폴더 열기",
    ),
    "open_debug_log_panel": MessageLookupByLibrary.simpleMessage(
      "디버그 로그 패널 열기",
    ),
    "open_folder": MessageLookupByLibrary.simpleMessage("폴더 열기"),
    "open_folder_create_failed": m46,
    "open_folder_created_success": MessageLookupByLibrary.simpleMessage(
      "빈 폴더가 성공적으로 생성되었습니다.",
    ),
    "open_folder_creating_empty": MessageLookupByLibrary.simpleMessage(
      "폴더가 존재하지 않아 빈 폴더를 생성 중입니다.",
    ),
    "open_folder_path_is_null": MessageLookupByLibrary.simpleMessage(
      "폴더 경로가 비어 있습니다.",
    ),
    "open_folder_unsupported_on_platform": m47,
    "open_official_download_page": MessageLookupByLibrary.simpleMessage(
      "공식 다운로드 페이지 열기",
    ),
    "open_state_panel": MessageLookupByLibrary.simpleMessage("State Panel 열기"),
    "or_select_a_wav_file_to_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage(
          "또는 RWKV가 복사하도록 wav 파일을 선택할 수 있습니다.",
        ),
    "or_you_can_start_a_new_empty_chat": MessageLookupByLibrary.simpleMessage(
      "또는 새 빈 채팅을 시작할 수 있습니다",
    ),
    "othello_title": MessageLookupByLibrary.simpleMessage("RWKV 오셀로"),
    "other_files": MessageLookupByLibrary.simpleMessage(
      "기타 파일 (이러한 파일은 만료되었거나 더 이상 지원되지 않는 가중치로, RWKV Chat 에서 더 이상 사용할 필요가 없을 수 있습니다)",
    ),
    "other_settings": MessageLookupByLibrary.simpleMessage("기타 설정"),
    "output": MessageLookupByLibrary.simpleMessage("출력"),
    "overseas": MessageLookupByLibrary.simpleMessage("(해외)"),
    "overwrite": MessageLookupByLibrary.simpleMessage("덮어쓰기"),
    "overwrite_file_confirmation": MessageLookupByLibrary.simpleMessage(
      "파일이 이미 존재합니다. 덮어쓰시겠습니까?",
    ),
    "parameter_description": MessageLookupByLibrary.simpleMessage("매개변수 설명"),
    "parameter_description_detail": MessageLookupByLibrary.simpleMessage(
      "Temperature: 출력의 무작위성을 제어합니다. 높은 값(예: 0.8)은 더 창의적이고 무작위적으로, 낮은 값(예: 0.2)은 더 집중적이고 결정적으로 만듭니다.\n\nTop P: 출력의 다양성을 제어합니다. 모델은 누적 확률이 Top P에 도달하는 토큰만 고려합니다. 낮은 값(예: 0.5)은 확률이 낮은 단어를 무시하여 관련성을 높입니다.\n\nPresence Penalty: 토큰이 텍스트에 이미 나타났는지 여부에 따라 페널티를 부여합니다. 양수 값은 새로운 주제에 대해 이야기할 가능성을 높입니다.\n\nFrequency Penalty: 텍스트 내 빈도에 따라 토큰에 페널티를 부여합니다. 양수 값은 같은 줄을 그대로 반복할 가능성을 줄입니다.\n\nPenalty Decay: 거리에 따른 페널티 감소를 제어합니다.",
    ),
    "parameter_help_frequency_penalty": MessageLookupByLibrary.simpleMessage(
      "토큰(텍스트 조각)이 나온 횟수에 따라 반복을 억제합니다. 자주 나온 토큰일수록 더 강한 영향을 받습니다.\n\n높게: 같은 표현의 반복을 더 강하게 줄입니다.\n낮게: 더 많은 반복을 허용합니다.\n\n너무 높으면 글의 흐름이 부자연스러워질 수 있습니다.",
    ),
    "parameter_help_label": m48,
    "parameter_help_max_length": MessageLookupByLibrary.simpleMessage(
      "한 번의 응답에서 생성할 수 있는 최대 토큰 수입니다. 생성된 생각 과정도 포함합니다. 토큰은 텍스트 조각으로, 글자 수나 단어 수와 다릅니다.\n\n낮게: 한도에 빨리 도달해 응답이 중간에 잘릴 수 있습니다.\n높게: 더 긴 출력을 허용하며 시간이 더 걸릴 수 있습니다.\n\n상한선이므로 모델이 더 일찍 끝낼 수도 있습니다.",
    ),
    "parameter_help_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "텍스트를 생성하면서 반복 억제 효과가 약해지는 속도를 조절합니다.\n\n낮게(예: 0.990): 더 빨리 약해져 이전 표현을 다시 쓰기 쉬워집니다.\n높게(예: 0.999): 더 천천히 약해져 반복 억제 효과가 오래갑니다.\n\n모델이 기억하는 문맥의 길이를 바꾸지는 않습니다.",
    ),
    "parameter_help_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "이미 나온 토큰(텍스트 조각)을 다시 쓰는 경향을 줄입니다.\n\n높게: 다른 표현을 선택하도록 유도합니다.\n낮게: 이전 표현을 다시 쓰기 쉬워집니다.\n\n너무 높으면 이름, 용어, 코드를 반복해야 하는 내용에 영향을 줄 수 있습니다.",
    ),
    "parameter_help_temperature": MessageLookupByLibrary.simpleMessage(
      "다음 토큰(텍스트 조각)을 고를 때의 무작위성을 조절합니다.\n\n낮게: 익숙하고 예측하기 쉬운 표현을 선호합니다.\n높게: 표현이 다양해지지만 주제에서 벗어날 수 있습니다.\n\n잘 모르겠다면 기본값을 유지하세요. 값을 낮춰도 정답이 보장되지는 않습니다.",
    ),
    "parameter_help_top_p": MessageLookupByLibrary.simpleMessage(
      "다음 토큰(텍스트 조각)의 후보 범위를 제한합니다. 확률이 높은 후보부터 누적 확률이 Top P에 도달할 때까지 남깁니다.\n\n낮게: 선택 범위가 좁아집니다.\n높게: 더 다양한 표현을 허용합니다.\n\n예를 들어 0.5는 누적 확률이 약 50%라는 뜻이며, 전체 어휘의 절반을 쓴다는 뜻은 아닙니다.",
    ),
    "path_label": m49,
    "pause": MessageLookupByLibrary.simpleMessage("일시 정지"),
    "paused_reply_edit_hint": MessageLookupByLibrary.simpleMessage(
      "답변이 일시 중지되었습니다. 이전 질문을 수정해야 한다면 원래 질문을 편집한 뒤 다시 생성하면 더 정확한 답변을 얻을 수 있습니다.",
    ),
    "paused_reply_guidance_feature": MessageLookupByLibrary.simpleMessage(
      "답변 일시 중지 후 질문 수정 안내",
    ),
    "paused_reply_guidance_feature_description":
        MessageLookupByLibrary.simpleMessage(
          "답변을 일시 중지하면 원래 질문을 수정하고 다시 생성하도록 안내합니다.",
        ),
    "penalty_decay_with_value": m50,
    "performance_test": MessageLookupByLibrary.simpleMessage("성능 테스트"),
    "performance_test_description": MessageLookupByLibrary.simpleMessage(
      "속도와 정확도 테스트",
    ),
    "perplexity": MessageLookupByLibrary.simpleMessage("혼란도"),
    "players": MessageLookupByLibrary.simpleMessage("플레이어"),
    "playing_partial_generated_audio": MessageLookupByLibrary.simpleMessage(
      "부분 생성된 오디오 재생 중",
    ),
    "please_check_the_result": MessageLookupByLibrary.simpleMessage(
      "결과를 확인해주세요",
    ),
    "please_enter_a_number_0_means_empty": MessageLookupByLibrary.simpleMessage(
      "숫자를 입력해주세요. 0은 빈칸을 의미합니다.",
    ),
    "please_enter_conversation_name": MessageLookupByLibrary.simpleMessage(
      "대화 이름을 입력해주세요",
    ),
    "please_enter_text_to_generate_tts": MessageLookupByLibrary.simpleMessage(
      "TTS를 생성할 텍스트를 입력해 주세요",
    ),
    "please_enter_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "난이도를 입력해주세요",
    ),
    "please_entry_some_text_to_continue": MessageLookupByLibrary.simpleMessage(
      "이어 쓸 텍스트를 먼저 입력하세요",
    ),
    "please_grant_permission_to_use_microphone":
        MessageLookupByLibrary.simpleMessage("마이크 사용 권한을 허용해주세요"),
    "please_load_model_first": MessageLookupByLibrary.simpleMessage(
      "먼저 모델을 로드해주세요",
    ),
    "please_manually_migrate_files": MessageLookupByLibrary.simpleMessage(
      "경로가 업데이트되었습니다. 파일 이동이 필요하면 수동으로 선택하여 이동하세요.",
    ),
    "please_select_a_branch_to_continue_the_conversation":
        MessageLookupByLibrary.simpleMessage("대화를 계속하려면 분기를 선택해주세요"),
    "please_select_a_spk_or_a_wav_file": MessageLookupByLibrary.simpleMessage(
      "프리셋 음성을 선택하거나 본인의 목소리를 녹음해 주세요",
    ),
    "please_select_a_world_type": MessageLookupByLibrary.simpleMessage(
      "작업 유형을 선택해주세요",
    ),
    "please_select_an_image_first": MessageLookupByLibrary.simpleMessage(
      "먼저 이미지를 선택해주세요",
    ),
    "please_select_an_image_from_the_following_options":
        MessageLookupByLibrary.simpleMessage("다음 옵션에서 이미지를 선택해주세요"),
    "please_select_application_language": MessageLookupByLibrary.simpleMessage(
      "응용 프로그램 언어를 선택해주세요",
    ),
    "please_select_font_size": MessageLookupByLibrary.simpleMessage(
      "글꼴 크기를 선택해주세요",
    ),
    "please_select_model": MessageLookupByLibrary.simpleMessage("모델을 선택해주세요"),
    "please_select_the_difficulty": MessageLookupByLibrary.simpleMessage(
      "난이도를 선택해주세요",
    ),
    "please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index":
        m51,
    "please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages":
        MessageLookupByLibrary.simpleMessage(
          "모든 메시지에 설정할 샘플러 및 페널티 매개변수를 선택하세요",
        ),
    "please_wait_for_it_to_finish": MessageLookupByLibrary.simpleMessage(
      "추론이 완료될 때까지 기다려 주세요",
    ),
    "please_wait_for_the_model_to_finish_generating":
        MessageLookupByLibrary.simpleMessage("모델 생성 완료를 기다려 주세요"),
    "please_wait_for_the_model_to_generate":
        MessageLookupByLibrary.simpleMessage("모델 생성을 기다려 주세요"),
    "please_wait_for_the_model_to_load": MessageLookupByLibrary.simpleMessage(
      "모델 로드를 기다려 주세요",
    ),
    "power_user": MessageLookupByLibrary.simpleMessage("고급 사용자"),
    "prebuilt": MessageLookupByLibrary.simpleMessage("사전 정의된"),
    "prebuilt_models_intro": MessageLookupByLibrary.simpleMessage(
      "아래는 RWKV Chat이 미리 양자화한 모델입니다",
    ),
    "prebuilt_voices": MessageLookupByLibrary.simpleMessage("사전 정의된 음성"),
    "prefer": MessageLookupByLibrary.simpleMessage("사용"),
    "prefer_chinese": MessageLookupByLibrary.simpleMessage("중국어 추론 사용"),
    "prefill": MessageLookupByLibrary.simpleMessage("사전 채우기"),
    "prefill_progress_percent": m52,
    "prefill_speed_tokens_per_second": MessageLookupByLibrary.simpleMessage(
      "프리필 속도(초당 토큰 수)",
    ),
    "prefix_bank": MessageLookupByLibrary.simpleMessage("접두사 묶음"),
    "prefix_examples": MessageLookupByLibrary.simpleMessage("접두사 예시"),
    "presence_penalty_with_value": m53,
    "preview": MessageLookupByLibrary.simpleMessage("미리보기"),
    "processing_image": MessageLookupByLibrary.simpleMessage("이미지를 처리하는 중..."),
    "prompt": MessageLookupByLibrary.simpleMessage("프롬프트"),
    "prompt_template": MessageLookupByLibrary.simpleMessage("프롬프트 템플릿"),
    "qq_group_1": MessageLookupByLibrary.simpleMessage("QQ 그룹 1"),
    "qq_group_2": MessageLookupByLibrary.simpleMessage("QQ 그룹 2"),
    "quantization": MessageLookupByLibrary.simpleMessage("양자화"),
    "question": MessageLookupByLibrary.simpleMessage("질문"),
    "question_generator": MessageLookupByLibrary.simpleMessage("질문 생성기"),
    "question_generator_context_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage(
          "이 칸을 비워 두면 RWKV가 문맥을 바탕으로 질문을 생성합니다.",
        ),
    "question_generator_count": MessageLookupByLibrary.simpleMessage("생성 수"),
    "question_generator_empty_chat_batch_hint":
        MessageLookupByLibrary.simpleMessage(
          "위에서 질문 시작을 고른 뒤 생성 버튼을 누르면, RWKV가 바로 물어볼 수 있는 질문 몇 개를 생각해 줍니다.",
        ),
    "question_generator_empty_chat_hint": MessageLookupByLibrary.simpleMessage(
      "위에서 질문 시작을 고른 뒤 생성 버튼을 누르면, RWKV가 바로 물어볼 수 있는 질문 하나를 생각해 줍니다.",
    ),
    "question_generator_language_switched_hint":
        MessageLookupByLibrary.simpleMessage(
          "언어를 바꾸면 위의 질문 시작 목록도 함께 바뀝니다. 마음에 드는 시작을 골라 이어서 생성해 보세요.",
        ),
    "question_generator_mock_batch_description":
        MessageLookupByLibrary.simpleMessage(
          "조금 더 힌트가 필요하다면, RWKV에게 질문 몇 개를 추천받아 보세요.",
        ),
    "question_generator_mock_description": MessageLookupByLibrary.simpleMessage(
      "어떻게 말을 꺼내야 할지 모르겠다면, 먼저 RWKV에게 질문 하나를 부탁해 보세요.",
    ),
    "question_generator_prefix_guide": MessageLookupByLibrary.simpleMessage(
      "아래의 여러 질문 시작을 눌러 보면, RWKV가 그 흐름에 맞춰 질문을 이어서 만들어 줍니다. 아래 입력칸을 직접 고쳐서 원하는 시작으로 바꿔도 됩니다.",
    ),
    "question_generator_prefix_input_placeholder":
        MessageLookupByLibrary.simpleMessage("여기에 질문의 시작을 적어 보세요..."),
    "question_generator_prefix_required": MessageLookupByLibrary.simpleMessage(
      "먼저 질문 접두사를 입력해 주세요",
    ),
    "question_generator_prefixes": MessageLookupByLibrary.simpleMessage(
      "질문 접두사",
    ),
    "question_generator_question_action_guide":
        MessageLookupByLibrary.simpleMessage(
          "생성된 질문을 탭하면 대화 입력창에 바로 붙여 넣을 수 있습니다.",
        ),
    "question_generator_tap_generate_hint": m54,
    "question_language": MessageLookupByLibrary.simpleMessage(
      "RWKV가 이 언어로 질문해 줬으면 좋겠어요...",
    ),
    "queued_x": m55,
    "quick_thinking": MessageLookupByLibrary.simpleMessage("빠른 사고"),
    "quick_thinking_enabled": MessageLookupByLibrary.simpleMessage(
      "빠른 사고가 활성화되었습니다",
    ),
    "reached_bottom": MessageLookupByLibrary.simpleMessage("기대해 주세요"),
    "real_time_update": MessageLookupByLibrary.simpleMessage("실시간 업데이트"),
    "reason": MessageLookupByLibrary.simpleMessage("추론"),
    "reasoning_enabled": MessageLookupByLibrary.simpleMessage("추론 모드"),
    "recording_your_voice": MessageLookupByLibrary.simpleMessage("음성 녹음 중..."),
    "reference_source": MessageLookupByLibrary.simpleMessage("검색 출처"),
    "refresh": MessageLookupByLibrary.simpleMessage("새로고침"),
    "refresh_complete": MessageLookupByLibrary.simpleMessage("새로고침 완료"),
    "refreshed": MessageLookupByLibrary.simpleMessage("새로고침"),
    "regenerate": MessageLookupByLibrary.simpleMessage("재생성"),
    "remaining": MessageLookupByLibrary.simpleMessage("남은 시간:"),
    "rename": MessageLookupByLibrary.simpleMessage("이름 변경"),
    "render_newline_directly": MessageLookupByLibrary.simpleMessage(
      "줄바꿈 직접 렌더링",
    ),
    "render_space_symbol": MessageLookupByLibrary.simpleMessage("공백 기호 렌더링"),
    "report_an_issue_on_github": MessageLookupByLibrary.simpleMessage(
      "Github에 문제 보고",
    ),
    "reselect_model": MessageLookupByLibrary.simpleMessage("모델 다시 선택"),
    "reset": MessageLookupByLibrary.simpleMessage("초기화"),
    "reset_to_default": MessageLookupByLibrary.simpleMessage("기본값으로 재설정"),
    "reset_to_default_directory": MessageLookupByLibrary.simpleMessage(
      "기본 디렉토리로 재설정되었습니다",
    ),
    "response_style": MessageLookupByLibrary.simpleMessage("답변 방식"),
    "response_style_auto_switched_to_jin": MessageLookupByLibrary.simpleMessage(
      "자동으로 今 스타일로 전환했습니다",
    ),
    "response_style_batch_not_supported": m56,
    "response_style_button": MessageLookupByLibrary.simpleMessage("스타일"),
    "response_style_keep_one": MessageLookupByLibrary.simpleMessage(
      "응답 스타일을 최소 하나는 켜 두어야 합니다",
    ),
    "response_style_many": MessageLookupByLibrary.simpleMessage("여러 스타일"),
    "response_style_random_questions": m57,
    "response_style_random_questions_not_enough": m58,
    "response_style_route_en": MessageLookupByLibrary.simpleMessage("영어 답변"),
    "response_style_route_en_detail": MessageLookupByLibrary.simpleMessage(
      "최종 답변은 영어로만 작성",
    ),
    "response_style_route_gu": MessageLookupByLibrary.simpleMessage("古"),
    "response_style_route_gu_detail": MessageLookupByLibrary.simpleMessage(
      "한문체 톤",
    ),
    "response_style_route_ja_detail": MessageLookupByLibrary.simpleMessage(
      "일본어만",
    ),
    "response_style_route_jin": MessageLookupByLibrary.simpleMessage("今"),
    "response_style_route_jin_detail": MessageLookupByLibrary.simpleMessage(
      "자연스럽고 직접",
    ),
    "response_style_route_mao": MessageLookupByLibrary.simpleMessage("猫"),
    "response_style_route_mao_detail": MessageLookupByLibrary.simpleMessage(
      "귀여운 고양이 말투",
    ),
    "response_style_route_yue_detail": MessageLookupByLibrary.simpleMessage(
      "광둥어 문어체",
    ),
    "restore_default": MessageLookupByLibrary.simpleMessage("기본값으로 복원"),
    "result": MessageLookupByLibrary.simpleMessage("결과"),
    "resume": MessageLookupByLibrary.simpleMessage("재개"),
    "role_play": MessageLookupByLibrary.simpleMessage("역할 놀이"),
    "role_play_intro": MessageLookupByLibrary.simpleMessage("좋아하는 캐릭터를 연기하세요"),
    "runtime_log_panel": MessageLookupByLibrary.simpleMessage("런타임 로그 패널"),
    "russian": MessageLookupByLibrary.simpleMessage("Русский"),
    "rwkv": MessageLookupByLibrary.simpleMessage("RWKV"),
    "rwkv_chat": MessageLookupByLibrary.simpleMessage("RWKV 채팅"),
    "rwkv_othello": MessageLookupByLibrary.simpleMessage("RWKV 오셀로"),
    "sampler_options": MessageLookupByLibrary.simpleMessage("샘플링 설정"),
    "sampler_options_reasoning": MessageLookupByLibrary.simpleMessage(
      "샘플링 설정(생각 모드)",
    ),
    "save": MessageLookupByLibrary.simpleMessage("저장"),
    "scan_qrcode": MessageLookupByLibrary.simpleMessage("QR 코드 스캔"),
    "scanning_folder_for_pth": MessageLookupByLibrary.simpleMessage(
      "이 폴더에서 .pth 파일과 RWKV .gguf 파일 스캔 중",
    ),
    "screen_orientation": MessageLookupByLibrary.simpleMessage("화면 방향"),
    "screen_rotation": MessageLookupByLibrary.simpleMessage("화면 회전"),
    "screen_rotation_subtitle": MessageLookupByLibrary.simpleMessage(
      "세로 및 가로 레이아웃 허용",
    ),
    "screen_width": MessageLookupByLibrary.simpleMessage("화면 너비"),
    "search": MessageLookupByLibrary.simpleMessage("검색"),
    "search_breadth": MessageLookupByLibrary.simpleMessage("검색 폭"),
    "search_depth": MessageLookupByLibrary.simpleMessage("검색 깊이"),
    "search_failed": MessageLookupByLibrary.simpleMessage("검색 실패"),
    "searching": MessageLookupByLibrary.simpleMessage("검색 중..."),
    "see": MessageLookupByLibrary.simpleMessage("이미지 문답"),
    "select_a_model": MessageLookupByLibrary.simpleMessage("모델 선택"),
    "select_a_world_type": MessageLookupByLibrary.simpleMessage("작업 유형 선택"),
    "select_all": MessageLookupByLibrary.simpleMessage("모두 선택"),
    "select_from_file": MessageLookupByLibrary.simpleMessage("이미지 파일 선택"),
    "select_from_library": MessageLookupByLibrary.simpleMessage("갤러리에서 선택"),
    "select_image": MessageLookupByLibrary.simpleMessage("이미지 선택"),
    "select_local_pth_file_button": MessageLookupByLibrary.simpleMessage(
      "로컬 모델 파일 선택",
    ),
    "select_model": MessageLookupByLibrary.simpleMessage("모델 선택"),
    "select_new_image": MessageLookupByLibrary.simpleMessage("이미지 선택"),
    "select_the_decode_parameters_to_set_all_to_for_index":
        MessageLookupByLibrary.simpleMessage(
          "아래에서 사전 설정을 선택하거나 \'사용자 지정\'을 탭하여 수동으로 구성하세요",
        ),
    "select_weights_or_local_pth_hint": MessageLookupByLibrary.simpleMessage(
      "설정 파일의 가중치 또는 로컬 모델 파일 선택",
    ),
    "selected_count": m59,
    "send_message_to_rwkv": MessageLookupByLibrary.simpleMessage(
      "RWKV에게 메시지 보내기",
    ),
    "server_error": MessageLookupByLibrary.simpleMessage("서버 오류"),
    "session_configuration": MessageLookupByLibrary.simpleMessage("세션 구성"),
    "set_all_batch_params": MessageLookupByLibrary.simpleMessage(
      "모든 배치 매개변수 설정",
    ),
    "set_all_to_question_mark": MessageLookupByLibrary.simpleMessage(
      "모두 ???로 설정",
    ),
    "set_custom_directory": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 디렉토리 설정",
    ),
    "set_the_value_of_grid": MessageLookupByLibrary.simpleMessage("그리드 값 설정"),
    "settings": MessageLookupByLibrary.simpleMessage("설정"),
    "share": MessageLookupByLibrary.simpleMessage("공유"),
    "share_chat": MessageLookupByLibrary.simpleMessage("채팅 공유"),
    "show_prefill_log_only": MessageLookupByLibrary.simpleMessage(
      "Prefill 로그만 표시",
    ),
    "show_stack": MessageLookupByLibrary.simpleMessage("사고 체인 스택 표시"),
    "show_translations": MessageLookupByLibrary.simpleMessage("번역 표시"),
    "single_thread": MessageLookupByLibrary.simpleMessage("단일 스레드"),
    "size_recommendation": MessageLookupByLibrary.simpleMessage(
      "최소 1.5B 모델을 선택하는 것이 좋으며, 더 큰 2.9B 모델이 더 좋습니다.",
    ),
    "skip_this_version": MessageLookupByLibrary.simpleMessage("이 버전 건너뛰기"),
    "small": MessageLookupByLibrary.simpleMessage("작게 (90%)"),
    "source_code": MessageLookupByLibrary.simpleMessage("소스 코드"),
    "source_text": m60,
    "space_rendered": MessageLookupByLibrary.simpleMessage("공백이 표시되었습니다"),
    "space_symbol_settings": MessageLookupByLibrary.simpleMessage("공백 기호 설정"),
    "space_symbol_style": MessageLookupByLibrary.simpleMessage("공백 기호 스타일"),
    "space_symbols_rendered": MessageLookupByLibrary.simpleMessage(
      "공백 기호가 표시되었습니다",
    ),
    "speed": MessageLookupByLibrary.simpleMessage("다운로드 속도:"),
    "start": MessageLookupByLibrary.simpleMessage("시작"),
    "start_a_new_chat": MessageLookupByLibrary.simpleMessage("새 채팅 시작"),
    "start_a_new_chat_by_clicking_the_button_below":
        MessageLookupByLibrary.simpleMessage("아래 버튼을 클릭하여 새 채팅을 시작하세요"),
    "start_a_new_game": MessageLookupByLibrary.simpleMessage("게임 시작"),
    "start_download_updates_": MessageLookupByLibrary.simpleMessage(
      "백그라운드 업데이트 다운로드 시작...",
    ),
    "start_service": MessageLookupByLibrary.simpleMessage("서비스 시작"),
    "start_service_and_open_browser": MessageLookupByLibrary.simpleMessage(
      "서비스를 시작하고 지원되는 브라우저 페이지를 여세요.",
    ),
    "start_test": MessageLookupByLibrary.simpleMessage("테스트 시작"),
    "start_testing": MessageLookupByLibrary.simpleMessage("테스트 시작"),
    "start_to_chat": MessageLookupByLibrary.simpleMessage("채팅 시작"),
    "start_to_inference": MessageLookupByLibrary.simpleMessage("추론 시작"),
    "starting": MessageLookupByLibrary.simpleMessage("시작 중..."),
    "state_list": MessageLookupByLibrary.simpleMessage("State 목록"),
    "state_panel": MessageLookupByLibrary.simpleMessage("상태 패널"),
    "status": MessageLookupByLibrary.simpleMessage("상태"),
    "stop": MessageLookupByLibrary.simpleMessage("중지"),
    "stop_service": MessageLookupByLibrary.simpleMessage("서비스 중지"),
    "stop_test": MessageLookupByLibrary.simpleMessage("테스트 중지"),
    "stopping": MessageLookupByLibrary.simpleMessage("중지 중..."),
    "storage_permission_not_granted": MessageLookupByLibrary.simpleMessage(
      "저장소 권한이 부여되지 않았습니다",
    ),
    "str_downloading_info": MessageLookupByLibrary.simpleMessage(
      "다운로드 %.1f% 속도 %.1fMB/s 남은 %s",
    ),
    "str_model_selection_dialog_hint": MessageLookupByLibrary.simpleMessage(
      "최소 1.5B 모델을 선택하는 것이 좋으며, 더 큰 2.9B 모델이 더 좋습니다.",
    ),
    "str_please_disable_battery_opt_": MessageLookupByLibrary.simpleMessage(
      "백그라운드 다운로드를 허용하려면 배터리 최적화를 비활성화하세요. 그렇지 않으면 다른 앱으로 전환할 때 다운로드가 일시 중지될 수 있습니다.",
    ),
    "str_please_select_app_mode_": MessageLookupByLibrary.simpleMessage(
      "AI 및 LLM에 대한 숙련도에 따라 앱 모드를 선택하세요.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("스타일"),
    "submit": MessageLookupByLibrary.simpleMessage("제출"),
    "sudoku_easy": MessageLookupByLibrary.simpleMessage("초급"),
    "sudoku_hard": MessageLookupByLibrary.simpleMessage("전문가"),
    "sudoku_medium": MessageLookupByLibrary.simpleMessage("보통"),
    "suggest": MessageLookupByLibrary.simpleMessage("제안"),
    "switch_to_creative_mode_for_better_exp":
        MessageLookupByLibrary.simpleMessage(
          "더 나은 경험을 위해 \'창의적 모드\'로 전환하는 것을 권장합니다",
        ),
    "syncing": MessageLookupByLibrary.simpleMessage("동기화 중"),
    "system_mode": MessageLookupByLibrary.simpleMessage("시스템 설정 따르기"),
    "system_prompt": MessageLookupByLibrary.simpleMessage("시스템 프롬프트"),
    "tag_date": MessageLookupByLibrary.simpleMessage("날짜"),
    "tag_day_of_week": MessageLookupByLibrary.simpleMessage("요일"),
    "tag_time": MessageLookupByLibrary.simpleMessage("시간"),
    "take_photo": MessageLookupByLibrary.simpleMessage("사진 찍기"),
    "target_text": m61,
    "technical_research_group": MessageLookupByLibrary.simpleMessage(
      "기술 연구 그룹",
    ),
    "temperature_with_value": m62,
    "test_data": MessageLookupByLibrary.simpleMessage("테스트 데이터"),
    "test_result": MessageLookupByLibrary.simpleMessage("테스트 결과"),
    "test_results": MessageLookupByLibrary.simpleMessage("테스트 결과"),
    "testing": MessageLookupByLibrary.simpleMessage("테스트 중..."),
    "text": MessageLookupByLibrary.simpleMessage("텍스트"),
    "text_color": MessageLookupByLibrary.simpleMessage("텍스트 색상"),
    "text_completion_mode": MessageLookupByLibrary.simpleMessage("텍스트 완성 모드"),
    "the_puzzle_is_not_valid": MessageLookupByLibrary.simpleMessage(
      "스도쿠가 유효하지 않습니다",
    ),
    "theme_classic": MessageLookupByLibrary.simpleMessage("클래식"),
    "theme_dim": MessageLookupByLibrary.simpleMessage("어둡게"),
    "theme_forest": MessageLookupByLibrary.simpleMessage("소나무 숲"),
    "theme_glacier": MessageLookupByLibrary.simpleMessage("빙하"),
    "theme_light": MessageLookupByLibrary.simpleMessage("밝게"),
    "theme_lights_out": MessageLookupByLibrary.simpleMessage("검정"),
    "theme_midnight": MessageLookupByLibrary.simpleMessage("한밤중"),
    "theme_paper": MessageLookupByLibrary.simpleMessage("종이"),
    "theme_save_failed": MessageLookupByLibrary.simpleMessage(
      "테마를 저장하지 못했습니다. 다시 선택해 주세요.",
    ),
    "theme_styles": MessageLookupByLibrary.simpleMessage("테마"),
    "theme_styles_hint": MessageLookupByLibrary.simpleMessage(
      "앱 전체의 디자인을 선택하세요. 라이트 또는 다크 모드는 디스플레이 설정에서 바꿀 수 있습니다.",
    ),
    "then_you_can_start_to_chat_with_rwkv":
        MessageLookupByLibrary.simpleMessage("그럼 이제 RWKV와 채팅을 시작할 수 있습니다"),
    "think_button_mode_en": m63,
    "think_button_mode_en_long": m64,
    "think_button_mode_en_short": m65,
    "think_button_mode_fast": m66,
    "think_mode_selector_message": MessageLookupByLibrary.simpleMessage(
      "추론 모드는 모델의 추론 성능에 영향을 미칩니다",
    ),
    "think_mode_selector_recommendation": MessageLookupByLibrary.simpleMessage(
      "최소한 \"추론-빠름\"을 선택하는 것을 권장합니다",
    ),
    "think_mode_selector_title": MessageLookupByLibrary.simpleMessage(
      "추론 모드를 선택해주세요",
    ),
    "thinking": MessageLookupByLibrary.simpleMessage("생각 중..."),
    "thinking_mode_alert_footer": MessageLookupByLibrary.simpleMessage("모드"),
    "thinking_mode_auto": m67,
    "thinking_mode_button_auto": MessageLookupByLibrary.simpleMessage("자동"),
    "thinking_mode_button_en": MessageLookupByLibrary.simpleMessage("영어"),
    "thinking_mode_button_en_long": MessageLookupByLibrary.simpleMessage(
      "영어 길게",
    ),
    "thinking_mode_button_en_short": MessageLookupByLibrary.simpleMessage(
      "영어 짧게",
    ),
    "thinking_mode_button_fast": MessageLookupByLibrary.simpleMessage("빠름"),
    "thinking_mode_button_high": MessageLookupByLibrary.simpleMessage("높음"),
    "thinking_mode_button_off": MessageLookupByLibrary.simpleMessage("none"),
    "thinking_mode_high": m68,
    "thinking_mode_off": m69,
    "thinking_mode_template": MessageLookupByLibrary.simpleMessage("사고 모드 템플릿"),
    "thinking_tag_preview": MessageLookupByLibrary.simpleMessage("사고 과정 표시 압축"),
    "thinking_tag_preview_subtitle": MessageLookupByLibrary.simpleMessage(
      "사고 내용을 5줄 미리보기 패널로 표시합니다",
    ),
    "thinking_tag_rendering": MessageLookupByLibrary.simpleMessage("사고 태그"),
    "this_is_the_hardest_sudoku_in_the_world":
        MessageLookupByLibrary.simpleMessage("이것은 세상에서 가장 어려운 스도쿠입니다"),
    "this_model_does_not_support_batch_inference":
        MessageLookupByLibrary.simpleMessage(
          "이 모델은 병렬 추론을 지원하지 않습니다. \'batch\' 태그가 있는 모델을 선택해주세요",
        ),
    "thought_result": MessageLookupByLibrary.simpleMessage("생각 결과"),
    "top_p_with_value": m70,
    "total_count": MessageLookupByLibrary.simpleMessage("총 수"),
    "total_disk_usage": MessageLookupByLibrary.simpleMessage("저장 공간 사용량"),
    "total_test_items": m71,
    "translate": MessageLookupByLibrary.simpleMessage("번역"),
    "translating": MessageLookupByLibrary.simpleMessage("번역 중..."),
    "translation": MessageLookupByLibrary.simpleMessage("번역"),
    "translator_debug_info": MessageLookupByLibrary.simpleMessage("번역기 디버그 정보"),
    "tts": MessageLookupByLibrary.simpleMessage("텍스트 음성 변환"),
    "tts_detail": MessageLookupByLibrary.simpleMessage("RWKV가 음성을 출력하도록 허용"),
    "tts_is_running_please_wait": MessageLookupByLibrary.simpleMessage(
      "TTS가 실행 중입니다. 완료될 때까지 기다려 주세요.",
    ),
    "tts_voice_source_file_panel_hint": MessageLookupByLibrary.simpleMessage(
      "아래 오디오 파일의 목소리로 음성을 생성합니다",
    ),
    "tts_voice_source_file_subtitle": MessageLookupByLibrary.simpleMessage(
      "RWKV가 모방할 WAV 파일 선택",
    ),
    "tts_voice_source_file_title": MessageLookupByLibrary.simpleMessage(
      "음성 파일",
    ),
    "tts_voice_source_my_voice_subtitle": MessageLookupByLibrary.simpleMessage(
      "내 음성을 녹음하여 RWKV가 모방하게 하기",
    ),
    "tts_voice_source_my_voice_title": MessageLookupByLibrary.simpleMessage(
      "내 음성",
    ),
    "tts_voice_source_preset_subtitle": MessageLookupByLibrary.simpleMessage(
      "RWKV에 내장된 프리셋 음성 중에서 선택",
    ),
    "tts_voice_source_preset_title": MessageLookupByLibrary.simpleMessage(
      "프리셋 음성",
    ),
    "tts_voice_source_sheet_subtitle": MessageLookupByLibrary.simpleMessage(
      "아래 방법 중 하나로 음성 샘플을 선택하세요",
    ),
    "tts_voice_source_sheet_title": MessageLookupByLibrary.simpleMessage(
      "RWKV가 모방할 음성을 선택",
    ),
    "turn_transfer": MessageLookupByLibrary.simpleMessage("차례 넘기기"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "ui_font_setting": MessageLookupByLibrary.simpleMessage("UI 글꼴 설정"),
    "ultra_large": MessageLookupByLibrary.simpleMessage("초대형 (140%)"),
    "unknown": MessageLookupByLibrary.simpleMessage("알 수 없음"),
    "unzipping": MessageLookupByLibrary.simpleMessage("압축 해제 중"),
    "update_now": MessageLookupByLibrary.simpleMessage("지금 업데이트"),
    "updated_at": MessageLookupByLibrary.simpleMessage("업데이트 시간"),
    "use_default_line_height": MessageLookupByLibrary.simpleMessage(
      "기본 줄 간격 사용",
    ),
    "use_it_now": MessageLookupByLibrary.simpleMessage("지금 사용하기"),
    "user": MessageLookupByLibrary.simpleMessage("사용자:"),
    "user_message_actions_panel_empty": MessageLookupByLibrary.simpleMessage(
      "이 메시지에 사용할 수 있는 작업이 없습니다",
    ),
    "user_message_actions_panel_switch_branch_subtitle":
        MessageLookupByLibrary.simpleMessage("이전/다음으로 인접한 분기를 전환합니다"),
    "user_message_actions_panel_switch_branch_title":
        MessageLookupByLibrary.simpleMessage("분기 전환"),
    "user_message_actions_panel_title": MessageLookupByLibrary.simpleMessage(
      "메시지 작업",
    ),
    "user_message_branch_switched": MessageLookupByLibrary.simpleMessage(
      "분기를 전환했습니다",
    ),
    "using_custom_directory": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 디렉토리 사용 중",
    ),
    "using_default_directory": MessageLookupByLibrary.simpleMessage(
      "기본 디렉토리 사용 중",
    ),
    "value_must_be_between_0_and_9": MessageLookupByLibrary.simpleMessage(
      "값은 0에서 9 사이여야 합니다",
    ),
    "very_small": MessageLookupByLibrary.simpleMessage("매우 작게 (80%)"),
    "visual_understanding_and_ocr": MessageLookupByLibrary.simpleMessage(
      "시각적 이해 및 OCR",
    ),
    "voice_cloning": MessageLookupByLibrary.simpleMessage("음성 복제"),
    "we_support_npu_socs": MessageLookupByLibrary.simpleMessage(
      "현재 다음 SoC 칩의 NPU를 지원합니다",
    ),
    "web_demo_backend_local_albatross": MessageLookupByLibrary.simpleMessage(
      "로컬 Albatross",
    ),
    "web_demo_backend_local_rwkv_mobile": MessageLookupByLibrary.simpleMessage(
      "로컬 RWKV Mobile",
    ),
    "web_demo_backend_official_cloud": m72,
    "web_demo_cloud": MessageLookupByLibrary.simpleMessage("클라우드"),
    "web_demo_concurrency": MessageLookupByLibrary.simpleMessage("동시 실행 수"),
    "web_demo_continue_editing": MessageLookupByLibrary.simpleMessage("계속 편집"),
    "web_demo_copy_result": MessageLookupByLibrary.simpleMessage("결과 복사"),
    "web_demo_count_penalty": MessageLookupByLibrary.simpleMessage(
      "Count Penalty",
    ),
    "web_demo_custom_prompt": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 프롬프트",
    ),
    "web_demo_empty_description": MessageLookupByLibrary.simpleMessage(
      "아직 생성된 페이지가 없습니다.",
    ),
    "web_demo_empty_title": MessageLookupByLibrary.simpleMessage(
      "HTML 그리드를 생성해 후보를 비교하세요.",
    ),
    "web_demo_endpoint_key_missing": MessageLookupByLibrary.simpleMessage(
      "공식 Web Demo 엔드포인트 키가 설정되지 않았습니다",
    ),
    "web_demo_failed": m73,
    "web_demo_failed_to_open_html": MessageLookupByLibrary.simpleMessage(
      "HTML을 열지 못했습니다",
    ),
    "web_demo_generate_html_grid": MessageLookupByLibrary.simpleMessage(
      "HTML 그리드 생성",
    ),
    "web_demo_html_attached": MessageLookupByLibrary.simpleMessage(
      "선택한 HTML을 다음 요청에 첨부했습니다.",
    ),
    "web_demo_html_context_ready": MessageLookupByLibrary.simpleMessage(
      "HTML 컨텍스트 준비 완료",
    ),
    "web_demo_html_saved": MessageLookupByLibrary.simpleMessage("HTML을 저장했습니다"),
    "web_demo_inline_preview_unavailable": MessageLookupByLibrary.simpleMessage(
      "이 플랫폼에서는 인라인 미리보기를 사용할 수 없습니다.",
    ),
    "web_demo_max_tokens": MessageLookupByLibrary.simpleMessage("최대 토큰 수"),
    "web_demo_no_html_found": MessageLookupByLibrary.simpleMessage(
      "HTML을 찾을 수 없습니다",
    ),
    "web_demo_no_key": MessageLookupByLibrary.simpleMessage("키 없음"),
    "web_demo_no_source_to_copy": MessageLookupByLibrary.simpleMessage(
      "복사할 소스가 없습니다",
    ),
    "web_demo_open_in_browser": MessageLookupByLibrary.simpleMessage(
      "브라우저에서 열기",
    ),
    "web_demo_pages_status": m74,
    "web_demo_penalty_decay": MessageLookupByLibrary.simpleMessage(
      "Penalty Decay",
    ),
    "web_demo_presence_penalty": MessageLookupByLibrary.simpleMessage(
      "Presence Penalty",
    ),
    "web_demo_preset_animation": MessageLookupByLibrary.simpleMessage(
      "동물이 있는 숲을 달리는 자동차의 3D 애니메이션",
    ),
    "web_demo_preset_dashboard": MessageLookupByLibrary.simpleMessage(
      "SaaS 대시보드",
    ),
    "web_demo_preset_product": MessageLookupByLibrary.simpleMessage("제품 페이지"),
    "web_demo_preview_scale_percent": MessageLookupByLibrary.simpleMessage(
      "미리보기 배율 %",
    ),
    "web_demo_preview_scroll_seconds": MessageLookupByLibrary.simpleMessage(
      "미리보기 스크롤 시간(초)",
    ),
    "web_demo_prompt_hint": MessageLookupByLibrary.simpleMessage(
      "생성할 웹 페이지를 설명하세요...",
    ),
    "web_demo_response_missing_content": MessageLookupByLibrary.simpleMessage(
      "RWKV Lightning 응답에 콘텐츠가 없습니다",
    ),
    "web_demo_result_copied": MessageLookupByLibrary.simpleMessage(
      "결과를 복사했습니다",
    ),
    "web_demo_result_label": m75,
    "web_demo_save_html": MessageLookupByLibrary.simpleMessage("HTML 저장"),
    "web_demo_source_title": m76,
    "web_demo_status_complete": MessageLookupByLibrary.simpleMessage("완료"),
    "web_demo_status_live": MessageLookupByLibrary.simpleMessage("실시간"),
    "web_demo_status_parsing": MessageLookupByLibrary.simpleMessage("분석 중"),
    "web_demo_status_waiting": MessageLookupByLibrary.simpleMessage("대기 중"),
    "web_demo_temperature": MessageLookupByLibrary.simpleMessage("Temperature"),
    "web_demo_tokens_and_bytes": m77,
    "web_demo_top_p": MessageLookupByLibrary.simpleMessage("Top P"),
    "web_demo_view_source": MessageLookupByLibrary.simpleMessage("소스 보기"),
    "web_demo_waiting_for_first_tokens": MessageLookupByLibrary.simpleMessage(
      "첫 토큰을 기다리는 중...",
    ),
    "web_demo_waiting_for_html_document": MessageLookupByLibrary.simpleMessage(
      "HTML 문서를 기다리는 중",
    ),
    "web_search": MessageLookupByLibrary.simpleMessage("웹 검색"),
    "web_search_allowance_notice": MessageLookupByLibrary.simpleMessage(
      "무료 사용량은 변경될 수 있습니다. 제한과 초과 요금은 서비스 계정과 공식 요금을 따릅니다.",
    ),
    "web_search_anysearch_notice": MessageLookupByLibrary.simpleMessage(
      "API 키가 필요하지 않습니다. 익명 무료 할당량은 IP 주소별로 공유되며 할당량과 요청 제한은 AnySearch가 결정합니다.",
    ),
    "web_search_balance": MessageLookupByLibrary.simpleMessage(
      "서비스 계정 잔액이나 크레딧이 부족합니다. 제공업체에서 잔액을 확인한 후 다시 시도하세요.",
    ),
    "web_search_brave_allowance": MessageLookupByLibrary.simpleMessage(
      "월 무료 사용량: 미화 5달러 credits. 검색 요금은 1,000회당 5달러입니다.",
    ),
    "web_search_browser": MessageLookupByLibrary.simpleMessage("브라우저 검색"),
    "web_search_browser_notice": MessageLookupByLibrary.simpleMessage(
      "데스크톱 브라우저 검색에는 API 키가 필요하지 않습니다. 브라우저가 준비되지 않았다면 잠시 후 다시 시도하세요.",
    ),
    "web_search_deepseek_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. DeepSeek 플랫폼에 로그인하고 API keys 페이지에서 개인 키를 생성해 복사하세요.\n2. 계정 잔액과 검색 이용 권한을 확인하세요.\n3. 여기에 키를 붙여 넣고 검증 후 활성화를 누르세요. 검증에 성공하면 검색을 켭니다.",
    ),
    "web_search_exa_allowance": MessageLookupByLibrary.simpleMessage(
      "매월 미화 10달러 무료 credits와 가입 시 10달러 추가 제공. 사용량은 검색 및 콘텐츠 옵션에 따라 다릅니다.",
    ),
    "web_search_firecrawl_allowance": MessageLookupByLibrary.simpleMessage(
      "무료 요금제: 매월 1,000 credits, 본문 수집 없는 검색 최대 500회. 요청 속도 제한이 적용됩니다.",
    ),
    "web_search_generic_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. 개인 키 받기에서 본인의 서비스 계정으로 로그인하거나 가입하세요.\n2. API 키를 만들고 검색 권한과 무료 사용량을 확인하세요.\n3. 여기에 키를 붙여 넣고 검증 후 활성화를 누르세요. 검증에 성공하면 검색을 켭니다.",
    ),
    "web_search_get_key": MessageLookupByLibrary.simpleMessage("개인 키 발급"),
    "web_search_invalid_query": MessageLookupByLibrary.simpleMessage(
      "검색어가 비어 있거나 길이 제한을 초과했습니다. 메시지를 줄이고 다시 시도하세요.",
    ),
    "web_search_invalid_response": MessageLookupByLibrary.simpleMessage(
      "검색 서비스의 응답 형식을 지원하지 않습니다.",
    ),
    "web_search_key_auto_apply": MessageLookupByLibrary.simpleMessage(
      "Bearer 접두사 없이 개인 키를 붙여넣고 확인 및 활성화를 선택하세요.",
    ),
    "web_search_key_configured": MessageLookupByLibrary.simpleMessage("키가 설정됨"),
    "web_search_key_help_title": MessageLookupByLibrary.simpleMessage(
      "키 발급 및 설정",
    ),
    "web_search_link_failed": MessageLookupByLibrary.simpleMessage(
      "공식 페이지를 열 수 없습니다. 나중에 다시 시도하세요.",
    ),
    "web_search_missing_key": MessageLookupByLibrary.simpleMessage(
      "개인 API 키를 입력한 다음 이 서비스를 검증하고 활성화하세요.",
    ),
    "web_search_no_results": MessageLookupByLibrary.simpleMessage(
      "검색 결과가 없습니다. 모델이 웹 참고 자료 없이 답변합니다.",
    ),
    "web_search_official_docs": MessageLookupByLibrary.simpleMessage("공식 안내"),
    "web_search_optional_key_notice": MessageLookupByLibrary.simpleMessage(
      "Firecrawl은 키 없는 익명 검색을 지원하지만 요청 속도 제한이 낮습니다. 선택적으로 개인 키를 입력하면 본인 계정의 사용량을 이용합니다.",
    ),
    "web_search_own_key_notice": MessageLookupByLibrary.simpleMessage(
      "본인 계정의 키를 사용하세요. 할당량과 요금은 해당 계정에 적용됩니다. RWKV Chat은 공용 키를 제공하지 않습니다.",
    ),
    "web_search_pricing": MessageLookupByLibrary.simpleMessage("무료 사용량 및 요금"),
    "web_search_privacy_notice": MessageLookupByLibrary.simpleMessage(
      "활성화하면 현재 메시지에서 추출한 검색어를 선택한 서비스로 전송합니다. 이전 대화는 전송하지 않습니다. 답변은 로컬 RWKV가 생성합니다. 서비스 요금이 발생할 수 있습니다.",
    ),
    "web_search_provider": MessageLookupByLibrary.simpleMessage("검색 서비스"),
    "web_search_quota": MessageLookupByLibrary.simpleMessage(
      "계정의 검색 할당량을 모두 사용했습니다. 제공업체의 할당량을 확인하고 복구 후 다시 시도하세요.",
    ),
    "web_search_rate_limit": MessageLookupByLibrary.simpleMessage(
      "요청이 너무 잦거나 서비스 한도에 도달했습니다. 잠시 후 다시 시도하고 계정 할당량을 확인하세요.",
    ),
    "web_search_report_copy_all": MessageLookupByLibrary.simpleMessage(
      "네 항목 모두 복사",
    ),
    "web_search_report_details_action": MessageLookupByLibrary.simpleMessage(
      "상세",
    ),
    "web_search_report_error": MessageLookupByLibrary.simpleMessage("검색 오류"),
    "web_search_report_full_response": MessageLookupByLibrary.simpleMessage(
      "전체 응답",
    ),
    "web_search_report_injected_prompt": MessageLookupByLibrary.simpleMessage(
      "검색 정보가 추가된 사용자 메시지(모델 입력의 일부)",
    ),
    "web_search_report_input": MessageLookupByLibrary.simpleMessage(
      "3. 최종 모델 입력",
    ),
    "web_search_report_input_missing": MessageLookupByLibrary.simpleMessage(
      "이 응답의 전체 엔진 입력은 기록되지 않았습니다. 저장된 검색 보강 사용자 메시지가 있는 경우에도 입력의 일부에 해당합니다.",
    ),
    "web_search_report_input_note": MessageLookupByLibrary.simpleMessage(
      "모델에 실제로 보낸 메시지 원문을 전송 순서대로 표시합니다.",
    ),
    "web_search_report_model_batch": m78,
    "web_search_report_model_call": m79,
    "web_search_report_native_note": MessageLookupByLibrary.simpleMessage(
      "네이티브 런타임의 채팅 템플릿 직렬화 텍스트와 토크나이저 입력은 기록되지 않습니다.",
    ),
    "web_search_report_output": MessageLookupByLibrary.simpleMessage(
      "4. 모델 출력",
    ),
    "web_search_report_output_complete": MessageLookupByLibrary.simpleMessage(
      "생성이 종료되었습니다.",
    ),
    "web_search_report_output_empty": MessageLookupByLibrary.simpleMessage(
      "모델 출력이 비어 있습니다.",
    ),
    "web_search_report_output_generating": MessageLookupByLibrary.simpleMessage(
      "생성 중이며 아래 출력이 계속 갱신됩니다.",
    ),
    "web_search_report_output_paused": MessageLookupByLibrary.simpleMessage(
      "중지 또는 일시 정지되었습니다. 출력이 완전하지 않을 수 있습니다.",
    ),
    "web_search_report_output_unavailable":
        MessageLookupByLibrary.simpleMessage(
          "연결된 응답을 사용할 수 없어 모델 출력을 읽을 수 없습니다.",
        ),
    "web_search_report_query": MessageLookupByLibrary.simpleMessage("검색어"),
    "web_search_report_request": MessageLookupByLibrary.simpleMessage(
      "1. 검색 요청",
    ),
    "web_search_report_request_details": MessageLookupByLibrary.simpleMessage(
      "요청 세부 정보",
    ),
    "web_search_report_request_missing": MessageLookupByLibrary.simpleMessage(
      "이 응답의 검색 요청 스냅샷이 기록되지 않았습니다.",
    ),
    "web_search_report_response_missing": MessageLookupByLibrary.simpleMessage(
      "이 검색의 전체 API 응답이 기록되지 않았습니다. 저장된 참고 자료만 표시합니다.",
    ),
    "web_search_report_results": MessageLookupByLibrary.simpleMessage(
      "2. 검색 결과",
    ),
    "web_search_report_title": MessageLookupByLibrary.simpleMessage("검색 상세 정보"),
    "web_search_report_user_query": MessageLookupByLibrary.simpleMessage(
      "사용자 메시지",
    ),
    "web_search_searchapi_allowance": MessageLookupByLibrary.simpleMessage(
      "가입 체험: 무료 요청 100회. 매월 갱신되지 않는 일회성 체험입니다.",
    ),
    "web_search_serpapi_allowance": MessageLookupByLibrary.simpleMessage(
      "월 무료 사용량: 검색 250회. 계정별 요청 속도 제한도 적용됩니다.",
    ),
    "web_search_serper_allowance": MessageLookupByLibrary.simpleMessage(
      "가입 체험: 무료 검색 2,500회. 매월 갱신되지 않는 일회성 체험입니다.",
    ),
    "web_search_session_key_notice": MessageLookupByLibrary.simpleMessage(
      "키는 앱 실행 중 메모리에만 유지되며 디스크나 시스템 키체인에 저장되지 않습니다. 앱을 다시 시작하면 다시 입력해야 합니다.",
    ),
    "web_search_settings": MessageLookupByLibrary.simpleMessage("검색 설정"),
    "web_search_tavily_allowance": MessageLookupByLibrary.simpleMessage(
      "월 무료 사용량: 1,000 credits. 기본 검색은 요청당 1 credit을 사용합니다.",
    ),
    "web_search_template": MessageLookupByLibrary.simpleMessage("웹 검색 템플릿"),
    "web_search_timeout": MessageLookupByLibrary.simpleMessage(
      "검색 시간이 초과되었습니다. 다시 시도하세요.",
    ),
    "web_search_unauthorized": MessageLookupByLibrary.simpleMessage(
      "키가 유효하지 않거나 만료·취소되었거나 권한이 없습니다. 키를 갱신하거나 계정 권한을 확인하세요.",
    ),
    "web_search_unavailable": MessageLookupByLibrary.simpleMessage(
      "검색을 사용할 수 없습니다. 연결을 확인하고 다시 시도하세요.",
    ),
    "web_search_validate_enable": MessageLookupByLibrary.simpleMessage(
      "검증 후 활성화",
    ),
    "web_search_validating": MessageLookupByLibrary.simpleMessage("연결 검증 중…"),
    "web_search_validation_notice": MessageLookupByLibrary.simpleMessage(
      "이 서비스에 테스트 검색어 “RWKV”를 전송하며 검색 사용량 1회를 소모할 수 있습니다. 검증에 성공하면 검색을 활성화합니다.",
    ),
    "web_search_validation_success": MessageLookupByLibrary.simpleMessage(
      "연결 검증에 성공했습니다.",
    ),
    "web_search_zhihu_global": MessageLookupByLibrary.simpleMessage("즈후 · 웹"),
    "web_search_zhihu_key_steps": MessageLookupByLibrary.simpleMessage(
      "1. Zhihu 데이터 플랫폼에 로그인하고 개인 센터에서 Access Secret을 생성해 복사하세요.\n2. 선택한 검색 서비스의 권한과 할당량을 확인하세요.\n3. 여기에 키를 붙여 넣고 검증 후 활성화를 누르세요. 검증에 성공하면 검색을 켭니다.",
    ),
    "web_search_zhihu_site": MessageLookupByLibrary.simpleMessage("즈후 · 사이트 내"),
    "web_search_zhihu_site_description": MessageLookupByLibrary.simpleMessage(
      "즈후 내부 검색: 커뮤니티 질문, 답변 및 문서.",
    ),
    "web_search_zhihu_web_description": MessageLookupByLibrary.simpleMessage(
      "여러 웹사이트 검색: 공식 페이지, 뉴스 및 기타 웹 자료.",
    ),
    "websocket_service_port": m80,
    "weights_mangement": MessageLookupByLibrary.simpleMessage("가중치 파일 관리"),
    "weights_saving_directory": MessageLookupByLibrary.simpleMessage(
      "가중치 파일 저장 디렉토리",
    ),
    "welcome_to_rwkv_chat": MessageLookupByLibrary.simpleMessage(
      "RWKV 채팅에 오신 것을 환영합니다",
    ),
    "welcome_to_use_rwkv": MessageLookupByLibrary.simpleMessage(
      "RWKV 사용을 환영합니다",
    ),
    "what_is_pth_file_message": MessageLookupByLibrary.simpleMessage(
      "로컬 모델 파일은 다운로드 서버 없이 로컬 파일 시스템에서 직접 로드하는 가중치 파일입니다.\n\nRWKV Chat은 로컬 .pth 파일과 RWKV GGUF 파일 로드를 지원합니다. 다른 모델 계열의 GGUF 파일은 로드 가능한 모델로 표시되지 않습니다.",
    ),
    "what_is_pth_file_title": MessageLookupByLibrary.simpleMessage(
      "로컬 모델 파일이란?",
    ),
    "white": MessageLookupByLibrary.simpleMessage("백"),
    "white_score": MessageLookupByLibrary.simpleMessage("백 점수"),
    "white_wins": MessageLookupByLibrary.simpleMessage("백이 이겼습니다!"),
    "window_id": m81,
    "windows_architecture_mismatch_dialog_message": m82,
    "windows_architecture_mismatch_dialog_title":
        MessageLookupByLibrary.simpleMessage("아키텍처 불일치"),
    "windows_architecture_mismatch_warning": m83,
    "workspace_create": MessageLookupByLibrary.simpleMessage("만들기 및 탐색"),
    "workspace_data": MessageLookupByLibrary.simpleMessage("데이터 및 저장공간"),
    "workspace_tools": MessageLookupByLibrary.simpleMessage("도구"),
    "world": MessageLookupByLibrary.simpleMessage("See"),
    "x_message_selected": MessageLookupByLibrary.simpleMessage("%d개 메시지 선택됨"),
    "x_pages_found": MessageLookupByLibrary.simpleMessage("출처 %d개"),
    "x_tabs": m84,
    "you_are_now_using": m85,
    "you_can_now_start_to_chat_with_rwkv": MessageLookupByLibrary.simpleMessage(
      "이제 RWKV와 채팅을 시작할 수 있습니다",
    ),
    "you_can_record_your_voice_and_let_rwkv_to_copy_it":
        MessageLookupByLibrary.simpleMessage("목소리를 녹음하여 RWKV가 복사하도록 할 수 있습니다."),
    "you_can_select_a_role_to_chat": MessageLookupByLibrary.simpleMessage(
      "채팅할 역할을 선택할 수 있습니다",
    ),
    "your_device": MessageLookupByLibrary.simpleMessage("기기: "),
    "your_voice_is_empty": MessageLookupByLibrary.simpleMessage(
      "음성 데이터가 비어 있습니다. 마이크를 확인해주세요",
    ),
    "your_voice_is_too_short": MessageLookupByLibrary.simpleMessage(
      "목소리가 너무 짧습니다. 목소리를 얻으려면 버튼을 더 오래 누르고 계세요.",
    ),
    "zh_to_en": MessageLookupByLibrary.simpleMessage("중->영"),
  };
}
