// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

// Project imports:
import 'package:zone/widgets/glitter_overlay.dart';
import 'package:zone/args.dart';
import 'package:zone/config.dart';
import 'package:zone/func/debug_trace.dart';
import 'package:zone/func/extensions/num.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/material_symbols_keepalive.dart';
import 'package:zone/model/language.dart';
import 'package:zone/router/router.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/debugger.dart';
import 'package:zone/widgets/floating_performace_info.dart';
import 'package:zone/widgets/input_bar_debugger.dart';

const _sentryRelease = String.fromEnvironment('SENTRY_RELEASE');
const _sentryDist = String.fromEnvironment('SENTRY_DIST');

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  keepUsedMaterialSymbols();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await _loadEnv();
  await P.init();
  if (kDebugMode) {
    await _debugAppRunner();
  } else {
    await _sentryAppRunner();
  }
  // runApp(const _TestApp());
  await Args.nativeSplashPreserveDurationInMS.msLater;
  FlutterNativeSplash.remove();
}

/// 主要是测试 App 在当前的编译配置下, 能不能正常启动
// ignore: unused_element
class _TestApp extends StatelessWidget {
  const _TestApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}

Future<void> _loadEnv() async {
  try {
    await dotenv.load(fileName: ".env");
    Config.xApiKey = dotenv.env["x-api-key"] ?? "";
  } catch (e) {
    qqe(e);
    if (!kDebugMode) Sentry.captureException(e, stackTrace: StackTrace.current);
  }
}

Future<void> _sentryAppRunner() async {
  await SentryFlutter.init(
    _configureSentry,
    appRunner: () {
      _runZoneApp();
    },
  );
}

Future<void> _debugAppRunner() async {
  _runZoneApp();
}

void _runZoneApp() {
  runApp(const _StateWrapper());
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(_postFirstFrameInit());
  });
}

Future<void> _postFirstFrameInit() async {
  await P.postFirstFrameInit();
}

FutureOr<void> _configureSentry(SentryFlutterOptions options) {
  if (defaultTargetPlatform == TargetPlatform.windows) {
    final directory = P.app.effectiveDocumentsDir.q;
    if (directory != null) options.nativeDatabasePath = join(directory.path, '.sentry-native');
  }
  options.dsn = 'https://320015d75031601a48829d02f17a8394@o4506895545597952.ingest.us.sentry.io/4508996340482048';
  if (_sentryRelease.isNotEmpty) options.release = _sentryRelease;
  if (_sentryDist.isNotEmpty) options.dist = _sentryDist;
  options.tracesSampleRate = kDebugMode ? 1.0 : .05;
  // ignore: experimental_member_use
  options.profilesSampleRate = kDebugMode ? 1.0 : .05;
  options.debug = kDebugMode;
  options.diagnosticLevel = SentryLevel.warning;
  if (kReleaseMode) {
    options.environment = 'production';
    options.enableTombstone = true;
  } else if (kProfileMode) {
    options.environment = 'testing';
  } else {
    options.environment = 'development';
  }
}

final _supportedLocales = Language.values.where((e) => e != Language.none).map((e) => e.locale).toList();

class _StateWrapper extends ConsumerWidget {
  const _StateWrapper();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    P.app.firstContextGot(context);
    return const StateWrapper(child: _App());
  }
}

class _App extends ConsumerWidget {
  const _App();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferredThemeMode = ref.watch(P.app.preferredThemeMode);
    final appTheme = ref.watch(P.app.theme);
    final appStyle = ref.watch(P.preference.appStyle);
    final brightness = appTheme.isLight ? Brightness.light : Brightness.dark;
    final appColorScheme = appTheme.colorScheme;
    final modalBarrierColor = appTheme.pagerDim.withValues(alpha: .25);

    final bottomSheetTheme = BottomSheetThemeData(
      backgroundColor: appTheme.settingBg,
      modalBarrierColor: modalBarrierColor,
    );

    final appBarTheme = AppBarTheme(
      scrolledUnderElevation: 0,
      backgroundColor: appTheme.scaffoldBg,
    );

    final preferredUIFont = ref.watch(P.preference.preferredUIFont);
    final _ = ref.watch(P.preference.preferredMonospaceFont);
    final effectiveFont = (preferredUIFont == null || preferredUIFont.isEmpty || preferredUIFont == 'System') ? null : preferredUIFont;

    final baseTheme = ThemeData(
      fontFamily: effectiveFont,
      fontFamilyFallback: Config.fontFamilyFallback,
      brightness: brightness,
      colorScheme: appColorScheme,
      primaryColor: appColorScheme.primary,
      primaryColorLight: appColorScheme.primaryContainer,
      appBarTheme: appBarTheme,
      scaffoldBackgroundColor: appTheme.scaffoldBg,
      bottomSheetTheme: bottomSheetTheme,
      typography: Typography.material2018(),
    );
    final themeData = appStyle.applyTo(baseTheme, customFont: effectiveFont != null);

    return MaterialApp.router(
      color: appTheme.scaffoldBg,
      supportedLocales: _supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: preferredThemeMode,
      themeAnimationDuration: MediaQuery.maybeOf(context)?.disableAnimations == true
          ? Duration.zero
          : Duration(milliseconds: appStyle.motionMs),
      theme: themeData,
      darkTheme: themeData,
      routerConfig: kRouter,
      builder: _builder,
    );
  }

  Widget _builder(BuildContext context, Widget? child) {
    final appTheme = P.app.theme.q;
    return _LocaleWrapper(
      child: _TextScaleWrapper(
        child: Stack(
          children: [
            Positioned(left: 0, right: 0, top: 0, bottom: 0, child: Container(color: appTheme.scaffoldBg)),
            ?child,
            const GlitterOverlay(),
            const FloatingPerformaceInfo(),
            const InputBarDebugger(),
            const Alert(),
            if (kDebugMode) const Debugger(),
          ],
        ),
      ),
    );
  }
}

class _TextScaleWrapper extends ConsumerWidget {
  final Widget child;

  const _TextScaleWrapper({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferredTextScaleFactor = ref.watch(P.preference.preferredTextScaleFactor);
    if (preferredTextScaleFactor == P.preference.textScaleFactorSystem) return child;
    return MediaQuery.withClampedTextScaling(
      minScaleFactor: preferredTextScaleFactor,
      maxScaleFactor: preferredTextScaleFactor,
      child: child,
    );
  }
}

class _LocaleWrapper extends ConsumerWidget {
  final Widget child;

  const _LocaleWrapper({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(P.preference.preferredLanguage);
    Locale locale = language.resolved.locale;
    return Localizations.override(
      context: context,
      locale: locale,
      child: child,
    );
  }
}
