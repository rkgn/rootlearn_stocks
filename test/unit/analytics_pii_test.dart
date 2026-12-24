import 'package:content_schema/content_schema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/analytics/adapters/noop_analytics_service.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_pipeline.dart';

void main() {
  test('pipeline drops PII and unknown properties', () async {
    final adapter = NoOpAnalyticsService();
    final pipeline = AnalyticsPipeline(
      adapter: adapter,
      config: AnalyticsConfig.defaults(),
      optedOut: false,
    );
    await pipeline.log(
      const AnalyticsEvent(AnalyticsEvents.lessonStarted, {
        'lesson_id': 'm03_l02',
        'module_id': 'M3',
        'email': 'hidden@example.com',
        'free_text': 'user typed this',
        'unknown': 'drop-me',
      }),
    );
    expect(adapter.recorded, hasLength(1));
    expect(adapter.recorded.single.properties.keys, ['lesson_id', 'module_id']);
    expect(pipeline.containsPii({'email': 'a@b.c'}), isTrue);
  });

  test('opt-out stops collection and clears the debug log', () async {
    final adapter = NoOpAnalyticsService();
    final pipeline = AnalyticsPipeline(
      adapter: adapter,
      config: AnalyticsConfig.defaults(),
      optedOut: false,
    );
    await pipeline.log(
      const AnalyticsEvent(AnalyticsEvents.sessionStart, {
        'install_id': 'abc',
        'session_number': 1,
        'days_since_install': 0,
      }),
    );
    await pipeline.setOptedOut(true);
    await pipeline.log(
      const AnalyticsEvent(AnalyticsEvents.sessionEnd, {
        'duration_s': 12,
        'screens_viewed': 2,
      }),
    );
    expect(pipeline.debugLog, isEmpty);
    expect(adapter.recorded, isEmpty);
  });
}
