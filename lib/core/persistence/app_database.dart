import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class ModuleProgress extends Table {
  TextColumn get moduleId => text()();
  TextColumn get status => text()();
  IntColumn get lessonsCompleted => integer()();
  IntColumn get bestMasteryScorePct => integer().nullable()();
  IntColumn get masteryAttempts => integer()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {moduleId};
}

class LessonProgress extends Table {
  TextColumn get lessonId => text()();
  TextColumn get moduleId => text()();
  BoolColumn get completed => boolean()();
  IntColumn get bestScorePct => integer()();
  IntColumn get lastStepIndex => integer()();
  DateTimeColumn get lastOpenedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {lessonId};
}

class DrillAttempts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get drillId => text()();
  TextColumn get drillType => text()();
  TextColumn get moduleId => text()();
  TextColumn get source => text()();
  BoolColumn get passed => boolean()();
  IntColumn get scorePct => integer()();
  IntColumn get durationMs => integer()();
  DateTimeColumn get attemptedAt => dateTime()();
}

class SrsReviewQueue extends Table {
  TextColumn get drillId => text()();
  TextColumn get moduleId => text()();
  IntColumn get step => integer()();
  IntColumn get repetitions => integer()();
  DateTimeColumn get nextDueAt => dateTime()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {drillId};
}

class DailyStreakLog extends Table {
  TextColumn get localDateYmd => text()();
  BoolColumn get lessonCompleted => boolean()();
  BoolColumn get challengeCompleted => boolean()();
  IntColumn get drillsCompleted => integer()();
  BoolColumn get freezeUsed => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {localDateYmd};
}

class StreakState extends Table {
  IntColumn get id => integer()();
  IntColumn get current => integer()();
  IntColumn get longest => integer()();
  IntColumn get freezesStored => integer()();
  TextColumn get lastActiveYmd => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class DailyChallenge extends Table {
  TextColumn get localDateYmd => text()();
  IntColumn get seed => integer()();
  TextColumn get drillIdsJson => text()();
  TextColumn get resultsJson => text()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {localDateYmd};
}

class ReplaySessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get seed => integer()();
  IntColumn get startingCapital => integer()();
  IntColumn get endingCapital => integer()();
  RealColumn get maxDrawdownPct => real()();
  IntColumn get riskRuleViolations => integer()();
  TextColumn get tradesJson => text()();
  DateTimeColumn get playedAt => dateTime()();
}

class ReplayInProgress extends Table {
  IntColumn get id => integer()();
  IntColumn get seed => integer()();
  IntColumn get candleIndex => integer()();
  IntColumn get cash => integer()();
  TextColumn get positionJson => text().nullable()();
  TextColumn get ordersJson => text()();
  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ActiveSession extends Table {
  IntColumn get id => integer()();
  TextColumn get route => text()();
  TextColumn get drillId => text().nullable()();
  IntColumn get stepIndex => integer()();
  TextColumn get answersJson => text()();
  DateTimeColumn get startedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PlacementResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get scoreByAreaJson => text()();
  TextColumn get suggestedModuleId => text()();
  DateTimeColumn get takenAt => dateTime()();
}

class UserPrefs extends Table {
  IntColumn get id => integer()();
  BoolColumn get onboardingDone => boolean()();
  DateTimeColumn get disclaimerAcceptedAt => dateTime().nullable()();
  DateTimeColumn get fno18ConfirmedAt => dateTime().nullable()();
  IntColumn get dailyGoalMin => integer()();
  TextColumn get suggestedStartModuleId => text().nullable()();
  TextColumn get themeMode => text()();
  BoolColumn get hapticsOn => boolean()();
  BoolColumn get reduceMotionFollowSystem => boolean()();
  BoolColumn get notificationsOn => boolean()();
  TextColumn get reminderTime => text()();
  BoolColumn get analyticsOptOut => boolean()();
  BoolColumn get crashReportsOptOut => boolean()();
  BoolColumn get courseCompleted => boolean()();
  BoolColumn get capstoneCompleted => boolean()();
  TextColumn get contentPackVersionsJson => text()();
  TextColumn get schemaNote => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ContentOverrides extends Table {
  TextColumn get packId => text()();
  TextColumn get version => text()();
  TextColumn get sha256 => text()();
  TextColumn get localPath => text()();
  DateTimeColumn get installedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {packId};
}

class InstallInfo extends Table {
  IntColumn get id => integer()();
  TextColumn get installId => text()();
  DateTimeColumn get installedAt => dateTime()();
  IntColumn get sessionCount => integer()();
  BoolColumn get firstSessionDone => boolean()();
  DateTimeColumn get onboardingCompletedAt => dateTime().nullable()();
  TextColumn get lastRetentionBucketSent => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AnalyticsQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get eventName => text()();
  TextColumn get propsJson => text()();
  DateTimeColumn get createdAt => dateTime()();
}

class AdFrequencyState extends Table {
  IntColumn get id => integer()();
  TextColumn get dayYmd => text()();
  IntColumn get shownToday => integer()();
  IntColumn get shownThisSession => integer()();
  DateTimeColumn get lastShownAt => dateTime().nullable()();
  IntColumn get rewardedToday => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ConsentState extends Table {
  IntColumn get id => integer()();
  TextColumn get attStatus => text()();
  TextColumn get adConsent => text()();
  BoolColumn get adsPrivacyOptOut => boolean()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    ModuleProgress,
    LessonProgress,
    DrillAttempts,
    SrsReviewQueue,
    DailyStreakLog,
    StreakState,
    DailyChallenge,
    ReplaySessions,
    ReplayInProgress,
    ActiveSession,
    PlacementResults,
    UserPrefs,
    ContentOverrides,
    InstallInfo,
    AnalyticsQueue,
    AdFrequencyState,
    ConsentState,
  ],
)
class AppDatabase extends _$AppDatabase {
  new([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'rootlearn_stocks'));

  // Drift names the generated super parameter `e`, so a matching super
  // parameter would be unreadable. Keep the public name `executor`.
  // ignore: use_super_parameters
  new forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;

  Future<UserPref> ensurePrefs() async {
    final existing = await (select(
      userPrefs,
    )..where((row) => row.id.equals(0))).getSingleOrNull();
    if (existing != null) return existing;
    await into(userPrefs).insert(
      UserPrefsCompanion.insert(
        id: const Value(0),
        onboardingDone: false,
        dailyGoalMin: 10,
        themeMode: 'dark',
        hapticsOn: true,
        reduceMotionFollowSystem: true,
        notificationsOn: false,
        reminderTime: '20:30',
        analyticsOptOut: false,
        crashReportsOptOut: false,
        courseCompleted: false,
        capstoneCompleted: false,
        contentPackVersionsJson: '{}',
        schemaNote: 'v1',
      ),
    );
    return await (select(
      userPrefs,
    )..where((row) => row.id.equals(0))).getSingle();
  }

  Future<void> acceptDisclaimer(DateTime now) async {
    await ensurePrefs();
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(disclaimerAcceptedAt: Value(now)),
    );
  }

  Future<void> setDailyGoalMin(int minutes) async {
    await ensurePrefs();
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(dailyGoalMin: Value(minutes)),
    );
  }

  Future<void> completeOnboarding({
    required int dailyGoalMin,
    String? suggestedStartModuleId,
  }) async {
    await ensurePrefs();
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(
        onboardingDone: const Value(true),
        dailyGoalMin: Value(dailyGoalMin),
        suggestedStartModuleId: Value(suggestedStartModuleId),
      ),
    );
  }

  Future<void> savePlacement({
    required String scoreByAreaJson,
    required String suggestedModuleId,
    required DateTime takenAt,
  }) async {
    await ensurePrefs();
    await into(placementResults).insert(
      PlacementResultsCompanion.insert(
        scoreByAreaJson: scoreByAreaJson,
        suggestedModuleId: suggestedModuleId,
        takenAt: takenAt,
      ),
    );
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(suggestedStartModuleId: Value(suggestedModuleId)),
    );
  }

  Future<void> setAnalyticsOptOut(bool value) async {
    await ensurePrefs();
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(analyticsOptOut: Value(value)),
    );
  }

  Future<void> setCrashReportsOptOut(bool value) async {
    await ensurePrefs();
    await (update(userPrefs)..where((row) => row.id.equals(0))).write(
      UserPrefsCompanion(crashReportsOptOut: Value(value)),
    );
  }

  Future<InstallInfoData> ensureInstall(String installId, DateTime now) async {
    final existing = await (select(
      installInfo,
    )..where((row) => row.id.equals(0))).getSingleOrNull();
    if (existing != null) return existing;
    await into(installInfo).insert(
      InstallInfoCompanion.insert(
        id: const Value(0),
        installId: installId,
        installedAt: now,
        sessionCount: 0,
        firstSessionDone: false,
        lastRetentionBucketSent: 'none',
      ),
    );
    return await (select(
      installInfo,
    )..where((row) => row.id.equals(0))).getSingle();
  }

  Future<void> setRetentionBucket(String bucket) async {
    await (update(installInfo)..where((row) => row.id.equals(0))).write(
      InstallInfoCompanion(lastRetentionBucketSent: Value(bucket)),
    );
  }

  Future<void> markFirstSessionDone() async {
    await (update(installInfo)..where((row) => row.id.equals(0))).write(
      const InstallInfoCompanion(firstSessionDone: Value(true)),
    );
  }
}
