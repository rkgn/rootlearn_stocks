import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learning_engine/learning_engine.dart';
import 'package:rootlearn_stocks/app/app.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_controller.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_store.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_screen.dart';
import 'package:rootlearn_stocks/ui/rl_lesson_row.dart';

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

ModulePack _m1() {
  final raw = File('assets/content/packs/phase1_core/m01.json')
      .readAsStringSync();
  return parseModulePack(contentMap(jsonDecode(raw))).pack!;
}

void main() {
  test('M1 pack has 12 lessons and the spec drill types', () {
    final pack = _m1();
    expect(pack.lessons, hasLength(12));
    expect(pack.mastery, hasLength(10));
    expect(pack.passScore, 8);
    final types = <String>{
      for (final lesson in pack.lessons)
        for (final drill in lesson.drills) drill.type,
    };
    expect(
      types,
      containsAll(<String>[
        'CONCEPT_SORT',
        'CHARGES_CALCULATOR',
        'CORPORATE_ACTION_SIM',
        'PREDICT_REPLAY',
      ]),
    );
  });

  testWidgets('first run opens the disclaimer and records the step', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          firebaseReadyProvider.overrideWithValue(false),
          databaseProvider.overrideWithValue(db),
          connectivityControllerProvider.overrideWith(_OnlineController.new),
        ],
        child: const RootLearnApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Before you start'), findsOneWidget);
    expect(
      find.text(
        'Simulated educational data only. Not SEBI-registered investment advice.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Daily goal'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Start from basics'), findsOneWidget);
    expect(find.text('Jump to any chapter'), findsOneWidget);
    expect(
      find.text('Not sure where to start? Take a 3-minute placement →'),
      findsOneWidget,
    );
    expect(
      find.text('No sign-up · Every chapter is open · 18+ for F&O content'),
      findsOneWidget,
    );
  });

  testWidgets('placement can be skipped and no chapter is locked', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          firebaseReadyProvider.overrideWithValue(false),
          databaseProvider.overrideWithValue(db),
          connectivityControllerProvider.overrideWith(_OnlineController.new),
        ],
        child: const RootLearnApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(
      find.text('Not sure where to start? Take a 3-minute placement →'),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Optional placement'), findsOneWidget);
    expect(
      find.text('Only suggests a starting chapter. Nothing gets locked.'),
      findsOneWidget,
    );
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('All chapters'), findsOneWidget);
    expect(
      find.text('Stock Market Basics for Absolute Beginners'),
      findsOneWidget,
    );
    expect(find.text('F&O Foundations & Leverage Risk'), findsOneWidget);
  });

  testWidgets('M1 module lists all 12 lessons and open status labels', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          databaseProvider.overrideWithValue(db),
        ],
        child: MaterialApp(
          theme: RLTheme.dark(),
          home: ModuleScreen(moduleId: 'M1', initialPack: _m1()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('What a share is & why companies list'), findsOneWidget);
    expect(find.text('NOT STARTED'), findsWidgets);
    final status = tester.widget<Text>(find.text('NOT STARTED').first);
    expect(status.style?.fontSize, 9.5);
    expect(status.style?.fontWeight, FontWeight.w700);
    await tester.scrollUntilVisible(
      find.text('Mutual funds & SIPs as the alternative'),
      300,
    );
    expect(find.text('Mutual funds & SIPs as the alternative'), findsOneWidget);
    expect(find.byType(RlLessonRow), findsWidgets);
  });

  testWidgets('home greeting is neutral and pluralizes one chapter', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db.completeOnboarding(dailyGoalMin: 10);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          firebaseReadyProvider.overrideWithValue(false),
          databaseProvider.overrideWithValue(db),
          connectivityControllerProvider.overrideWith(_OnlineController.new),
        ],
        child: const RootLearnApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.textContaining('Aarav'), findsNothing);
    expect(find.textContaining('0 chapters completed'), findsOneWidget);
  });

  testWidgets('onboarding records drop-off funnel events', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    late final ProviderContainer container;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          firebaseReadyProvider.overrideWithValue(false),
          databaseProvider.overrideWithValue(db),
          connectivityControllerProvider.overrideWith(_OnlineController.new),
        ],
        child: Builder(
          builder: (context) {
            container = ProviderScope.containerOf(context);
            return const RootLearnApp();
          },
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('I understand'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Jump to any chapter'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final names = container
        .read(analyticsPipelineProvider)
        .debugLog
        .map((event) => event.name)
        .toList();
    expect(names, contains('onboarding_step_viewed'));
    expect(
      container
          .read(analyticsPipelineProvider)
          .debugLog
          .where((event) => event.name == 'onboarding_step_viewed')
          .map((event) => event.properties['step']),
      containsAll(<String>['disclaimer', 'daily_goal', 'start_choice']),
    );
    expect(names, contains('onboarding_completed'));
    expect(find.text('All chapters'), findsOneWidget);
  });

  testWidgets(
    'a prediction stays locked until replay finishes and survives reopening',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final store = LessonStore(db);
      final lesson = _m1().lessons.first;
      final drill = lesson.drills.last;
      await store.saveSession(
        snapshot: LessonSnapshot(
          lessonId: lesson.id,
          stepIndex: lesson.stepCount - 1,
          answers: {lesson.drills[2].id: 'correct'},
        ),
        route: '/lesson/${lesson.id}',
        startedAt: DateTime.utc(2026),
      );
      Future<void> openDrill() async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appConfigProvider.overrideWithValue(AppConfig.defaults()),
              databaseProvider.overrideWithValue(db),
            ],
            child: MaterialApp(
              theme: RLTheme.dark(),
              home: LessonScreen(lessonId: lesson.id, initialLesson: lesson),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
      }

      int? visible() =>
          tester.widget<RlCandleChart>(find.byType(RlCandleChart)).revealCount;
      await openDrill();
      expect(visible(), 1);
      expect(find.text('₹418.00'), findsOneWidget);
      expect(find.text('₹404.00'), findsNothing);
      await tester.ensureVisible(find.text('Bearish'));
      await tester.tap(find.text('Bearish'));
      await tester.pump();
      expect(find.text('Replaying…'), findsOneWidget);
      expect(find.text('Bullish'), findsNothing);
      await tester.pump(const Duration(milliseconds: 320));
      expect(visible(), 2);
      expect(find.text('₹410.00'), findsOneWidget);
      expect(find.text('Correct'), findsNothing);
      expect(find.text('Finish lesson'), findsNothing);
      await tester.pump(const Duration(milliseconds: 320));
      expect(visible(), 3);
      expect(find.text('₹404.00'), findsOneWidget);
      expect(find.text('Correct'), findsOneWidget);
      expect(find.text('Finish lesson'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await openDrill();
      expect(visible(), 3);
      expect(find.text('Correct'), findsOneWidget);
      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.text('DRILL 3 OF 4'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await openDrill();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(visible(), 3);
      expect(find.text('Correct'), findsOneWidget);
      expect(await store.attemptCount(drill.id), 1);
    },
  );

  testWidgets('charges drill accepts the computed breakeven', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final lesson = _m1().lessons.firstWhere((item) => item.id == 'm1-l7');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(AppConfig.defaults()),
          databaseProvider.overrideWithValue(db),
        ],
        child: MaterialApp(
          theme: RLTheme.dark(),
          home: LessonScreen(lessonId: lesson.id, initialLesson: lesson),
        ),
      ),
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
    expect(find.textContaining('Sell ₹430'), findsNothing);
    const schedule = ChargeSchedule(
      id: 'equity_delivery_discount_broker_v1',
      brokerageFlat: 0,
      brokeragePct: 0,
      brokerageCap: 0,
      sttBuy: 0.001,
      sttSell: 0.001,
      exchangeTxn: 0.0000297,
      sebi: 0.000001,
      stampBuy: 0.00015,
      gst: 0.18,
      dpSell: 15.93,
    );
    final expected = const ChargeCalculator().breakevenSellPrice(
      schedule: schedule,
      buyPrice: 420,
      quantity: 100,
    );
    await tester.enterText(find.byType(TextField), expected.toStringAsFixed(2));
    await tester.tap(find.text('Check price'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Correct'), findsOneWidget);
  });
}
