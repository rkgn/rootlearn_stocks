import 'package:content_schema/src/config_issue.dart';
import 'package:content_schema/src/json_read.dart';

class AdPlacementConfig {
  const new({
    required this.id,
    required this.enabled,
    required this.format,
    required this.trigger,
  });

  final String id;
  final bool enabled;
  final String format;
  final String trigger;
}

class AdsConfig {
  const new({
    required this.provider,
    required this.enabledGlobal,
    required this.placements,
    required this.maxPerSession,
    required this.maxPerDay,
    required this.minIntervalSeconds,
    required this.noAdsInFirstNSessions,
    required this.noAdsDuringOnboarding,
    required this.loadTimeoutMs,
    required this.showTimeoutMs,
    required this.rewardedEnabled,
    required this.attRequired,
    required this.consentFormRequired,
  });

  factory defaults() => const AdsConfig(
    provider: 'none',
    enabledGlobal: false,
    placements: <AdPlacementConfig>[
      AdPlacementConfig(
        id: 'post_lesson',
        enabled: false,
        format: 'interstitial',
        trigger: 'after_lesson_result',
      ),
      AdPlacementConfig(
        id: 'post_mastery',
        enabled: false,
        format: 'interstitial',
        trigger: 'after_mastery_result',
      ),
      AdPlacementConfig(
        id: 'post_daily_challenge',
        enabled: false,
        format: 'interstitial',
        trigger: 'after_daily_challenge_result',
      ),
      AdPlacementConfig(
        id: 'between_replay_sessions',
        enabled: false,
        format: 'interstitial',
        trigger: 'between_replay_sessions',
      ),
      AdPlacementConfig(
        id: 'rewarded_optional',
        enabled: false,
        format: 'rewarded',
        trigger: 'user_opt_in',
      ),
    ],
    maxPerSession: 1,
    maxPerDay: 3,
    minIntervalSeconds: 480,
    noAdsInFirstNSessions: 1,
    noAdsDuringOnboarding: true,
    loadTimeoutMs: 4000,
    showTimeoutMs: 8000,
    rewardedEnabled: false,
    attRequired: false,
    consentFormRequired: false,
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    AdsConfig fallback,
  ) {
    final knownIds = fallback.placements.map((p) => p.id).toSet();
    final placements = <AdPlacementConfig>[];
    final rawPlacements = json['placements'];
    if (rawPlacements is List) {
      for (final item in rawPlacements) {
        final map = read.map(item, 'ads.placements');
        final id = read.string(map, 'id', '', path: 'ads.placements.');
        if (id.isEmpty || !knownIds.contains(id)) {
          read.issues.add(
            ConfigIssue(
              path: 'ads.placements',
              message: 'unknown placement id "$id"',
            ),
          );
          continue;
        }
        final base = fallback.placements.firstWhere((p) => p.id == id);
        placements.add(
          AdPlacementConfig(
            id: id,
            enabled: read.boolean(map, 'enabled', base.enabled),
            format: read.string(
              map,
              'format',
              base.format,
              allowed: const {'interstitial', 'rewarded'},
            ),
            trigger: read.string(map, 'trigger', base.trigger),
          ),
        );
      }
    }
    return AdsConfig(
      provider: read.string(
        json,
        'provider',
        fallback.provider,
        path: 'ads.',
        allowed: const {'none'},
      ),
      enabledGlobal: read.boolean(
        json,
        'enabledGlobal',
        fallback.enabledGlobal,
        path: 'ads.',
      ),
      placements: placements.isEmpty ? fallback.placements : placements,
      maxPerSession: read.integer(
        json,
        'maxPerSession',
        fallback.maxPerSession,
        path: 'ads.',
        min: 0,
        max: 20,
      ),
      maxPerDay: read.integer(
        json,
        'maxPerDay',
        fallback.maxPerDay,
        path: 'ads.',
        min: 0,
        max: 50,
      ),
      minIntervalSeconds: read.integer(
        json,
        'minIntervalSeconds',
        fallback.minIntervalSeconds,
        path: 'ads.',
        min: 0,
        max: 86400,
      ),
      noAdsInFirstNSessions: read.integer(
        json,
        'noAdsInFirstNSessions',
        fallback.noAdsInFirstNSessions,
        path: 'ads.',
        min: 0,
        max: 20,
      ),
      noAdsDuringOnboarding: read.boolean(
        json,
        'noAdsDuringOnboarding',
        fallback.noAdsDuringOnboarding,
        path: 'ads.',
      ),
      loadTimeoutMs: read.integer(
        json,
        'loadTimeoutMs',
        fallback.loadTimeoutMs,
        path: 'ads.',
        min: 250,
        max: 30000,
      ),
      showTimeoutMs: read.integer(
        json,
        'showTimeoutMs',
        fallback.showTimeoutMs,
        path: 'ads.',
        min: 250,
        max: 60000,
      ),
      rewardedEnabled: read.boolean(
        json,
        'rewardedEnabled',
        fallback.rewardedEnabled,
        path: 'ads.',
      ),
      attRequired: read.boolean(
        json,
        'attRequired',
        fallback.attRequired,
        path: 'ads.',
      ),
      consentFormRequired: read.boolean(
        json,
        'consentFormRequired',
        fallback.consentFormRequired,
        path: 'ads.',
      ),
    );
  }

  final String provider;
  final bool enabledGlobal;
  final List<AdPlacementConfig> placements;
  final int maxPerSession;
  final int maxPerDay;
  final int minIntervalSeconds;
  final int noAdsInFirstNSessions;
  final bool noAdsDuringOnboarding;
  final int loadTimeoutMs;
  final int showTimeoutMs;
  final bool rewardedEnabled;
  final bool attRequired;
  final bool consentFormRequired;

  AdPlacementConfig? placementById(String id) {
    for (final placement in placements) {
      if (placement.id == id) return placement;
    }
    return null;
  }
}
