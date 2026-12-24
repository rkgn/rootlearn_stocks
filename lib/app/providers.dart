import 'package:content_schema/content_schema.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/core/analytics/adapters/firebase_analytics_service.dart';
import 'package:rootlearn_stocks/core/analytics/adapters/noop_analytics_service.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_pipeline.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_service.dart';
import 'package:rootlearn_stocks/core/config/config_loader.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';
import 'package:rootlearn_stocks/core/crash/adapters/firebase_crash_reporter.dart';
import 'package:rootlearn_stocks/core/crash/adapters/noop_crash_reporter.dart';
import 'package:rootlearn_stocks/core/crash/crash_reporter.dart';
import 'package:rootlearn_stocks/core/monetization/ad_service.dart';
import 'package:rootlearn_stocks/core/monetization/adapters/noop_ad_service.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/platform/adapters/firebase_initializer.dart';
import 'package:rootlearn_stocks/core/utils/clock.dart';
import 'package:uuid/uuid.dart';

final clockProvider = Provider<Clock>((ref) => const SystemClock());

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final appConfigProvider = Provider<AppConfig>((ref) {
  throw StateError('AppConfig must be overridden during bootstrap');
});

final firebaseReadyProvider = Provider<bool>((ref) => false);

final adServiceProvider = Provider<AdService>((ref) => NoOpAdService());

final analyticsAdapterProvider = Provider<AnalyticsService>((ref) {
  final config = ref.watch(appConfigProvider);
  final firebaseReady = ref.watch(firebaseReadyProvider);
  if (firebaseReady &&
      config.environment.firebaseEnabled &&
      config.analytics.provider == 'firebase' &&
      config.flags.analytics) {
    return FirebaseAnalyticsService(FirebaseAnalytics.instance);
  }
  return NoOpAnalyticsService();
});

final crashReporterProvider = Provider<CrashReporter>((ref) {
  final config = ref.watch(appConfigProvider);
  final firebaseReady = ref.watch(firebaseReadyProvider);
  if (firebaseReady &&
      config.environment.firebaseEnabled &&
      config.crash.provider == 'firebase' &&
      config.flags.crashReporting) {
    return FirebaseCrashReporter(FirebaseCrashlytics.instance);
  }
  return NoOpCrashReporter();
});

final analyticsPipelineProvider = Provider<AnalyticsPipeline>((ref) {
  final config = ref.watch(appConfigProvider);
  return AnalyticsPipeline(
    adapter: ref.watch(analyticsAdapterProvider),
    config: config.analytics,
    optedOut: config.analytics.defaultOptOut,
  );
});

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService(policy: ref.watch(appConfigProvider).connectivity);
});

final settingChangedEventProvider =
    Provider<AnalyticsEvent Function(bool optOut)>((ref) {
      return (optOut) => AnalyticsEvent(AnalyticsEvents.settingChanged, {
        'setting': 'analytics_opt_out',
        'value': optOut,
      });
    });

final crashSettingChangedEventProvider =
    Provider<AnalyticsEvent Function(bool optOut)>((ref) {
      return (optOut) => AnalyticsEvent(AnalyticsEvents.settingChanged, {
        'setting': 'crash_opt_out',
        'value': optOut,
      });
    });

Future<bool> maybeInitFirebase(AppConfig config) async {
  if (!config.environment.firebaseEnabled) return false;
  if (config.analytics.provider != 'firebase' &&
      config.crash.provider != 'firebase') {
    return false;
  }
  return await initializeFirebaseIfPossible();
}

Future<String> ensureInstallId(AppDatabase db, Clock clock) async {
  final existing = await (db.select(
    db.installInfo,
  )..where((row) => row.id.equals(0))).getSingleOrNull();
  if (existing != null) return existing.installId;
  const uuid = Uuid();
  final id = uuid.v4();
  await db.ensureInstall(id, clock.now());
  return id;
}

Future<AppConfig> loadAppConfig() {
  return const ConfigLoader().load(environment: environmentFromDefines());
}
