enum AdResult { shown, skippedByCap, noFill, timeout, failed, disabled }

class AdPlacement {
  const new(this.id);

  final String id;

  static const postLesson = AdPlacement('post_lesson');
  static const postMastery = AdPlacement('post_mastery');
  static const postDailyChallenge = AdPlacement('post_daily_challenge');
  static const betweenReplaySessions = AdPlacement('between_replay_sessions');
  static const rewardedOptional = AdPlacement('rewarded_optional');
}
