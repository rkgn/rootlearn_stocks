import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';

abstract class AnalyticsService {
  Future<void> initialize();
  Future<void> log(AnalyticsEvent event);
  Future<void> setEnabled(bool enabled);
  Future<void> flush();
}
