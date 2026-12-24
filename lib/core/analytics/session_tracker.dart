import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_pipeline.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';

/// Tracks session duration and screen counts for analytics.
class SessionTracker with WidgetsBindingObserver {
  new({required this._pipeline, required this._db});

  final AnalyticsPipeline _pipeline;
  final AppDatabase _db;
  DateTime? _startedAt;
  int _screensViewed = 0;
  bool _observing = false;

  void start() {
    _startedAt ??= DateTime.now();
    if (_observing) return;
    WidgetsBinding.instance.addObserver(this);
    _observing = true;
  }

  void recordScreen() {
    _screensViewed += 1;
  }

  Future<void> end() async {
    final started = _startedAt;
    if (started == null) return;
    final duration = DateTime.now().difference(started).inSeconds;
    await _pipeline.log(
      AnalyticsEvent(AnalyticsEvents.sessionEnd, {
        'duration_s': duration,
        'screens_viewed': _screensViewed,
      }),
    );
    await _db.markFirstSessionDone();
    _startedAt = null;
    _screensViewed = 0;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(end());
    } else if (state == AppLifecycleState.resumed) {
      start();
    }
  }
}

final sessionTrackerProvider = Provider<SessionTracker>((ref) {
  return SessionTracker(
    pipeline: ref.watch(analyticsPipelineProvider),
    db: ref.watch(databaseProvider),
  );
});

Future<void> sendRetentionBuckets({
  required AppDatabase db,
  required AnalyticsPipeline pipeline,
  required int daysSinceInstall,
  required String lastSent,
}) async {
  const buckets = <int, String>{1: 'd1', 7: 'd7', 30: 'd30'};
  var sent = lastSent;
  for (final entry in buckets.entries) {
    if (daysSinceInstall < entry.key) continue;
    if (_bucketRank(sent) >= _bucketRank(entry.value)) continue;
    await pipeline.log(
      AnalyticsEvent(AnalyticsEvents.retentionBucket, {
        'bucket': entry.value,
        'days_since_install': daysSinceInstall,
      }),
    );
    sent = entry.value;
    await db.setRetentionBucket(sent);
  }
}

int _bucketRank(String bucket) {
  switch (bucket) {
    case 'd1':
      return 1;
    case 'd7':
      return 2;
    case 'd30':
      return 3;
    default:
      return 0;
  }
}
