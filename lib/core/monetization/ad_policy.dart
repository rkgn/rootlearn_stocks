import 'package:content_schema/content_schema.dart';

import 'package:rootlearn_stocks/core/monetization/ad_placement.dart';

class AdFrequencySnapshot {
  const new({
    required this.sessionCount,
    required this.onboardingDone,
    required this.shownThisSession,
    required this.shownToday,
    required this.lastShownAt,
    required this.now,
    required this.inLearningFlow,
  });

  final int sessionCount;
  final bool onboardingDone;
  final int shownThisSession;
  final int shownToday;
  final DateTime? lastShownAt;
  final DateTime now;
  final bool inLearningFlow;
}

/// Pure eligibility rules for interstitial opportunities.
class AdPolicy {
  const new(this.config);

  final AdsConfig config;

  AdResult evaluate(AdPlacement placement, AdFrequencySnapshot state) {
    if (!config.enabledGlobal || config.provider == 'none') {
      return AdResult.disabled;
    }
    final placementConfig = config.placementById(placement.id);
    if (placementConfig == null || !placementConfig.enabled) {
      return AdResult.disabled;
    }
    if (state.inLearningFlow) return AdResult.skippedByCap;
    if (config.noAdsDuringOnboarding && !state.onboardingDone) {
      return AdResult.skippedByCap;
    }
    if (state.sessionCount <= config.noAdsInFirstNSessions) {
      return AdResult.skippedByCap;
    }
    if (state.shownThisSession >= config.maxPerSession) {
      return AdResult.skippedByCap;
    }
    if (state.shownToday >= config.maxPerDay) {
      return AdResult.skippedByCap;
    }
    final last = state.lastShownAt;
    if (last != null) {
      final elapsed = state.now.difference(last).inSeconds;
      if (elapsed < config.minIntervalSeconds) {
        return AdResult.skippedByCap;
      }
    }
    return AdResult.shown;
  }
}
