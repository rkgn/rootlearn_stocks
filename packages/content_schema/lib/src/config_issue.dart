/// A single validation problem found while loading configuration.
class ConfigIssue {
  const new({required this.path, required this.message, this.fallback});

  final String path;
  final String message;
  final String? fallback;

  @override
  String toString() => fallback == null
      ? '$path: $message'
      : '$path: $message (using $fallback)';
}
