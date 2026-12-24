import 'package:rootlearn_stocks/core/crash/crash_reporter.dart';

class NoOpCrashReporter implements CrashReporter {
  final List<String> breadcrumbs = <String>[];
  final List<Object> errors = <Object>[];
  bool enabled = true;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String? reason,
    bool fatal = false,
  }) async {
    if (!enabled) return;
    errors.add(error);
  }

  @override
  Future<void> recordFatal(Object error, StackTrace stack) {
    return recordError(error, stack, fatal: true);
  }

  @override
  Future<void> breadcrumb(String message) async {
    if (!enabled) return;
    breadcrumbs.add(message);
  }

  @override
  Future<void> setEnabled(bool enabled) async {
    this.enabled = enabled;
    if (!enabled) {
      breadcrumbs.clear();
      errors.clear();
    }
  }
}
