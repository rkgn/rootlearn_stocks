/// Event taxonomy and the property allow-list. Unknown keys are dropped.
abstract final class AnalyticsEvents {
  static const appFirstOpen = 'app_first_open';
  static const sessionStart = 'session_start';
  static const sessionEnd = 'session_end';
  static const retentionBucket = 'retention_bucket';
  static const onboardingStepViewed = 'onboarding_step_viewed';
  static const onboardingCompleted = 'onboarding_completed';
  static const placementStarted = 'placement_started';
  static const placementFinished = 'placement_finished';
  static const placementSkipped = 'placement_skipped';
  static const moduleOpened = 'module_opened';
  static const lessonStarted = 'lesson_started';
  static const lessonCompleted = 'lesson_completed';
  static const lessonExited = 'lesson_exited';
  static const drillAnswered = 'drill_answered';
  static const masteryStarted = 'mastery_started';
  static const masteryFinished = 'mastery_finished';
  static const moduleCompleted = 'module_completed';
  static const courseCompleted = 'course_completed';
  static const capstoneCompleted = 'capstone_completed';
  static const dailyChallengeStarted = 'daily_challenge_started';
  static const dailyChallengeCompleted = 'daily_challenge_completed';
  static const reviewVaultOpened = 'review_vault_opened';
  static const reviewSessionCompleted = 'review_session_completed';
  static const replayStarted = 'replay_started';
  static const replayFinished = 'replay_finished';
  static const optionChainViewed = 'option_chain_viewed';
  static const tipDecodeCompleted = 'tip_decode_completed';
  static const connectivityGateBlocked = 'connectivity_gate_blocked';
  static const connectivityGateRecovered = 'connectivity_gate_recovered';
  static const settingChanged = 'setting_changed';
  static const adOpportunity = 'ad_opportunity';
  static const appErrorNonFatal = 'app_error_non_fatal';
  static const screenView = 'screen_view';

  static const allowedProperties = <String, Set<String>>{
    appFirstOpen: {
      'install_id',
      'app_version',
      'platform',
      'os_version',
      'device_class',
    },
    sessionStart: {'install_id', 'session_number', 'days_since_install'},
    sessionEnd: {'duration_s', 'screens_viewed'},
    retentionBucket: {'bucket', 'days_since_install'},
    onboardingStepViewed: {'step'},
    onboardingCompleted: {'daily_goal_min', 'placement_taken'},
    placementStarted: {'source'},
    placementFinished: {'score_12', 'suggested_module', 'source'},
    placementSkipped: {'source'},
    moduleOpened: {'module_id', 'source'},
    lessonStarted: {'lesson_id', 'module_id'},
    lessonCompleted: {'lesson_id', 'module_id', 'score_pct', 'duration_s'},
    lessonExited: {'lesson_id', 'step_index'},
    drillAnswered: {
      'drill_type',
      'module_id',
      'source',
      'correct',
      'attempt_no',
      'duration_ms',
    },
    masteryStarted: {'module_id'},
    masteryFinished: {'module_id', 'score', 'passed', 'skipped'},
    moduleCompleted: {'module_id', 'mastered'},
    courseCompleted: {'days_since_install'},
    capstoneCompleted: {'days_since_install'},
    dailyChallengeStarted: {'streak_days'},
    dailyChallengeCompleted: {'score', 'streak_days'},
    reviewVaultOpened: {'due_count'},
    reviewSessionCompleted: {'due_count', 'correct_count'},
    replayStarted: {},
    replayFinished: {
      'trades',
      'risk_violations',
      'max_drawdown_pct',
      'pnl_pct',
    },
    optionChainViewed: {'context'},
    tipDecodeCompleted: {'tip_index', 'verdict_correct'},
    connectivityGateBlocked: {'trigger', 'wait_s'},
    connectivityGateRecovered: {'trigger', 'wait_s'},
    settingChanged: {'setting', 'value'},
    adOpportunity: {'placement', 'result'},
    appErrorNonFatal: {'error_type', 'screen', 'content_version'},
    screenView: {'screen'},
  };

  static const forbiddenKeys = <String>{
    'name',
    'email',
    'phone',
    'phone_number',
    'location',
    'lat',
    'lng',
    'latitude',
    'longitude',
    'advertising_id',
    'idfa',
    'aaid',
    'free_text',
    'text',
    'query',
  };
}

class AnalyticsEvent {
  const new(this.name, [this.properties = const <String, Object?>{}]);

  final String name;
  final Map<String, Object?> properties;
}
