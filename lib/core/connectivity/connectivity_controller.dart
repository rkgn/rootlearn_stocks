import 'dart:async';

import 'package:content_schema/content_schema.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';

class ConnectivityGateState {
  const new({
    required this.status,
    required this.blocked,
    required this.checking,
  });

  final ConnectivityStatus status;
  final bool blocked;
  final bool checking;
}

class ConnectivityController extends Notifier<ConnectivityGateState> {
  // Cancelled in [start] before replacement and again in [build] onDispose.
  // ignore: cancel_subscriptions
  StreamSubscription<List<dynamic>>? _sub;
  Timer? _retry;
  DateTime? _blockedAt;

  @override
  ConnectivityGateState build() {
    ref.onDispose(() {
      final sub = _sub;
      if (sub != null) unawaited(sub.cancel());
      _retry?.cancel();
    });
    unawaited(Future<void>.microtask(start));
    return const ConnectivityGateState(
      status: ConnectivityStatus.checking,
      blocked: false,
      checking: true,
    );
  }

  Future<void> start() async {
    final service = ref.read(connectivityServiceProvider);
    final previous = _sub;
    if (previous != null) await previous.cancel();
    _sub = service.changes.listen((_) {
      unawaited(recheck(trigger: 'resume'));
    });
    await recheck(trigger: 'launch');
  }

  Future<void> recheck({required String trigger}) async {
    final config = ref.read(appConfigProvider);
    if (!config.flags.connectivityGate ||
        config.connectivity.policy == ConnectivityGatePolicy.off) {
      state = const ConnectivityGateState(
        status: ConnectivityStatus.online,
        blocked: false,
        checking: false,
      );
      return;
    }
    state = ConnectivityGateState(
      status: ConnectivityStatus.checking,
      blocked: state.blocked,
      checking: true,
    );
    final online = await ref.read(connectivityServiceProvider).isOnline();
    if (online) {
      if (state.blocked) {
        final wait = _blockedAt == null
            ? 0
            : DateTime.now().difference(_blockedAt!).inSeconds;
        await ref
            .read(analyticsPipelineProvider)
            .log(
              AnalyticsEvent(AnalyticsEvents.connectivityGateRecovered, {
                'trigger': trigger,
                'wait_s': wait,
              }),
            );
      }
      _retry?.cancel();
      _blockedAt = null;
      state = const ConnectivityGateState(
        status: ConnectivityStatus.online,
        blocked: false,
        checking: false,
      );
      return;
    }
    final warnOnly =
        config.connectivity.policy == ConnectivityGatePolicy.warnOnly;
    if (!state.blocked && !warnOnly) {
      _blockedAt = DateTime.now();
      await ref
          .read(analyticsPipelineProvider)
          .log(
            AnalyticsEvent(AnalyticsEvents.connectivityGateBlocked, {
              'trigger': trigger,
              'wait_s': 0,
            }),
          );
    }
    state = ConnectivityGateState(
      status: ConnectivityStatus.offline,
      blocked: !warnOnly,
      checking: false,
    );
    _retry?.cancel();
    _retry = Timer.periodic(
      Duration(milliseconds: config.connectivity.recheckIntervalMs),
      (_) => unawaited(recheck(trigger: 'resume')),
    );
  }
}

final connectivityControllerProvider =
    NotifierProvider<ConnectivityController, ConnectivityGateState>(
      ConnectivityController.new,
    );
