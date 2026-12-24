import 'package:content_schema/src/ads_config.dart';
import 'package:content_schema/src/analytics_config.dart';
import 'package:content_schema/src/app_settings.dart';
import 'package:content_schema/src/config_issue.dart';
import 'package:content_schema/src/connectivity_policy.dart';
import 'package:content_schema/src/crash_config.dart';
import 'package:content_schema/src/curriculum_config.dart';
import 'package:content_schema/src/environment_config.dart';
import 'package:content_schema/src/feature_flags.dart';
import 'package:content_schema/src/json_read.dart';
import 'package:content_schema/src/market_simulation_config.dart';

class AppConfig {
  const new({
    required this.settings,
    required this.flags,
    required this.curriculum,
    required this.ads,
    required this.analytics,
    required this.crash,
    required this.connectivity,
    required this.environment,
    required this.marketSimulation,
    required this.issues,
  });

  factory defaults() => AppConfig(
    settings: AppSettings.defaults(),
    flags: FeatureFlags.defaults(),
    curriculum: CurriculumConfig.defaults(),
    ads: AdsConfig.defaults(),
    analytics: AnalyticsConfig.defaults(),
    crash: CrashConfig.defaults(),
    connectivity: ConnectivityPolicy.defaults(),
    environment: EnvironmentConfig.defaults(),
    marketSimulation: MarketSimulationConfig.defaults(),
    issues: const <ConfigIssue>[],
  );

  /// Applies a bundled JSON object on top of [base]. Invalid fields keep [base].
  factory mergeJson(AppConfig base, Map<String, Object?> json) {
    final issues = <ConfigIssue>[...base.issues];
    final read = JsonRead(issues);
    return AppConfig(
      settings: AppSettings.fromJson(
        read.map(json['settings'], 'settings'),
        read,
        base.settings,
      ),
      flags: FeatureFlags.fromJson(
        read.map(json['flags'], 'flags'),
        read,
        base.flags,
      ),
      curriculum: CurriculumConfig.fromJson(
        read.map(json['curriculum'], 'curriculum'),
        read,
        base.curriculum,
      ),
      ads: json.containsKey('ads')
          ? AdsConfig.fromJson(read.map(json['ads'], 'ads'), read, base.ads)
          : base.ads,
      analytics: json.containsKey('analytics')
          ? AnalyticsConfig.fromJson(
              read.map(json['analytics'], 'analytics'),
              read,
              base.analytics,
            )
          : base.analytics,
      crash: json.containsKey('crash')
          ? CrashConfig.fromJson(
              read.map(json['crash'], 'crash'),
              read,
              base.crash,
            )
          : base.crash,
      connectivity: ConnectivityPolicy.fromJson(
        read.map(json['connectivity'], 'connectivity'),
        read,
        base.connectivity,
      ),
      environment: base.environment,
      marketSimulation: json.containsKey('marketSimulation')
          ? MarketSimulationConfig.fromJson(
              read.map(json['marketSimulation'], 'marketSimulation'),
              read,
              base.marketSimulation,
            )
          : base.marketSimulation,
      issues: issues,
    );
  }

  final AppSettings settings;
  final FeatureFlags flags;
  final CurriculumConfig curriculum;
  final AdsConfig ads;
  final AnalyticsConfig analytics;
  final CrashConfig crash;
  final ConnectivityPolicy connectivity;
  final EnvironmentConfig environment;
  final MarketSimulationConfig marketSimulation;
  final List<ConfigIssue> issues;

  AppConfig copyWith({
    AppSettings? settings,
    FeatureFlags? flags,
    CurriculumConfig? curriculum,
    AdsConfig? ads,
    AnalyticsConfig? analytics,
    CrashConfig? crash,
    ConnectivityPolicy? connectivity,
    EnvironmentConfig? environment,
    MarketSimulationConfig? marketSimulation,
    List<ConfigIssue>? issues,
  }) {
    return AppConfig(
      settings: settings ?? this.settings,
      flags: flags ?? this.flags,
      curriculum: curriculum ?? this.curriculum,
      ads: ads ?? this.ads,
      analytics: analytics ?? this.analytics,
      crash: crash ?? this.crash,
      connectivity: connectivity ?? this.connectivity,
      environment: environment ?? this.environment,
      marketSimulation: marketSimulation ?? this.marketSimulation,
      issues: issues ?? this.issues,
    );
  }
}
