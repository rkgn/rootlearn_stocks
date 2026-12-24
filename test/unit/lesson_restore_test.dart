import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learning_engine/learning_engine.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_store.dart';

void main() {
  test('mid-lesson snapshot survives a store reload', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final store = LessonStore(db);
    const snapshot = LessonSnapshot(
      lessonId: 'm3-l1',
      stepIndex: 2,
      answers: <String, String>{'m3-l1-d1': 'wrong'},
      pendingPick: 'body',
      builderIndex: 12,
    );
    await store.saveSession(
      snapshot: snapshot,
      route: '/lesson/m3-l1',
      startedAt: DateTime.utc(2026, 12, 24, 10),
      drillId: 'm3-l1-d1',
    );

    final restored = await store.loadSession('m3-l1');
    expect(restored, isNotNull);
    expect(restored!.stepIndex, 2);
    expect(restored.pendingPick, 'body');
    expect(restored.answers['m3-l1-d1'], 'wrong');
    expect(restored.builderIndex, 12);
    expect(await store.loadSession('other'), isNull);
  });
}
