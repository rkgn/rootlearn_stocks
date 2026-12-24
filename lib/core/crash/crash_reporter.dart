abstract class CrashReporter {
  Future<void> initialize();
  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String? reason,
    bool fatal = false,
  });
  Future<void> recordFatal(Object error, StackTrace stack);
  Future<void> breadcrumb(String message);
  Future<void> setEnabled(bool enabled);
}
