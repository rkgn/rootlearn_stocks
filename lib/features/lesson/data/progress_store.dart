import 'package:drift/drift.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';

class ModuleSnapshot {
  const new({
    required this.moduleId,
    required this.completedLessonIds,
    required this.lessonCount,
    this.bestMasteryScore,
    this.masteryAttempts = 0,
    this.status = 'not_started',
    this.masteryPassScore = 5,
  });

  final String moduleId;
  final Set<String> completedLessonIds;
  final int lessonCount;
  final int? bestMasteryScore;
  final int masteryAttempts;
  final String status;
  final int masteryPassScore;

  int get doneCount => completedLessonIds.length;

  bool get lessonsComplete => lessonCount > 0 && doneCount >= lessonCount;

  bool get mastered =>
      (bestMasteryScore ?? 0) >= masteryPassScore && lessonsComplete;

  String get statusLabel {
    if (mastered) return 'Completed · Mastered';
    if (lessonsComplete) return 'Completed';
    return 'In progress';
  }
}

class LearningSnapshot {
  const new({
    required this.completedLessons,
    required this.modules,
    required this.streakDays,
  });

  final int completedLessons;
  final Map<String, ModuleSnapshot> modules;
  final int streakDays;

  int completedChapters(Map<String, int> lessonCounts) {
    var count = 0;
    for (final entry in lessonCounts.entries) {
      final done = modules[entry.key]?.doneCount ?? 0;
      if (entry.value > 0 && done >= entry.value) count += 1;
    }
    return count;
  }
}

/// Reads and writes module, lesson and mastery progress.
class ProgressStore {
  const new(this._db);

  final AppDatabase _db;

  static const masteryPassScore = 5;
  static const masteryQuestionCount = 6;

  static int passScoreFor(String moduleId) => moduleId == 'M1' ? 8 : 5;

  Future<Set<String>> completedLessons(String moduleId) async {
    final rows =
        await (_db.select(_db.lessonProgress)..where(
              (tbl) =>
                  tbl.moduleId.equals(moduleId) & tbl.completed.equals(true),
            ))
            .get();
    return rows.map((row) => row.lessonId).toSet();
  }

  Future<ModuleSnapshot> module(String moduleId, {int lessonCount = 4}) async {
    final done = await completedLessons(moduleId);
    final row = await (_db.select(
      _db.moduleProgress,
    )..where((tbl) => tbl.moduleId.equals(moduleId))).getSingleOrNull();
    return ModuleSnapshot(
      moduleId: moduleId,
      completedLessonIds: done,
      lessonCount: lessonCount,
      bestMasteryScore: row?.bestMasteryScorePct,
      masteryAttempts: row?.masteryAttempts ?? 0,
      status: row?.status ?? 'not_started',
      masteryPassScore: passScoreFor(moduleId),
    );
  }

  Future<LearningSnapshot> learning({
    required Map<String, int> lessonCounts,
  }) async {
    final rows = await _db.select(_db.lessonProgress).get();
    final completed = rows.where((row) => row.completed).length;
    final modules = <String, ModuleSnapshot>{};
    for (final entry in lessonCounts.entries) {
      modules[entry.key] = await module(entry.key, lessonCount: entry.value);
    }
    final streak = await (_db.select(
      _db.streakState,
    )..where((tbl) => tbl.id.equals(0))).getSingleOrNull();
    return LearningSnapshot(
      completedLessons: completed,
      modules: modules,
      streakDays: streak?.current ?? 0,
    );
  }

  Future<void> syncModule({
    required String moduleId,
    required int lessonCount,
    required DateTime now,
  }) async {
    final snapshot = await module(moduleId, lessonCount: lessonCount);
    final mastered = snapshot.mastered;
    final complete = snapshot.lessonsComplete;
    final existing = await (_db.select(
      _db.moduleProgress,
    )..where((tbl) => tbl.moduleId.equals(moduleId))).getSingleOrNull();
    await _db
        .into(_db.moduleProgress)
        .insertOnConflictUpdate(
          ModuleProgressCompanion.insert(
            moduleId: moduleId,
            status: mastered
                ? 'mastered'
                : complete
                ? 'completed'
                : snapshot.doneCount > 0
                ? 'in_progress'
                : 'not_started',
            lessonsCompleted: snapshot.doneCount,
            bestMasteryScorePct: Value(existing?.bestMasteryScorePct),
            masteryAttempts: existing?.masteryAttempts ?? 0,
            completedAt: Value(
              complete ? (existing?.completedAt ?? now) : existing?.completedAt,
            ),
          ),
        );
  }

  Future<void> recordMastery({
    required String moduleId,
    required int score,
    required int lessonCount,
    required DateTime now,
  }) async {
    final existing = await (_db.select(
      _db.moduleProgress,
    )..where((tbl) => tbl.moduleId.equals(moduleId))).getSingleOrNull();
    final best = existing?.bestMasteryScorePct;
    final nextBest = best == null || score > best ? score : best;
    await _db
        .into(_db.moduleProgress)
        .insertOnConflictUpdate(
          ModuleProgressCompanion.insert(
            moduleId: moduleId,
            status: existing?.status ?? 'in_progress',
            lessonsCompleted: existing?.lessonsCompleted ?? 0,
            bestMasteryScorePct: Value(nextBest),
            masteryAttempts: (existing?.masteryAttempts ?? 0) + 1,
            completedAt: Value(existing?.completedAt),
          ),
        );
    await syncModule(moduleId: moduleId, lessonCount: lessonCount, now: now);
  }
}
