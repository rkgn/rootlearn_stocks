import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/analytics/session_tracker.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_controller.dart';
import 'package:rootlearn_stocks/core/router/app_router.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/connectivity_gate/presentation/offline_overlay.dart';
import 'package:rootlearn_stocks/features/onboarding/application/onboarding_controller.dart';

class RootLearnApp extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RootLearnApp> createState() => _RootLearnAppState();
}

class _RootLearnAppState extends ConsumerState<RootLearnApp> {
  String? _lastScreen;

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final gate = ref.watch(connectivityControllerProvider);
    final onboarding = ref.watch(onboardingControllerProvider);
    return MaterialApp.router(
      title: 'RootLearn – Stocks',
      debugShowCheckedModeBanner: false,
      theme: RLTheme.dark(),
      darkTheme: RLTheme.dark(),
      themeMode: ThemeMode.dark,
      routerConfig: router,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final clamped = media.copyWith(
          textScaler: media.textScaler.clamp(
            minScaleFactor: 1,
            maxScaleFactor: 2,
          ),
        );
        final location = router.routerDelegate.currentConfiguration.uri.path;
        if (location.isNotEmpty && location != _lastScreen) {
          _lastScreen = location;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(sessionTrackerProvider).recordScreen();
            unawaited(
              ref
                  .read(analyticsPipelineProvider)
                  .log(
                    AnalyticsEvent(AnalyticsEvents.screenView, {
                      'screen': location,
                    }),
                  ),
            );
          });
        }
        return MediaQuery(
          data: clamped,
          child: Stack(
            children: [
              if (onboarding.isLoading)
                ColoredBox(color: Theme.of(context).scaffoldBackgroundColor)
              else
                child ?? const SizedBox.shrink(),
              if (gate.blocked)
                Positioned.fill(
                  child: OfflineOverlay(
                    checking: gate.checking,
                    onRetry: () {
                      unawaited(
                        ref
                            .read(connectivityControllerProvider.notifier)
                            .recheck(trigger: 'resume'),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
