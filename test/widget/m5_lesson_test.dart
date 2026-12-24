import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_catalog.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';

Future<void> _waitForLesson(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    if (find.text('BUILD A CANDLE').evaluate().isNotEmpty ||
        find.text('DRILL 1 OF 2').evaluate().isNotEmpty ||
        find.text('DRILL 2 OF 2').evaluate().isNotEmpty ||
        find.text('Resumed where you left off').evaluate().isNotEmpty ||
        find.text('Lesson complete').evaluate().isNotEmpty) {
      return;
    }
  }
}

LessonContent _lesson() {
  final raw = File('assets/content/packs/phase1_core/m03.json')
      .readAsStringSync();
  return parseModulePack(contentMap(jsonDecode(raw))).pack!.lessons.first;
}

Widget _app(AppDatabase db) {
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(AppConfig.defaults()),
      databaseProvider.overrideWithValue(db),
    ],
    child: MaterialApp(
      theme: RLTheme.dark(),
      home: MediaQuery(
        data: const MediaQueryData(
          size: Size(390, 844),
          disableAnimations: true,
        ),
        child: LessonScreen(lessonId: 'm3-l1', initialLesson: _lesson()),
      ),
    ),
  );
}

void main() {
  testWidgets('bundled catalog loads M3 lesson 1', (tester) async {
    final lesson = await tester.runAsync(
      () => const LessonCatalog().lesson('m3-l1'),
    );
    expect(lesson?.title, 'OHLC anatomy (body vs wick)');
    expect(lesson?.cards, hasLength(2));
    expect(lesson?.drills, hasLength(2));
  });

  testWidgets('M3 lesson 1 plays cards, drills and feedback', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(_app(db));
    await _waitForLesson(tester);

    expect(find.text('BUILD A CANDLE'), findsOneWidget);
    expect(find.text('Drag through one session'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pump();

    expect(find.text('EXPLORE'), findsOneWidget);
    expect(find.text('Body vs wick: tap each part'), findsOneWidget);
    await tester.tap(find.byKey(const Key('tap-part-body')));
    await tester.pump();
    expect(find.text('Body'), findsWidgets);

    await tester.tap(find.text('Start drills'));
    await tester.pump();
    expect(find.text('DRILL 1 OF 2'), findsOneWidget);
    expect(
      find.text(
        'Tap the part of the candle that shows the lowest price of the session.',
      ),
      findsOneWidget,
    );
    expect(find.text('Answer to continue'), findsOneWidget);

    await tester.tap(find.byKey(const Key('drill-part-body')));
    await tester.pump();
    expect(find.text('Not quite'), findsOneWidget);
    expect(find.textContaining('Correct answer:'), findsOneWidget);
    expect(find.textContaining('Lower wick'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('DRILL 2 OF 2'), findsOneWidget);
    await tester.tap(find.text('At the bottom of the body'));
    await tester.pump();
    expect(find.text('Correct'), findsOneWidget);

    await tester.tap(find.text('Finish lesson'));
    await tester.pump();
    expect(find.text('Lesson complete'), findsOneWidget);
    expect(find.text('Score 50%'), findsOneWidget);
  });

  testWidgets(
    'lesson restores the saved position after the database is killed',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final dir = Directory.systemTemp.createTempSync('rl-lesson-restore');
      addTearDown(() {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      });
      final file = File('${dir.path}/lesson.sqlite');

      var db = AppDatabase.forTesting(NativeDatabase(file));
      await tester.pumpWidget(_app(db));
      await _waitForLesson(tester);
      await tester.tap(find.text('Next'));
      await tester.pump();
      await tester.tap(find.text('Start drills'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('drill-part-lower')));
      await tester.pump();
      expect(find.text('Correct'), findsOneWidget);
      await tester.tap(find.text('Next'));
      await tester.pump();
      expect(find.text('DRILL 2 OF 2'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await db.close();

      db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);
      await tester.pumpWidget(_app(db));
      await _waitForLesson(tester);

      expect(find.text('Resumed where you left off'), findsOneWidget);
      expect(find.text('DRILL 2 OF 2'), findsOneWidget);
      expect(find.text('Correct'), findsNothing);
      expect(
        find.text(
          'A green candle has its Open at ₹420 and its Close at ₹431. Where is the Open drawn?',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('lesson start and drill answers go through analytics', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    late ProviderContainer container;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          databaseProvider.overrideWithValue(db),
        ],
        child: Builder(
          builder: (context) {
            container = ProviderScope.containerOf(context);
            return MaterialApp(
              theme: RLTheme.dark(),
              home: LessonScreen(lessonId: 'm3-l1', initialLesson: _lesson()),
            );
          },
        ),
      ),
    );
    await _waitForLesson(tester);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.tap(find.text('Start drills'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('drill-part-lower')));
    await tester.pump();

    final names = container
        .read(analyticsPipelineProvider)
        .debugLog
        .map((event) => event.name)
        .toList();
    expect(names, contains(AnalyticsEvents.lessonStarted));
    expect(names, contains(AnalyticsEvents.drillAnswered));
  });
}
