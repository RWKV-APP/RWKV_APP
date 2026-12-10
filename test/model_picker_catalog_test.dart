import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rwkv_mobile_flutter/rwkv.dart';
import 'package:zone/func/model_picker.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/file_info.dart';
import 'package:zone/model/model_picker_style.dart';
import 'package:zone/widgets/model_picker_catalog.dart';

void main() {
  test('older, missing, and invalid preferences use Original', () {
    expect(ModelPickerStyle.fromId(null), ModelPickerStyle.original);
    expect(ModelPickerStyle.fromId('removed-style'), ModelPickerStyle.original);
    expect(ModelPickerStyle.fromId(2), ModelPickerStyle.original);
    for (final style in ModelPickerStyle.values) {
      expect(ModelPickerStyle.fromId(style.name), style);
    }
  });

  test('group name removes a known variant suffix and retains model qualifiers', () {
    expect(modelPickerGroupName(_mlx), 'RWKV7-G1L 2.9B');
    expect(modelPickerGroupName(_coreML), 'RWKV7-G1L 2.9B');
    expect(modelPickerGroupName(_file('RWKV7-G1L 2.9B (Fine-tuned)', .mlx, 2.9)), 'RWKV7-G1L 2.9B (Fine-tuned)');
    expect(modelPickerGroupName(_file('RWKV7-G1L 2.9B (Palm CPU, W4)', .palm, 2.9)), 'RWKV7-G1L 2.9B');
    expect(modelPickerGroupName(_file('RWKV7-G1L 2.9B (8 Elite)', .qnn, 2.9, soc: ['8 Elite'])), 'RWKV7-G1L 2.9B');
  });

  testWidgets('backend and parameter filters intersect without changing the catalog', (tester) async {
    await _pumpCatalog(tester, style: .filters, width: 850);
    final backendLabel = tester.getRect(find.text('Runtime engine'));
    final parameterLabel = tester.getRect(find.text('Parameter count'));
    expect(backendLabel.bottom, lessThan(tester.getTopLeft(find.byType(DropdownButton<String>)).dy));
    expect(parameterLabel.bottom, lessThan(tester.getTopLeft(find.byType(DropdownButton<double>)).dy));
    expect(find.text('MLX package'), findsOneWidget);
    expect(find.text('Core ML package'), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('MLX').last);
    await tester.pumpAndSettle();
    expect(find.text('Core ML package'), findsNothing);
    expect(find.text('Small MLX package'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<double>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2.9B').last);
    await tester.pumpAndSettle();
    expect(find.text('MLX package'), findsOneWidget);
    expect(find.text('Small MLX package'), findsNothing);
  });

  testWidgets('wide desktop picks a model in the left column and shows its variants at right', (tester) async {
    await _pumpCatalog(tester, style: .grouped, width: 900);
    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.text('Runs on · GPU / NPU'), findsOneWidget);
    expect(find.text('Runs on · GPU'), findsOneWidget);
    expect(find.text('Core ML package'), findsOneWidget);
    expect(find.text('Small MLX package'), findsNothing);
    await tester.tap(find.text('RWKV7-G1L 1.5B'));
    await tester.pumpAndSettle();
    expect(find.text('Small MLX package'), findsOneWidget);
    expect(find.text('Core ML package'), findsNothing);
  });

  for (final (mobile, width) in [(true, 390.0), (false, 390.0), (true, 850.0)]) {
    testWidgets('inline model groups at width $width with mobile=$mobile', (tester) async {
      await _pumpCatalog(tester, style: .grouped, width: width, mobile: mobile);
      expect(find.byType(ExpansionTile), findsNWidgets(2));
      expect(find.text('Runs on · GPU / NPU'), findsOneWidget);
      expect(find.text('Core ML package'), findsNothing);
      await tester.tap(find.text('RWKV7-G1L 2.9B'));
      await tester.pumpAndSettle();
      expect(find.text('Core ML package'), findsOneWidget);
      expect(find.text('MLX package'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('quick search matches by name and reports no results in a compact view', (tester) async {
    await _pumpCatalog(tester, style: .search, width: 330, mobile: true);
    await tester.enterText(find.byType(TextField), '  1.5b ');
    await tester.pumpAndSettle();
    expect(find.text('Small MLX package'), findsOneWidget);
    expect(find.text('MLX package'), findsNothing);
    await tester.enterText(find.byType(TextField), 'unmatched');
    await tester.pumpAndSettle();
    expect(find.text('No matching models'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

final _mlx = _file('RWKV7-G1L 2.9B (MLX)', .mlx, 2.9);
final _coreML = _file('RWKV7-G1L 2.9B (CoreML)', .coreml, 2.9);
final _small = _file('RWKV7-G1L 1.5B (MLX)', .mlx, 1.5);

FileInfo _file(String name, Backend backend, double size, {List<String> soc = const []}) => FileInfo.fromJSON({
  'name': name,
  'url': 'https://example.invalid/${Uri.encodeComponent(name)}.gguf',
  'fileSize': 1200,
  'platforms': ['windows', 'android'],
  'backends': [backend.asArgument],
  'modelSize': size,
  'socLimitations': soc,
});

Future<void> _pumpCatalog(WidgetTester tester, {required ModelPickerStyle style, required double width, bool mobile = false}) async {
  await tester.binding.setSurfaceSize(Size(width, 720));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(
          child: ModelPickerCatalog(
            style: style,
            mobile: mobile,
            entries: [
              (file: _mlx, row: const Text('MLX package')),
              (file: _coreML, row: const Text('Core ML package')),
              (file: _small, row: const Text('Small MLX package')),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
