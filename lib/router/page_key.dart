// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:flutter_roleplay/flutter_roleplay.dart';
import 'package:flutter_roleplay/services/role_play_manage.dart';
import 'package:go_router/go_router.dart';

// Project imports:
import 'package:zone/page/advanced_sesttings.dart';
import 'package:zone/page/albatross.dart';
import 'package:zone/page/api_server.dart';
import 'package:zone/page/batch_slot_preview.dart';
import 'package:zone/page/benchmark.dart';
import 'package:zone/page/chat.dart';
import 'package:zone/page/completion/completion_page.dart';
import 'package:zone/page/conversation.dart';
import 'package:zone/page/font_settings.dart';
import 'package:zone/page/home.dart';
import 'package:zone/page/journal.dart';
import 'package:zone/page/learning.dart';
import 'package:zone/page/ocr.dart';
import 'package:zone/page/othello.dart';
import 'package:zone/page/see.dart';
import 'package:zone/page/settings.dart';
import 'package:zone/page/sudoku.dart';
import 'package:zone/page/talk.dart';
import 'package:zone/page/test.dart';
import 'package:zone/page/test_2.dart';
import 'package:zone/page/translator.dart';
import 'package:zone/page/web_demo.dart';
import 'package:zone/page/weight_manager.dart';
import 'package:zone/router/router.dart';
import 'package:zone/widgets/model_selector.dart';
import 'package:zone/widgets/role_play_item.dart';
import 'package:zone/widgets/tts_group_item.dart';

enum PageKey {
  translator,
  chat,
  completion,
  conversation,
  settings,
  advancedSettings,
  fontSettings,
  benchmark,
  batchSlotPreview,
  othello,
  sudoku,
  rolePlaying,
  home,
  talk,
  neko,
  lambada,
  see,
  ocr,
  weightManager,
  albatross,
  test,
  test2,
  apiServer,
  webDemo,
  learning,
  journal,
  ;

  String get path => "/$name";

  bool get hasTransition => {chat, completion, advancedSettings, fontSettings, rolePlaying, learning, journal}.contains(this);

  Widget scaffold(Map<String, String> param) => switch (this) {
    chat => const PageChat(),
    neko => const PageChat(),
    talk => const PageTalk(),
    othello => const PageOthello(),
    completion => const CompletionPage(),
    sudoku => const PageSudoku(),
    home => const PageHome(),
    conversation => const PageConversation(),
    settings => const PageSettings(),
    weightManager => const PageWeightManager(),
    albatross => const PageAlbatross(),
    translator => const PageTranslator(),
    benchmark => const PageBenchmark(),
    batchSlotPreview => const PageBatchSlotPreview(),
    lambada => const PageBenchmark(),
    advancedSettings => const PageAdvancedSettings(),
    fontSettings => const PageFontSettings(),
    see => const PageSee(),
    rolePlaying => RoleplayManage.goRolePlay(
      param['roleName'] ?? '',
      getContext()!,
      onUpdateRolePlaySessionRequired: () => updateRolePlayConversations(),
      onModelDownloadRequired: (type) {
        if (type == RoleplayManageModelType.chat) {
          ModelSelector.show(rolePlayOnly: true);
        } else {
          ModelSelector.show(preferredDemoType: .tts);
        }
      },
      changeModelCallback: (modelInfo) {
        if (modelInfo?.modelType == RoleplayManageModelType.chat) {
          rolePlayCurrentModel = modelInfo;
          ModelSelector.show(rolePlayOnly: true);
        } else {
          rolePlayTTSModel = modelInfo;
          ModelSelector.show(preferredDemoType: .tts);
        }
      },
    ),
    ocr => const PageOcr(),
    test => const PageTest(),
    test2 => const PageTest2(),
    apiServer => const PageApiServer(),
    webDemo => const PageWebDemo(),
    learning => const PageLearning(),
    journal => const PageJournal(),
  };

  GoRoute get route {
    if (PageKey.tabs.contains(this)) {
      return GoRoute(
        path: path,
        redirect: this == webDemo ? _redirectMobileHiddenPage : null,
        pageBuilder: (context, state) => NoTransitionPage(child: scaffold({})),
      );
    }

    Widget buildScaffold(BuildContext _, GoRouterState state) => scaffold(state.extra as Map<String, String>? ?? {});

    return GoRoute(
      path: path,
      redirect: this == webDemo ? _redirectMobileHiddenPage : null,
      builder: buildScaffold,
      // go_router 18 does not recognize the Flutter SDK's MaterialApp.
      pageBuilder: !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
          ? (context, state) => CupertinoPage<void>(
              key: state.pageKey,
              name: state.name ?? state.path,
              arguments: <String, String>{...state.pathParameters, ...state.uri.queryParameters},
              restorationId: state.pageKey.value,
              child: Builder(builder: (context) => buildScaffold(context, state)),
            )
          : null,
    );
  }

  static String get initialLocation => first.path;

  static PageKey get first {
    return .home;
  }

  static List<PageKey> get tabs => [home, conversation, settings];
}

String? _redirectMobileHiddenPage(BuildContext context, GoRouterState state) {
  final _ = (context, state);
  if (Platform.isAndroid || Platform.isIOS) return PageKey.home.path;
  return null;
}
