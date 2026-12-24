import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_service.dart';

class NoOpAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> recorded = <AnalyticsEvent>[];
  bool enabled = true;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> log(AnalyticsEvent event) async {
    if (!enabled) return;
    recorded.add(event);
  }

  @override
  Future<void> setEnabled(bool enabled) async {
    this.enabled = enabled;
    if (!enabled) recorded.clear();
  }

  @override
  Future<void> flush() async {}
}
