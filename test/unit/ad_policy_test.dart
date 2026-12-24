import 'package:content_schema/content_schema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/monetization/ad_placement.dart';
import 'package:rootlearn_stocks/core/monetization/ad_policy.dart';

void main() {
  final enabled = AdsConfig.defaults().copyWithEnabled();

  AdFrequencySnapshot snap({
    int sessionCount = 3,
    bool onboardingDone = true,
    int shownThisSession = 0,
    int shownToday = 0,
    DateTime? lastShownAt,
    bool inLearningFlow = false,
  }) {
    return AdFrequencySnapshot(
      sessionCount: sessionCount,
      onboardingDone: onboardingDone,
      shownThisSession: shownThisSession,
      shownToday: shownToday,
      lastShownAt: lastShownAt,
      now: DateTime.utc(2026, 12, 24, 12),
      inLearningFlow: inLearningFlow,
    );
  }

  test('default config keeps ads disabled', () {
    final policy = AdPolicy(AdsConfig.defaults());
    expect(policy.evaluate(AdPlacement.postLesson, snap()), AdResult.disabled);
  });

  test('first session and onboarding are ad-free', () {
    final policy = AdPolicy(enabled);
    expect(
      policy.evaluate(AdPlacement.postLesson, snap(sessionCount: 1)),
      AdResult.skippedByCap,
    );
    expect(
      policy.evaluate(AdPlacement.postLesson, snap(onboardingDone: false)),
      AdResult.skippedByCap,
    );
  });

  test('session, day and interval caps are enforced', () {
    final policy = AdPolicy(enabled);
    expect(
      policy.evaluate(AdPlacement.postLesson, snap(shownThisSession: 1)),
      AdResult.skippedByCap,
    );
    expect(
      policy.evaluate(AdPlacement.postLesson, snap(shownToday: 3)),
      AdResult.skippedByCap,
    );
    expect(
      policy.evaluate(
        AdPlacement.postLesson,
        snap(lastShownAt: DateTime.utc(2026, 12, 24, 11, 55)),
      ),
      AdResult.skippedByCap,
    );
    expect(
      policy.evaluate(AdPlacement.postLesson, snap(inLearningFlow: true)),
      AdResult.skippedByCap,
    );
    expect(policy.evaluate(AdPlacement.postLesson, snap()), AdResult.shown);
  });
}

extension on AdsConfig {
  AdsConfig copyWithEnabled() {
    return AdsConfig(
      provider: 'stub',
      enabledGlobal: true,
      placements: [
        for (final placement in placements)
          AdPlacementConfig(
            id: placement.id,
            enabled: placement.id != 'rewarded_optional',
            format: placement.format,
            trigger: placement.trigger,
          ),
      ],
      maxPerSession: maxPerSession,
      maxPerDay: maxPerDay,
      minIntervalSeconds: minIntervalSeconds,
      noAdsInFirstNSessions: noAdsInFirstNSessions,
      noAdsDuringOnboarding: noAdsDuringOnboarding,
      loadTimeoutMs: loadTimeoutMs,
      showTimeoutMs: showTimeoutMs,
      rewardedEnabled: rewardedEnabled,
      attRequired: attRequired,
      consentFormRequired: consentFormRequired,
    );
  }
}
