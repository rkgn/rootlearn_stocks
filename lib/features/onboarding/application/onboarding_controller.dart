import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';

class OnboardingSnapshot {
  const new({
    required this.loaded,
    required this.done,
    required this.dailyGoalMin,
    this.suggestedStartModuleId,
  });

  final bool loaded;
  final bool done;
  final int dailyGoalMin;
  final String? suggestedStartModuleId;
}

class OnboardingController extends AsyncNotifier<OnboardingSnapshot> {
  @override
  Future<OnboardingSnapshot> build() async {
    final prefs = await ref.read(databaseProvider).ensurePrefs();
    return OnboardingSnapshot(
      loaded: true,
      done: prefs.onboardingDone,
      dailyGoalMin: prefs.dailyGoalMin,
      suggestedStartModuleId: prefs.suggestedStartModuleId,
    );
  }

  Future<void> logStep(String step) async {
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(
            AnalyticsEvents.onboardingStepViewed,
            <String, Object?>{'step': step},
          ),
        );
  }

  Future<void> acceptDisclaimer() async {
    await ref
        .read(databaseProvider)
        .acceptDisclaimer(ref.read(clockProvider).now());
  }

  Future<void> setDailyGoal(int minutes) async {
    await ref.read(databaseProvider).setDailyGoalMin(minutes);
    final current = state.asData?.value;
    state = AsyncData(
      OnboardingSnapshot(
        loaded: true,
        done: current?.done ?? false,
        dailyGoalMin: minutes,
        suggestedStartModuleId: current?.suggestedStartModuleId,
      ),
    );
  }

  Future<void> complete({required bool placementTaken}) async {
    final goal = state.asData?.value.dailyGoalMin ?? 10;
    await ref.read(databaseProvider).completeOnboarding(dailyGoalMin: goal);
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.onboardingCompleted, <String, Object?>{
            'daily_goal_min': goal,
            'placement_taken': placementTaken,
          }),
        );
    state = AsyncData(
      OnboardingSnapshot(
        loaded: true,
        done: true,
        dailyGoalMin: goal,
        suggestedStartModuleId: state.asData?.value.suggestedStartModuleId,
      ),
    );
  }

  Future<void> saveSuggestion(String moduleId) async {
    final current = state.asData?.value;
    state = AsyncData(
      OnboardingSnapshot(
        loaded: true,
        done: current?.done ?? false,
        dailyGoalMin: current?.dailyGoalMin ?? 10,
        suggestedStartModuleId: moduleId,
      ),
    );
  }
}

final onboardingControllerProvider =
    AsyncNotifierProvider<OnboardingController, OnboardingSnapshot>(
      OnboardingController.new,
    );
