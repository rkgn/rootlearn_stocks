import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'package:rootlearn_stocks/core/crash/crash_reporter.dart';
import 'package:rootlearn_stocks/core/crash/crash_scrubber.dart';

/// Firebase Crashlytics adapter. Business code never imports this file.
class FirebaseCrashReporter implements CrashReporter {
  new(this._crashlytics, {CrashScrubber? scrubber})
    : _scrubber = scrubber ?? const CrashScrubber();

  final FirebaseCrashlytics _crashlytics;
  final CrashScrubber _scrubber;

  @override
  Future<void> initialize() {
    return _crashlytics.setCrashlyticsCollectionEnabled(true);
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String? reason,
    bool fatal = false,
  }) {
    return _crashlytics.recordError(
      _scrubber.scrub(error.toString()),
      stack,
      reason: reason == null ? null : _scrubber.scrub(reason),
      fatal: fatal,
    );
  }

  @override
  Future<void> recordFatal(Object error, StackTrace stack) {
    return recordError(error, stack, fatal: true);
  }

  @override
  Future<void> breadcrumb(String message) {
    return _crashlytics.log(_scrubber.scrub(message));
  }

  @override
  Future<void> setEnabled(bool enabled) {
    return _crashlytics.setCrashlyticsCollectionEnabled(enabled);
  }
}
