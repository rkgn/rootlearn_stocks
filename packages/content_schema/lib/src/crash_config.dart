import 'package:content_schema/src/json_read.dart';

class CrashConfig {
  const new({
    required this.provider,
    required this.enabled,
    required this.captureNonFatals,
    required this.sampleRate,
    required this.attachBreadcrumbs,
    required this.maxBreadcrumbs,
  });

  factory defaults() => const CrashConfig(
    provider: 'firebase',
    enabled: true,
    captureNonFatals: true,
    sampleRate: 1,
    attachBreadcrumbs: true,
    maxBreadcrumbs: 32,
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    CrashConfig fallback,
  ) {
    return CrashConfig(
      provider: read.string(
        json,
        'provider',
        fallback.provider,
        path: 'crash.',
        allowed: const {'none', 'firebase'},
      ),
      enabled: read.boolean(json, 'enabled', fallback.enabled, path: 'crash.'),
      captureNonFatals: read.boolean(
        json,
        'captureNonFatals',
        fallback.captureNonFatals,
        path: 'crash.',
      ),
      sampleRate: read.number(
        json,
        'sampleRate',
        fallback.sampleRate,
        path: 'crash.',
        min: 0,
        max: 1,
      ),
      attachBreadcrumbs: read.boolean(
        json,
        'attachBreadcrumbs',
        fallback.attachBreadcrumbs,
        path: 'crash.',
      ),
      maxBreadcrumbs: read.integer(
        json,
        'maxBreadcrumbs',
        fallback.maxBreadcrumbs,
        path: 'crash.',
        min: 0,
        max: 128,
      ),
    );
  }

  final String provider;
  final bool enabled;
  final bool captureNonFatals;
  final double sampleRate;
  final bool attachBreadcrumbs;
  final int maxBreadcrumbs;
}
