import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';

Future<void> _loadFonts() async {
  Future<void> load(String family, List<String> assets) async {
    final loader = FontLoader(family);
    for (final asset in assets) {
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }

  await load('Outfit', const [
    'assets/fonts/static/Outfit-Medium.ttf',
    'assets/fonts/static/Outfit-SemiBold.ttf',
    'assets/fonts/static/Outfit-Bold.ttf',
    'assets/fonts/static/Outfit-ExtraBold.ttf',
  ]);
  await load('Inter', const [
    'assets/fonts/static/Inter-Regular.ttf',
    'assets/fonts/static/Inter-Medium.ttf',
    'assets/fonts/static/Inter-SemiBold.ttf',
    'assets/fonts/static/Inter-Bold.ttf',
  ]);
  await load('JetBrains Mono', const [
    'assets/fonts/static/JetBrainsMono-Regular.ttf',
    'assets/fonts/static/JetBrainsMono-Medium.ttf',
    'assets/fonts/static/JetBrainsMono-SemiBold.ttf',
    'assets/fonts/static/JetBrainsMono-Bold.ttf',
  ]);
}

LessonContent _lesson() {
  final raw = File('assets/content/packs/phase1_core/m03.json')
      .readAsStringSync();
  return parseModulePack(contentMap(jsonDecode(raw))).pack!.lessons.first;
}

Widget _wrap(AppDatabase db) {
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(AppConfig.defaults()),
      databaseProvider.overrideWithValue(db),
    ],
    child: MediaQuery(
      data: const MediaQueryData(
        size: Size(390, 844),
        devicePixelRatio: 1,
        disableAnimations: true,
      ),
      child: MaterialApp(
        theme: RLTheme.dark(),
        home: LessonScreen(lessonId: 'm3-l1', initialLesson: _lesson()),
      ),
    ),
  );
}

Future<void> _pumpLesson(WidgetTester tester, AppDatabase db) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_wrap(db));
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    if (find.text('BUILD A CANDLE').evaluate().isNotEmpty ||
        find.text('DRILL 1 OF 2').evaluate().isNotEmpty ||
        find.text('DRILL 2 OF 2').evaluate().isNotEmpty ||
        find.text('Resumed where you left off').evaluate().isNotEmpty) {
      return;
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_loadFonts);

  testWidgets('lesson card builder golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_card_builder.png'),
    );
  });

  testWidgets('lesson card parts golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_card_parts.png'),
    );
  });

  testWidgets('lesson drill golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.tap(find.text('Start drills'));
    await tester.pump();
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_drill.png'),
    );
  });

  testWidgets('lesson correct feedback golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.tap(find.text('Start drills'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('drill-part-lower')));
    await tester.pump();
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_correct.png'),
    );
  });

  testWidgets('lesson incorrect feedback golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.tap(find.text('Start drills'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('drill-part-body')));
    await tester.pump();
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_incorrect.png'),
    );
  });

  testWidgets('lesson restored after kill golden', (tester) async {
    final dir = Directory.systemTemp.createTempSync('rl-lesson-golden');
    addTearDown(() {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });
    final file = File('${dir.path}/lesson.sqlite');
    var db = AppDatabase.forTesting(NativeDatabase(file));
    await _pumpLesson(tester, db);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.tap(find.text('Start drills'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('drill-part-lower')));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await db.close();

    db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await _pumpLesson(tester, db);
    expect(find.text('Resumed where you left off'), findsOneWidget);
    expect(find.text('DRILL 2 OF 2'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m5_lesson_restored.png'),
    );
  });
}
