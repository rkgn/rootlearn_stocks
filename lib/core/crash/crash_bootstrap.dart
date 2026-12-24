import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:rootlearn_stocks/core/crash/crash_reporter.dart';

/// Installs Flutter and platform error hooks. Call once after the reporter exists.
void installCrashHandlers(CrashReporter reporter) {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    unawaited(
      reporter.recordFatal(
        details.exception,
        details.stack ?? StackTrace.current,
      ),
    );
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    unawaited(reporter.recordFatal(error, stack));
    return true;
  };
}
