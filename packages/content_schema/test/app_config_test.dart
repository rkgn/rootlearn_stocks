import 'package:content_schema/content_schema.dart';
import 'package:test/test.dart';

void main() {
  test('defaults are valid and complete', () {
    final config = AppConfig.defaults();
    expect(config.settings.packageId, 'com.rootlearn.stocks');
    expect(config.curriculum.totalLessons, 77);
    expect(config.ads.maxPerSession, 1);
    expect(config.ads.maxPerDay, 3);
    expect(config.ads.minIntervalSeconds, 480);
    expect(config.analytics.provider, 'firebase');
    expect(config.crash.provider, 'firebase');
    expect(config.flags.remoteContentManifest, isFalse);
    expect(config.flags.ads, isFalse);
    expect(config.marketSimulation.tickSize, 0.05);
    expect(config.marketSimulation.riskFreeRate, 0.065);
    expect(config.marketSimulation.breakoutVolumeMultiple, 1.8);
    expect(
      config.curriculum.modules.firstWhere((m) => m.id == 'M4').lessonCount,
      4,
    );
  });

  test('invalid values fall back to the previous layer', () {
    final merged = AppConfig.mergeJson(AppConfig.defaults(), <String, Object?>{
      'settings': <String, Object?>{'themeMode': 'light', 'appName': ''},
      'ads': <String, Object?>{
        'maxPerSession': -4,
        'provider': 'admob',
        'minIntervalSeconds': 480,
      },
      'analytics': <String, Object?>{
        'samplingRate': 4.2,
        'provider': 'firebase',
      },
      'connectivity': <String, Object?>{'policy': 'sometimes', 'timeoutMs': 10},
    });
    expect(merged.settings.themeMode, 'dark');
    expect(merged.settings.appName, 'RootLearn – Stocks');
    expect(merged.ads.maxPerSession, 1);
    expect(merged.ads.provider, 'none');
    expect(merged.analytics.samplingRate, 1);
    expect(merged.connectivity.policy, ConnectivityGatePolicy.required);
    expect(merged.connectivity.timeoutMs, 4000);
    expect(merged.issues, isNotEmpty);
  });

  test('valid overrides replace defaults', () {
    final merged = AppConfig.mergeJson(AppConfig.defaults(), <String, Object?>{
      'flags': <String, Object?>{'debugGallery': true},
      'connectivity': <String, Object?>{'policy': 'warnOnly'},
      'analytics': <String, Object?>{'samplingRate': 0.5},
      'marketSimulation': <String, Object?>{
        'tickSize': 0.1,
        'riskFreeRate': 0.07,
      },
    });
    expect(merged.flags.debugGallery, isTrue);
    expect(merged.connectivity.policy, ConnectivityGatePolicy.warnOnly);
    expect(merged.analytics.samplingRate, 0.5);
    expect(merged.marketSimulation.tickSize, 0.1);
    expect(merged.marketSimulation.riskFreeRate, 0.07);
    expect(merged.issues, isEmpty);
  });
}
