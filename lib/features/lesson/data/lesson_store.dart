import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:learning_engine/learning_engine.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';

/// Persists mid-lesson state so a kill or background restores the same step.
class LessonStore {
  const new(this._db);

  final AppDatabase _db;

  static const int sessionId = 0;

  Future<void> saveSession({
    required LessonSnapshot snapshot,
    required String route,
    required DateTime startedAt,
    String? drillId,
  }) async {
    await _db
        .into(_db.activeSession)
        .insertOnConflictUpdate(
          ActiveSessionCompanion.insert(
            id: const Value(sessionId),
            route: route,
            drillId: Value(drillId),
            stepIndex: snapshot.stepIndex,
            answersJson: jsonEncode(snapshot.toJson()),
            startedAt: startedAt,
          ),
        );
    final existing = await progress(snapshot.lessonId);
    await _db
        .into(_db.lessonProgress)
        .insertOnConflictUpdate(
          LessonProgressCompanion.insert(
            lessonId: snapshot.lessonId,
            moduleId: existing?.moduleId ?? 'M3',
            completed: existing?.completed ?? false,
            bestScorePct: existing?.bestScorePct ?? 0,
            lastStepIndex: snapshot.stepIndex,
            lastOpenedAt: Value(startedAt),
          ),
        );
  }

  Future<LessonSnapshot?> loadSession(String lessonId) async {
    final row = await (_db.select(
      _db.activeSession,
    )..where((tbl) => tbl.id.equals(sessionId))).getSingleOrNull();
    if (row == null) return null;
    final decoded = jsonDecode(row.answersJson);
    if (decoded is! Map) return null;
    final snapshot = LessonSnapshot.fromJson(
      decoded.map((key, value) => MapEntry(key.toString(), value as Object?)),
    );
    if (snapshot.lessonId != lessonId) return null;
    return snapshot;
  }

  Future<DateTime?> sessionStartedAt() async {
    final row = await (_db.select(
      _db.activeSession,
    )..where((tbl) => tbl.id.equals(sessionId))).getSingleOrNull();
    return row?.startedAt;
  }

  Future<void> recordAttempt({
    required String drillId,
    required String drillType,
    required String moduleId,
    required bool passed,
    required int durationMs,
    required DateTime attemptedAt,
  }) async {
    await _db
        .into(_db.drillAttempts)
        .insert(
          DrillAttemptsCompanion.insert(
            drillId: drillId,
            drillType: drillType,
            moduleId: moduleId,
            source: 'lesson',
            passed: passed,
            scorePct: passed ? 100 : 0,
            durationMs: durationMs,
            attemptedAt: attemptedAt,
          ),
        );
  }

  Future<int> attemptCount(String drillId) async {
    final rows = await (_db.select(
      _db.drillAttempts,
    )..where((tbl) => tbl.drillId.equals(drillId))).get();
    return rows.length;
  }

  Future<void> completeLesson({
    required String lessonId,
    required String moduleId,
    required int scorePct,
    required DateTime completedAt,
  }) async {
    final existing = await (_db.select(
      _db.lessonProgress,
    )..where((tbl) => tbl.lessonId.equals(lessonId))).getSingleOrNull();
    final best = existing == null
        ? scorePct
        : (scorePct > existing.bestScorePct ? scorePct : existing.bestScorePct);
    await _db
        .into(_db.lessonProgress)
        .insertOnConflictUpdate(
          LessonProgressCompanion.insert(
            lessonId: lessonId,
            moduleId: moduleId,
            completed: true,
            bestScorePct: best,
            lastStepIndex: 0,
            lastOpenedAt: Value(completedAt),
          ),
        );
    await (_db.delete(
      _db.activeSession,
    )..where((tbl) => tbl.id.equals(sessionId))).go();
  }

  Future<LessonProgressData?> progress(String lessonId) {
    return (_db.select(
      _db.lessonProgress,
    )..where((tbl) => tbl.lessonId.equals(lessonId))).getSingleOrNull();
  }
}
