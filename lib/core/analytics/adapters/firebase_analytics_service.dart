import 'package:firebase_analytics/firebase_analytics.dart';

import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_service.dart';

/// Firebase adapter. Only this folder and providers.dart may import Firebase.
class FirebaseAnalyticsService implements AnalyticsService {
  new(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  Future<void> initialize() async {
    await _analytics.setAnalyticsCollectionEnabled(true);
    await _analytics.setConsent(
      adStorageConsentGranted: false,
      analyticsStorageConsentGranted: true,
      adPersonalizationSignalsConsentGranted: false,
      adUserDataConsentGranted: false,
    );
  }

  @override
  Future<void> log(AnalyticsEvent event) async {
    final params = <String, Object>{};
    event.properties.forEach((key, value) {
      if (value == null) return;
      if (value is String || value is num) {
        params[key] = value;
      } else if (value is bool) {
        params[key] = value ? 1 : 0;
      }
    });
    await _analytics.logEvent(name: event.name, parameters: params);
  }

  @override
  Future<void> setEnabled(bool enabled) {
    return _analytics.setAnalyticsCollectionEnabled(enabled);
  }

  @override
  Future<void> flush() async {}
}
