import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/app/app.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/session_tracker.dart';
import 'package:rootlearn_stocks/core/crash/crash_bootstrap.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  LicenseRegistry.addLicense(() async* {
    for (final path in const [
      'assets/fonts/OFL-Outfit.txt',
      'assets/fonts/OFL-Inter.txt',
      'assets/fonts/OFL-JetBrainsMono.txt',
      'assets/icons/LICENSE-lucide.txt',
    ]) {
      final text = await rootBundle.loadString(path);
      yield LicenseEntryWithLineBreaks(<String>[path], text);
    }
  });

  final config = await loadAppConfig();
  final firebaseReady = await maybeInitFirebase(config);
  final container = ProviderContainer(
    overrides: [
      appConfigProvider.overrideWithValue(config),
      firebaseReadyProvider.overrideWithValue(firebaseReady),
    ],
  );

  final crash = container.read(crashReporterProvider);
  await crash.initialize();
  final db = container.read(databaseProvider);
  final prefs = await db.ensurePrefs();
  await crash.setEnabled(
    !prefs.crashReportsOptOut && config.flags.crashReporting,
  );
  installCrashHandlers(crash);

  final pipeline = container.read(analyticsPipelineProvider);
  await pipeline.initialize();
  await pipeline.setOptedOut(
    prefs.analyticsOptOut || config.analytics.defaultOptOut,
  );

  final clock = container.read(clockProvider);
  final installId = await ensureInstallId(db, clock);
  final install = await db.ensureInstall(installId, clock.now());
  final days = clock.now().difference(install.installedAt).inDays;
  if (install.sessionCount == 0) {
    await pipeline.log(
      AnalyticsEvent(AnalyticsEvents.appFirstOpen, {
        'install_id': installId,
        'app_version': '1.0.0',
        'platform': 'flutter',
        'os_version': 'unknown',
        'device_class': 'phone',
      }),
    );
  }
  await (db.update(db.installInfo)..where((row) => row.id.equals(0))).write(
    InstallInfoCompanion(sessionCount: Value(install.sessionCount + 1)),
  );
  await pipeline.log(
    AnalyticsEvent(AnalyticsEvents.sessionStart, {
      'install_id': installId,
      'session_number': install.sessionCount + 1,
      'days_since_install': days,
    }),
  );
  await sendRetentionBuckets(
    db: db,
    pipeline: pipeline,
    daysSinceInstall: days,
    lastSent: install.lastRetentionBucketSent,
  );
  container.read(sessionTrackerProvider).start();

  for (final issue in config.issues) {
    await crash.recordError(issue, StackTrace.current, reason: 'config');
    await pipeline.log(
      const AnalyticsEvent(AnalyticsEvents.appErrorNonFatal, {
        'error_type': 'config',
        'screen': 'bootstrap',
        'content_version': 'bundled',
      }),
    );
  }

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const RootLearnApp(),
    ),
  );
}
