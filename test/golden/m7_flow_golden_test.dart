import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/app.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_controller.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';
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

class _OnlineController extends ConnectivityController {
  @override
  ConnectivityGateState build() {
    return const ConnectivityGateState(
      status: ConnectivityStatus.online,
      blocked: false,
      checking: false,
    );
  }
}

class _OfflineController extends ConnectivityController {
  @override
  ConnectivityGateState build() {
    return const ConnectivityGateState(
      status: ConnectivityStatus.offline,
      blocked: true,
      checking: false,
    );
  }
}

ModulePack _m1() {
  final raw = File('assets/content/packs/phase1_core/m01.json')
      .readAsStringSync();
  return parseModulePack(contentMap(jsonDecode(raw))).pack!;
}

LessonContent _lesson(String id) {
  return _m1().lessons.firstWhere((lesson) => lesson.id == id);
}

Future<AppDatabase> _db({bool done = false}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  if (done) await db.completeOnboarding(dailyGoalMin: 10);
  return db;
}

Widget _app(AppDatabase db, {required ConnectivityController Function() gate}) {
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(AppConfig.defaults()),
      firebaseReadyProvider.overrideWithValue(false),
      databaseProvider.overrideWithValue(db),
      connectivityControllerProvider.overrideWith(gate),
    ],
    child: const RootLearnApp(),
  );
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

Future<void> _phone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_loadFonts);

  testWidgets('connectivity gate golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OfflineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(
      find.text(
        'RootLearn – Stocks needs an internet connection to continue. Your progress is saved.',
      ),
      findsOneWidget,
    );
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_connectivity.png'),
    );
  });

  testWidgets('disclaimer golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Before you start'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_disclaimer.png'),
    );
  });

  testWidgets('daily goal golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Daily goal'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_daily_goal.png'),
    );
  });

  testWidgets('welcome golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Start from basics'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_welcome.png'),
    );
  });

  testWidgets('placement golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(
      find.text('Not sure where to start? Take a 3-minute placement →'),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Optional placement'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_placement.png'),
    );
  });

  testWidgets('chapter map golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('All chapters'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_chapter_map.png'),
    );
  });

  testWidgets('M1 module golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    await tester.pumpWidget(
      _wrap(db, ModuleScreen(moduleId: 'M1', initialPack: _m1())),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('What a share is & why companies list'), findsOneWidget);
    await expectLater(
      find.byType(ModuleScreen),
      matchesGoldenFile('goldens/m7_m1_module.png'),
    );
  });

  testWidgets('M1 lesson card golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    await tester.pumpWidget(
      _wrap(
        db,
        LessonScreen(lessonId: 'm1-l1', initialLesson: _lesson('m1-l1')),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('A share is a small piece of a company.'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_m1_lesson.png'),
    );
  });

  testWidgets('order flow golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    await tester.pumpWidget(
      _wrap(
        db,
        LessonScreen(lessonId: 'm1-l6', initialLesson: _lesson('m1-l6')),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Replay the flow'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_order_flow.png'),
    );
  });

  testWidgets('concept sort golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    final lesson = _lesson('m1-l11');
    await tester.pumpWidget(
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    for (var i = 0; i < lesson.cards.length; i++) {
      await tester.tap(
        find.text(i + 1 == lesson.cards.length ? 'Start drills' : 'Next'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Check sort'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_concept_sort.png'),
    );
  });

  testWidgets('charges calculator golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    final lesson = _lesson('m1-l7');
    await tester.pumpWidget(
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    for (var i = 0; i < lesson.cards.length; i++) {
      await tester.tap(
        find.text(i + 1 == lesson.cards.length ? 'Start drills' : 'Next'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Check price'), findsOneWidget);
    expect(find.textContaining('sell price still unknown'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_charges.png'),
    );
  });

  testWidgets('corporate action golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    final lesson = _lesson('m1-l10');
    await tester.pumpWidget(
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    for (var i = 0; i < lesson.cards.length; i++) {
      await tester.tap(
        find.text(i + 1 == lesson.cards.length ? 'Start drills' : 'Next'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Apply the event'), findsOneWidget);
    expect(find.textContaining('After the event:'), findsNothing);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_corporate_action.png'),
    );
  });

  testWidgets('predict replay golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    final lesson = _lesson('m1-l1');
    await tester.pumpWidget(
      _wrap(db, LessonScreen(lessonId: lesson.id, initialLesson: lesson)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    for (var i = 0; i < lesson.cards.length; i++) {
      await tester.tap(
        find.text(i + 1 == lesson.cards.length ? 'Start drills' : 'Next'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    for (var i = 0; i < 3; i++) {
      await tester.tap(
        find.text(lesson.drills[i].options[lesson.drills[i].correctIndex ?? 0]),
      );
      await tester.pump();
      await tester.tap(find.text('Next'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Bullish'), findsOneWidget);
    await expectLater(
      find.byType(LessonScreen),
      matchesGoldenFile('goldens/m7_predict_replay.png'),
    );
  });

  testWidgets('placement result golden', (tester) async {
    await _phone(tester);
    final db = await _db();
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(
      find.text('Not sure where to start? Take a 3-minute placement →'),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      if (find.text('Optional placement').evaluate().isNotEmpty) break;
    }
    expect(find.text('Optional placement'), findsOneWidget);
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text(_placementAnswers[i]), findsOneWidget);
      await tester.tap(find.text(_placementAnswers[i]));
      await tester.pump();
      await tester.tap(find.text(i == 11 ? 'See suggestion' : 'Next'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.textContaining('Suggested start:'), findsOneWidget);
    expect(find.text('Open suggested'), findsOneWidget);
    expect(find.text('Browse all modules'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('goldens/m7_placement_result.png'),
    );
  });

  testWidgets('open chapter outline golden', (tester) async {
    await _phone(tester);
    final db = await _db(done: true);
    addTearDown(db.close);
    await tester.pumpWidget(_wrap(db, const ModuleScreen(moduleId: 'M2')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Order book & bid-ask spread'), findsOneWidget);
    expect(find.textContaining('Nothing is locked.'), findsOneWidget);
    await expectLater(
      find.byType(ModuleScreen),
      matchesGoldenFile('goldens/m7_m2_outline.png'),
    );
  });
}

const _placementAnswers = <String>[
  'Part-ownership of the company',
  'Demat account',
  'Next working day',
  'Price was pushed down from the high',
  'Stronger participation',
  'Noise compared with higher timeframes',
  'A zone where price has stopped falling before',
  'Price with earnings',
  'Possible reversal pattern that can fail',
  'A right, not an obligation, to buy',
  'Resistance',
  'Most lost money',
];
