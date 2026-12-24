import 'package:content_schema/src/json_read.dart';

class AnalyticsConfig {
  const new({
    required this.provider,
    required this.enabled,
    required this.defaultOptOut,
    required this.samplingRate,
    required this.sessionTimeoutSeconds,
    required this.retentionBuckets,
    required this.sendInstallId,
    required this.eventsEnabled,
  });

  factory defaults() => const AnalyticsConfig(
    provider: 'firebase',
    enabled: true,
    defaultOptOut: false,
    samplingRate: 1,
    sessionTimeoutSeconds: 1800,
    retentionBuckets: <int>[1, 7, 30],
    sendInstallId: true,
    eventsEnabled: <String, bool>{},
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    AnalyticsConfig fallback,
  ) {
    final events = <String, bool>{...fallback.eventsEnabled};
    final rawEvents = json['eventsEnabled'];
    if (rawEvents is Map) {
      rawEvents.forEach((key, value) {
        if (value is bool) {
          events[key.toString()] = value;
        }
      });
    }
    final buckets = <int>[];
    final rawBuckets = json['retentionBuckets'];
    if (rawBuckets is List) {
      for (final item in rawBuckets) {
        if (item is num && item > 0) buckets.add(item.toInt());
      }
    }
    return AnalyticsConfig(
      provider: read.string(
        json,
        'provider',
        fallback.provider,
        path: 'analytics.',
        allowed: const {'none', 'firebase'},
      ),
      enabled: read.boolean(
        json,
        'enabled',
        fallback.enabled,
        path: 'analytics.',
      ),
      defaultOptOut: read.boolean(
        json,
        'defaultOptOut',
        fallback.defaultOptOut,
        path: 'analytics.',
      ),
      samplingRate: read.number(
        json,
        'samplingRate',
        fallback.samplingRate,
        path: 'analytics.',
        min: 0,
        max: 1,
      ),
      sessionTimeoutSeconds: read.integer(
        json,
        'sessionTimeoutSeconds',
        fallback.sessionTimeoutSeconds,
        path: 'analytics.',
        min: 30,
        max: 86400,
      ),
      retentionBuckets: buckets.isEmpty ? fallback.retentionBuckets : buckets,
      sendInstallId: read.boolean(
        json,
        'sendInstallId',
        fallback.sendInstallId,
        path: 'analytics.',
      ),
      eventsEnabled: events,
    );
  }

  final String provider;
  final bool enabled;
  final bool defaultOptOut;
  final double samplingRate;
  final int sessionTimeoutSeconds;
  final List<int> retentionBuckets;
  final bool sendInstallId;
  final Map<String, bool> eventsEnabled;

  bool isEventEnabled(String name) => eventsEnabled[name] ?? true;
}
