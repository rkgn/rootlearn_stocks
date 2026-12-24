import 'dart:math' as math;

import 'package:market_engine/src/candle.dart';
import 'package:market_engine/src/params.dart';
import 'package:market_engine/src/patterns.dart';
import 'package:market_engine/src/prng.dart';
import 'package:market_engine/src/volume.dart';

class GeneratedSeries {
  const new({
    required this.seed,
    required this.regime,
    required this.candles,
    this.pattern,
    this.volume,
  });

  final int seed;
  final MarketRegime regime;
  final List<Candle> candles;
  final PatternTruth? pattern;
  final VolumeTruth? volume;
}

/// Seeded 1-minute generator. GBM for trends, Ornstein–Uhlenbeck for ranges.
class MarketSimulator {
  const new();

  GeneratedSeries generate({
    required int seed,
    required MarketSimParams params,
    required int bars,
    MarketRegime regime = MarketRegime.trendUp,
    CandlePattern? pattern,
    VolumeScenario volumeScenario = VolumeScenario.normal,
    int? patternIndex,
  }) {
    final rng = Xoshiro128StarStar(seed);
    const volumeModel = VolumeModel();
    final candles = <Candle>[];
    final volumes = <double>[];
    var price = params.roundTick(params.startPrice);
    final dt = 1 / (params.tradingDaysPerYear * params.sessionMinutes);
    final sqrtDt = math.sqrt(dt);
    final rangeMean = price;

    for (var i = 0; i < bars; i++) {
      final open = price;
      final z = rng.nextGaussian();
      final next = switch (regime) {
        MarketRegime.trendUp => _gbm(
          price,
          params.trendUpDrift,
          params.trendVolatility,
          dt,
          sqrtDt,
          z,
        ),
        MarketRegime.trendDown => _gbm(
          price,
          params.trendDownDrift,
          params.trendVolatility,
          dt,
          sqrtDt,
          z,
        ),
        MarketRegime.range => _ou(
          price,
          rangeMean,
          params.rangeTheta,
          params.rangeVolatility,
          dt,
          sqrtDt,
          z,
        ),
      };
      final close = params.roundTick(next);
      final wick = params.tickSize * (1 + rng.nextDouble() * 6);
      final high = params.roundTick(math.max(open, close) + wick);
      final low = params.roundTick(
        math.max(params.tickSize, math.min(open, close) - wick),
      );
      final absoluteReturn = open == 0 ? 0.0 : ((close - open) / open).abs();
      final volume = volumeModel.sample(
        rng: rng,
        params: params,
        minuteOfSession: i % params.sessionMinutes,
        absoluteReturn: absoluteReturn,
      );
      candles.add(
        Candle(
          open: open,
          high: high < math.max(open, close) ? math.max(open, close) : high,
          low: low > math.min(open, close) ? math.min(open, close) : low,
          close: close,
          volume: volume,
        ),
      );
      volumes.add(volume);
      price = close;
    }

    PatternTruth? patternTruth;
    if (pattern != null && candles.isNotEmpty) {
      patternTruth = const PatternInjector().inject(
        candles: candles,
        pattern: pattern,
        params: params,
        index: patternIndex,
      );
    }

    VolumeTruth? volumeTruth;
    if (candles.isNotEmpty) {
      final index = patternTruth?.index ?? candles.length - 1;
      final ratio = volumeModel.applyScenario(
        volumes: volumes,
        index: index,
        scenario: volumeScenario,
        params: params,
      );
      for (var i = 0; i < candles.length; i++) {
        candles[i] = candles[i].copyWith(volume: volumes[i]);
      }
      volumeTruth = VolumeTruth(
        scenario: volumeScenario,
        index: index,
        ratioToAverage: ratio,
      );
    }

    return GeneratedSeries(
      seed: seed,
      regime: regime,
      candles: candles,
      pattern: patternTruth,
      volume: volumeTruth,
    );
  }

  double _gbm(
    double price,
    double drift,
    double volatility,
    double dt,
    double sqrtDt,
    double z,
  ) {
    final shock =
        (drift - 0.5 * volatility * volatility) * dt + volatility * sqrtDt * z;
    return price * math.exp(shock);
  }

  double _ou(
    double price,
    double mean,
    double theta,
    double volatility,
    double dt,
    double sqrtDt,
    double z,
  ) {
    return price + theta * (mean - price) * dt + volatility * mean * sqrtDt * z;
  }
}
