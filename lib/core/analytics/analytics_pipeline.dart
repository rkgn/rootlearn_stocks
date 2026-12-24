import 'package:content_schema/content_schema.dart';

import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_service.dart';

/// Applies opt-out, flags, sampling and the property allow-list.
class AnalyticsPipeline {
  new({required this._adapter, required this.config, required this._optedOut});

  final AnalyticsService _adapter;
  AnalyticsConfig config;
  bool _optedOut;
  final List<AnalyticsEvent> debugLog = <AnalyticsEvent>[];

  bool get optedOut => _optedOut;
  bool get collecting => config.enabled && !_optedOut;

  Future<void> initialize() => _adapter.initialize();

  Future<void> setOptedOut(bool value) async {
    _optedOut = value;
    await _adapter.setEnabled(!value && config.enabled);
    if (value) {
      debugLog.clear();
      await _adapter.flush();
    }
  }

  Map<String, Object?> sanitize(AnalyticsEvent event) {
    final allowed = AnalyticsEvents.allowedProperties[event.name] ?? const {};
    final clean = <String, Object?>{};
    event.properties.forEach((key, value) {
      final lower = key.toLowerCase();
      if (AnalyticsEvents.forbiddenKeys.contains(lower)) return;
      if (!allowed.contains(key)) return;
      if (value is String && value.length > 64) return;
      clean[key] = value;
    });
    if (config.sendInstallId &&
        event.properties['install_id'] is String &&
        (allowed.contains('install_id'))) {
      clean['install_id'] = event.properties['install_id'];
    }
    return clean;
  }

  bool containsPii(Map<String, Object?> properties) {
    for (final key in properties.keys) {
      if (AnalyticsEvents.forbiddenKeys.contains(key.toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  Future<void> log(AnalyticsEvent event) async {
    if (!collecting) return;
    if (!config.isEventEnabled(event.name)) return;
    if (config.samplingRate < 1 &&
        event.name.hashCode.abs() % 100 >= (config.samplingRate * 100)) {
      return;
    }
    final clean = AnalyticsEvent(event.name, sanitize(event));
    debugLog.add(clean);
    await _adapter.log(clean);
  }

  Future<void> flush() => _adapter.flush();
}
