import 'dart:math' as math;

import 'package:market_engine/src/params.dart';
import 'package:market_engine/src/prng.dart';

/// NSE cash-session U-curve. High near the open and the close, quieter midday.
double nseActivityCurve(int minuteOfSession, int sessionMinutes) {
  if (sessionMinutes <= 1) return 1;
  final t =
      (minuteOfSession.clamp(0, sessionMinutes - 1)) / (sessionMinutes - 1);
  final open = math.exp(-math.pow((t - 0.04) / 0.12, 2).toDouble());
  final close = math.exp(-math.pow((t - 0.96) / 0.12, 2).toDouble());
  return 0.72 + 0.85 * open + 0.7 * close;
}

class VolumeModel {
  const new();

  double sample({
    required Xoshiro128StarStar rng,
    required MarketSimParams params,
    required int minuteOfSession,
    required double absoluteReturn,
  }) {
    final noise = math.exp(params.volumeNoise * rng.nextGaussian());
    final curve = nseActivityCurve(minuteOfSession, params.sessionMinutes);
    final impulse = 1 + params.volumeReturnSensitivity * absoluteReturn;
    final volume = params.volumeBase * noise * curve * impulse;
    return volume < 1 ? 1 : volume;
  }

  /// Forces the bar at [index] to clear the scenario multiple of the prior
  /// 20-bar average, and returns the realised ratio.
  double applyScenario({
    required List<double> volumes,
    required int index,
    required VolumeScenario scenario,
    required MarketSimParams params,
  }) {
    if (scenario == VolumeScenario.normal || index <= 0) {
      return _ratio(volumes, index);
    }
    final average = _average(volumes, index);
    if (average <= 0) return 0;
    if (scenario == VolumeScenario.genuineBreakout) {
      final floor = average * params.breakoutVolumeMultiple;
      if (volumes[index] < floor) volumes[index] = floor;
    } else {
      final cap = average * params.fakeOutVolumeMultiple;
      if (volumes[index] > cap) volumes[index] = cap;
    }
    return volumes[index] / average;
  }

  double _ratio(List<double> volumes, int index) {
    final average = _average(volumes, index);
    if (average <= 0) return 0;
    return volumes[index] / average;
  }

  double _average(List<double> volumes, int index) {
    final start = math.max(0, index - 20);
    if (index <= start) return volumes[index];
    var sum = 0.0;
    for (var i = start; i < index; i++) {
      sum += volumes[i];
    }
    return sum / (index - start);
  }
}
