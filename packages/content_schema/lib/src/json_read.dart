import 'package:content_schema/src/config_issue.dart';

/// Safe JSON readers that record issues and keep the previous valid value.
class JsonRead {
  new(this.issues);

  final List<ConfigIssue> issues;

  Map<String, Object?> map(Object? raw, String path) {
    if (raw is Map<String, Object?>) return raw;
    if (raw is Map) {
      return raw.map((key, value) => MapEntry(key.toString(), value));
    }
    if (raw != null) {
      issues.add(ConfigIssue(path: path, message: 'expected an object'));
    }
    return const <String, Object?>{};
  }

  String string(
    Map<String, Object?> json,
    String key,
    String fallback, {
    String path = '',
    Set<String>? allowed,
  }) {
    final value = json[key];
    if (value == null) return fallback;
    if (value is! String || value.isEmpty) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'expected a non-empty string',
          fallback: fallback,
        ),
      );
      return fallback;
    }
    if (allowed != null && !allowed.contains(value)) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'value "$value" is not allowed',
          fallback: fallback,
        ),
      );
      return fallback;
    }
    return value;
  }

  bool boolean(
    Map<String, Object?> json,
    String key,
    bool fallback, {
    String path = '',
  }) {
    final value = json[key];
    if (value == null) return fallback;
    if (value is! bool) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'expected a boolean',
          fallback: '$fallback',
        ),
      );
      return fallback;
    }
    return value;
  }

  int integer(
    Map<String, Object?> json,
    String key,
    int fallback, {
    String path = '',
    int? min,
    int? max,
  }) {
    final value = json[key];
    if (value == null) return fallback;
    final parsed = value is int
        ? value
        : value is num
        ? value.toInt()
        : null;
    if (parsed == null) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'expected an integer',
          fallback: '$fallback',
        ),
      );
      return fallback;
    }
    if ((min != null && parsed < min) || (max != null && parsed > max)) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'value $parsed is outside ${min ?? '-inf'}..${max ?? 'inf'}',
          fallback: '$fallback',
        ),
      );
      return fallback;
    }
    return parsed;
  }

  double number(
    Map<String, Object?> json,
    String key,
    double fallback, {
    String path = '',
    double? min,
    double? max,
  }) {
    final value = json[key];
    if (value == null) return fallback;
    final parsed = value is num ? value.toDouble() : null;
    if (parsed == null) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'expected a number',
          fallback: '$fallback',
        ),
      );
      return fallback;
    }
    if ((min != null && parsed < min) || (max != null && parsed > max)) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'value $parsed is outside ${min ?? '-inf'}..${max ?? 'inf'}',
          fallback: '$fallback',
        ),
      );
      return fallback;
    }
    return parsed;
  }

  List<String> stringList(
    Map<String, Object?> json,
    String key,
    List<String> fallback, {
    String path = '',
  }) {
    final value = json[key];
    if (value == null) return fallback;
    if (value is! List) {
      issues.add(
        ConfigIssue(
          path: '$path$key',
          message: 'expected a list of strings',
          fallback: fallback.join(','),
        ),
      );
      return fallback;
    }
    final out = <String>[];
    for (final item in value) {
      if (item is String) {
        out.add(item);
      } else {
        issues.add(
          ConfigIssue(
            path: '$path$key',
            message: 'list contained a non-string value',
          ),
        );
      }
    }
    return out;
  }
}
