import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/learn_map/presentation/learn_screen.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';
import 'package:rootlearn_stocks/features/mastery/presentation/mastery_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_complete_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_screen.dart';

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

ModulePack _pack() {
  final raw = File('assets/content/packs/phase1_core/m03.json')
      .readAsStringSync();
  return parseModulePack(contentMap(jsonDecode(raw))).pack!;
}

Widget _wrap(AppDatabase db, Widget home) {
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
        home: Scaffold(
          backgroundColor: RLTheme.dark().scaffoldBackgroundColor,
          body: home,
        ),
      ),
    ),
  );
}

Future<void> _pump(WidgetTester tester, Widget home) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(home);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _completeM3(AppDatabase db, {int? mastery}) async {
  for (var i = 1; i <= 4; i++) {
    await db
        .into(db.lessonProgress)
        .insertOnConflictUpdate(
          LessonProgressCompanion.insert(
            lessonId: 'm3-l$i',
            moduleId: 'M3',
            completed: true,
            bestScorePct: 100,
            lastStepIndex: 0,
          ),
        );
  }
  await db
      .into(db.moduleProgress)
      .insertOnConflictUpdate(
        ModuleProgressCompanion.insert(
          moduleId: 'M3',
          status: mastery != null && mastery >= 5 ? 'mastered' : 'completed',
          lessonsCompleted: 4,
          bestMasteryScorePct: Value(mastery),
          masteryAttempts: mastery == null ? 0 : 1,
          completedAt: Value(DateTime.utc(2026, 12, 24)),
        ),
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_loadFonts);

  testWidgets('home golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pump(tester, _wrap(db, const LearnScreen()));
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Hi, Aarav'), findsNothing);
    await expectLater(
      find.byType(LearnScreen),
      matchesGoldenFile('goldens/m6_home.png'),
    );
  });

  testWidgets('module list golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pump(
      tester,
      _wrap(db, ModuleScreen(moduleId: 'M3', initialPack: _pack())),
    );
    expect(find.text('Lessons'), findsOneWidget);
    await expectLater(
      find.byType(ModuleScreen),
      matchesGoldenFile('goldens/m6_module.png'),
    );
  });

  testWidgets('completed module golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _completeM3(db, mastery: 6);
    await _pump(
      tester,
      _wrap(db, ModuleScreen(moduleId: 'M3', initialPack: _pack())),
    );
    expect(find.text('Completed · Mastered'), findsOneWidget);
    expect(find.text('See module completion'), findsOneWidget);
    await expectLater(
      find.byType(ModuleScreen),
      matchesGoldenFile('goldens/m6_module_complete.png'),
    );
  });

  testWidgets('lesson 2 card golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final lesson = _pack().lessons[1];
    await _pump(
      tester,
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    expect(find.text('COMPARE'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m6_lesson2.png'),
    );
  });

  testWidgets('lesson 3 card golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final lesson = _pack().lessons[2];
    await _pump(
      tester,
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    expect(find.text('MEET THE SIGNALS'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m6_lesson3.png'),
    );
  });

  testWidgets('lesson 4 card golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final lesson = _pack().lessons[3];
    await _pump(
      tester,
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    expect(find.text('SAME SHAPE, DIFFERENT PLACE'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m6_lesson4.png'),
    );
  });

  testWidgets('mastery question golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pump(
      tester,
      _wrap(db, MasteryScreen(moduleId: 'M3', initialPack: _pack())),
    );
    expect(find.text('On a red candle, where is the Close?'), findsOneWidget);
    await expectLater(
      find.byType(MasteryScreen),
      matchesGoldenFile('goldens/m6_mastery.png'),
    );
  });

  testWidgets('mastery result golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _pump(
      tester,
      _wrap(db, MasteryScreen(moduleId: 'M3', initialPack: _pack())),
    );
    const answers = <String>[
      'Bottom of the body',
      'Spinning Top',
      'Bearish Marubozu',
      'Shooting Star',
      'Follow-through, volume and a sensible location',
      'Yes, location at support gives it more meaning',
    ];
    for (var i = 0; i < answers.length; i++) {
      await tester.ensureVisible(find.text(answers[i]));
      await tester.tap(find.text(answers[i]));
      await tester.pump();
      await tester.tap(
        find.text(i == answers.length - 1 ? 'See result' : 'Next question'),
      );
      await tester.pump();
    }
    expect(find.text('Mastery check passed'), findsOneWidget);
    await expectLater(
      find.byType(MasteryScreen),
      matchesGoldenFile('goldens/m6_mastery_result.png'),
    );
  });

  testWidgets('completion golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _completeM3(db);
    await _pump(tester, _wrap(db, const ModuleCompleteScreen(moduleId: 'M3')));
    expect(find.text('Completed'), findsOneWidget);
    await expectLater(
      find.byType(ModuleCompleteScreen),
      matchesGoldenFile('goldens/m6_complete.png'),
    );
  });

  testWidgets('home with M3 complete golden', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _completeM3(db, mastery: 5);
    await _pump(tester, _wrap(db, const LearnScreen()));
    expect(find.text('Completed · Mastered'), findsOneWidget);
    await expectLater(
      find.byType(LearnScreen),
      matchesGoldenFile('goldens/m6_home_m3_complete.png'),
    );
  });
}
