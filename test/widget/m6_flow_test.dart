import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/app.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_controller.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';
import 'package:rootlearn_stocks/features/mastery/presentation/mastery_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_screen.dart';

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
    child: MaterialApp(
      theme: RLTheme.dark(),
      home: MediaQuery(
        data: const MediaQueryData(
          size: Size(390, 844),
          disableAnimations: true,
        ),
        child: home,
      ),
    ),
  );
}

void main() {
  testWidgets('module list shows all four M3 lessons', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      _wrap(db, ModuleScreen(moduleId: 'M3', initialPack: _pack())),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('OHLC anatomy (body vs wick)'), findsOneWidget);
    expect(
      find.text('Momentum candles (Marubozu, Spinning Top, Doji)'),
      findsOneWidget,
    );
    expect(
      find.text('Reversal signals (Hammer, Shooting Star, Engulfing)'),
      findsOneWidget,
    );
    expect(find.text('Context beats single candles'), findsOneWidget);
    expect(find.text('OPTIONAL MASTERY CHECK'), findsOneWidget);
  });

  testWidgets('mastery pass at 5 of 6 marks the module mastered', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final store = ProgressStore(db);
    for (final id in <String>['m3-l1', 'm3-l2', 'm3-l3', 'm3-l4']) {
      await db
          .into(db.lessonProgress)
          .insert(
            LessonProgressCompanion.insert(
              lessonId: id,
              moduleId: 'M3',
              completed: true,
              bestScorePct: 100,
              lastStepIndex: 0,
            ),
          );
    }

    await tester.pumpWidget(
      _wrap(db, MasteryScreen(moduleId: 'M3', initialPack: _pack())),
    );
    await tester.pump();

    const answers = <String>[
      'Bottom of the body',
      'Spinning Top',
      'Bearish Marubozu',
      'Shooting Star',
      'Follow-through, volume and a sensible location',
      'No, location never matters',
    ];
    for (var i = 0; i < answers.length; i++) {
      await tester.tap(find.text(answers[i]));
      await tester.pump();
      await tester.tap(
        find.text(i == answers.length - 1 ? 'See result' : 'Next question'),
      );
      await tester.pump();
    }

    expect(find.text('Mastery check passed'), findsOneWidget);
    expect(find.text('83%'), findsOneWidget);
    final snapshot = await store.module('M3');
    expect(snapshot.bestMasteryScore, 5);
    expect(snapshot.mastered, isTrue);
    expect(snapshot.statusLabel, 'Completed · Mastered');
  });

  test('skipping mastery leaves a finished module Completed', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    for (final id in <String>['m3-l1', 'm3-l2', 'm3-l3', 'm3-l4']) {
      await db
          .into(db.lessonProgress)
          .insert(
            LessonProgressCompanion.insert(
              lessonId: id,
              moduleId: 'M3',
              completed: true,
              bestScorePct: 80,
              lastStepIndex: 0,
            ),
          );
    }
    final store = ProgressStore(db);
    await store.syncModule(
      moduleId: 'M3',
      lessonCount: 4,
      now: DateTime.utc(2026, 12, 24),
    );
    final snapshot = await store.module('M3');
    expect(snapshot.lessonsComplete, isTrue);
    expect(snapshot.mastered, isFalse);
    expect(snapshot.statusLabel, 'Completed');
  });

  testWidgets('Learn tab opens the M3 module', (tester) async {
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
    expect(find.text('Hi, Aarav'), findsNothing);
    expect(find.textContaining('0 chapters completed'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Reading Price & Candlesticks'),
      200,
    );
    await tester.tap(find.text('Reading Price & Candlesticks'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('4 lessons · all open'), findsOneWidget);
    expect(find.text('OHLC anatomy (body vs wick)'), findsOneWidget);
  });

  testWidgets('finished module shows Completed · Mastered without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    for (final id in <String>['m3-l1', 'm3-l2', 'm3-l3', 'm3-l4']) {
      await db
          .into(db.lessonProgress)
          .insert(
            LessonProgressCompanion.insert(
              lessonId: id,
              moduleId: 'M3',
              completed: true,
              bestScorePct: 100,
              lastStepIndex: 0,
            ),
          );
    }
    await ProgressStore(db).recordMastery(
      moduleId: 'M3',
      score: 6,
      lessonCount: 4,
      now: DateTime.utc(2026, 12, 24),
    );

    await tester.pumpWidget(
      _wrap(db, ModuleScreen(moduleId: 'M3', initialPack: _pack())),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Completed · Mastered'), findsOneWidget);
    expect(find.text('Best score: 6/6 · Passed'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('See module completion'), 200);
    expect(find.text('See module completion'), findsOneWidget);
    expect(tester.takeException(), equals(null));
  });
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
