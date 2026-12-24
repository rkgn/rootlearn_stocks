import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:rootlearn_stocks/app/providers.dart';

class SettingsState {
  const new({required this.analyticsOptOut, required this.crashReportsOptOut});

  final bool analyticsOptOut;
  final bool crashReportsOptOut;

  SettingsState copyWith({bool? analyticsOptOut, bool? crashReportsOptOut}) {
    return SettingsState(
      analyticsOptOut: analyticsOptOut ?? this.analyticsOptOut,
      crashReportsOptOut: crashReportsOptOut ?? this.crashReportsOptOut,
    );
  }
}

class SettingsController extends AsyncNotifier<SettingsState> {
  @override
  Future<SettingsState> build() async {
    final db = ref.watch(databaseProvider);
    final prefs = await db.ensurePrefs();
    return SettingsState(
      analyticsOptOut: prefs.analyticsOptOut,
      crashReportsOptOut: prefs.crashReportsOptOut,
    );
  }

  Future<void> setAnalyticsOptOut(bool optOut) async {
    final db = ref.read(databaseProvider);
    await db.setAnalyticsOptOut(optOut);
    final pipeline = ref.read(analyticsPipelineProvider);
    if (optOut) {
      await pipeline.log(
        // sent before collection stops
        ref.read(settingChangedEventProvider)(true),
      );
    }
    await pipeline.setOptedOut(optOut);
    if (!optOut) {
      await pipeline.log(ref.read(settingChangedEventProvider)(false));
    }
    state = AsyncData(
      (state.value ??
              const SettingsState(
                analyticsOptOut: false,
                crashReportsOptOut: false,
              ))
          .copyWith(analyticsOptOut: optOut),
    );
  }

  Future<void> setCrashOptOut(bool optOut) async {
    final db = ref.read(databaseProvider);
    await db.setCrashReportsOptOut(optOut);
    await ref.read(crashReporterProvider).setEnabled(!optOut);
    final pipeline = ref.read(analyticsPipelineProvider);
    await pipeline.log(ref.read(crashSettingChangedEventProvider)(optOut));
    state = AsyncData(
      (state.value ??
              const SettingsState(
                analyticsOptOut: false,
                crashReportsOptOut: false,
              ))
          .copyWith(crashReportsOptOut: optOut),
    );
  }
}

final settingsControllerProvider =
    AsyncNotifierProvider<SettingsController, SettingsState>(
      SettingsController.new,
    );
