import 'package:content_schema/src/json_read.dart';

/// Typed market-simulation parameters. Defaults match the approved spec:
/// ₹0.05 tick and a 6.5% risk-free rate.
class MarketSimulationConfig {
  const new({
    required this.tickSize,
    required this.riskFreeRate,
    required this.sessionMinutes,
    required this.tradingDaysPerYear,
    required this.startPrice,
    required this.trendUpDrift,
    required this.trendDownDrift,
    required this.trendVolatility,
    required this.rangeVolatility,
    required this.rangeTheta,
    required this.volumeBase,
    required this.volumeNoise,
    required this.volumeReturnSensitivity,
    required this.breakoutVolumeMultiple,
    required this.fakeOutVolumeMultiple,
    required this.strikeCount,
    required this.ivAtm,
    required this.ivSkew,
    required this.ivConvexity,
    required this.chartDrillSeed,
    required this.chartDrillStartPrice,
    required this.chartDrillBarsPerDay,
    required this.chartDrillDays,
    required this.replaySeed,
    required this.replayStartPrice,
    required this.replayBars,
    required this.replayHistory,
    required this.replayFuture,
  });

  factory defaults() => const MarketSimulationConfig(
    tickSize: 0.05,
    riskFreeRate: 0.065,
    sessionMinutes: 375,
    tradingDaysPerYear: 252,
    startPrice: 1000,
    trendUpDrift: 0.18,
    trendDownDrift: -0.16,
    trendVolatility: 0.22,
    rangeVolatility: 0.14,
    rangeTheta: 8,
    volumeBase: 48000,
    volumeNoise: 0.28,
    volumeReturnSensitivity: 18,
    breakoutVolumeMultiple: 1.8,
    fakeOutVolumeMultiple: 0.85,
    strikeCount: 15,
    ivAtm: 0.16,
    ivSkew: -0.35,
    ivConvexity: 1.4,
    chartDrillSeed: 20261224,
    chartDrillStartPrice: 23640,
    chartDrillBarsPerDay: 75,
    chartDrillDays: 80,
    replaySeed: 771,
    replayStartPrice: 418,
    replayBars: 40,
    replayHistory: 28,
    replayFuture: 8,
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    MarketSimulationConfig fallback,
  ) {
    const path = 'marketSimulation.';
    return MarketSimulationConfig(
      tickSize: read.number(
        json,
        'tickSize',
        fallback.tickSize,
        path: path,
        min: 0.01,
        max: 1,
      ),
      riskFreeRate: read.number(
        json,
        'riskFreeRate',
        fallback.riskFreeRate,
        path: path,
        min: 0,
        max: 0.25,
      ),
      sessionMinutes: read.integer(
        json,
        'sessionMinutes',
        fallback.sessionMinutes,
        path: path,
        min: 60,
        max: 600,
      ),
      tradingDaysPerYear: read.integer(
        json,
        'tradingDaysPerYear',
        fallback.tradingDaysPerYear,
        path: path,
        min: 200,
        max: 366,
      ),
      startPrice: read.number(
        json,
        'startPrice',
        fallback.startPrice,
        path: path,
        min: 1,
      ),
      trendUpDrift: read.number(
        json,
        'trendUpDrift',
        fallback.trendUpDrift,
        path: path,
      ),
      trendDownDrift: read.number(
        json,
        'trendDownDrift',
        fallback.trendDownDrift,
        path: path,
      ),
      trendVolatility: read.number(
        json,
        'trendVolatility',
        fallback.trendVolatility,
        path: path,
        min: 0.01,
        max: 1,
      ),
      rangeVolatility: read.number(
        json,
        'rangeVolatility',
        fallback.rangeVolatility,
        path: path,
        min: 0.01,
        max: 1,
      ),
      rangeTheta: read.number(
        json,
        'rangeTheta',
        fallback.rangeTheta,
        path: path,
        min: 0.1,
      ),
      volumeBase: read.number(
        json,
        'volumeBase',
        fallback.volumeBase,
        path: path,
        min: 1,
      ),
      volumeNoise: read.number(
        json,
        'volumeNoise',
        fallback.volumeNoise,
        path: path,
        min: 0,
        max: 2,
      ),
      volumeReturnSensitivity: read.number(
        json,
        'volumeReturnSensitivity',
        fallback.volumeReturnSensitivity,
        path: path,
        min: 0,
      ),
      breakoutVolumeMultiple: read.number(
        json,
        'breakoutVolumeMultiple',
        fallback.breakoutVolumeMultiple,
        path: path,
        min: 1,
      ),
      fakeOutVolumeMultiple: read.number(
        json,
        'fakeOutVolumeMultiple',
        fallback.fakeOutVolumeMultiple,
        path: path,
        min: 0.1,
        max: 1,
      ),
      strikeCount: read.integer(
        json,
        'strikeCount',
        fallback.strikeCount,
        path: path,
        min: 5,
        max: 31,
      ),
      ivAtm: read.number(json, 'ivAtm', fallback.ivAtm, path: path, min: 0.01),
      ivSkew: read.number(json, 'ivSkew', fallback.ivSkew, path: path),
      ivConvexity: read.number(
        json,
        'ivConvexity',
        fallback.ivConvexity,
        path: path,
      ),
      chartDrillSeed: read.integer(
        json,
        'chartDrillSeed',
        fallback.chartDrillSeed,
        path: path,
        min: 1,
      ),
      chartDrillStartPrice: read.number(
        json,
        'chartDrillStartPrice',
        fallback.chartDrillStartPrice,
        path: path,
        min: 1,
      ),
      chartDrillBarsPerDay: read.integer(
        json,
        'chartDrillBarsPerDay',
        fallback.chartDrillBarsPerDay,
        path: path,
        min: 1,
        max: 400,
      ),
      chartDrillDays: read.integer(
        json,
        'chartDrillDays',
        fallback.chartDrillDays,
        path: path,
        min: 16,
        max: 260,
      ),
      replaySeed: read.integer(
        json,
        'replaySeed',
        fallback.replaySeed,
        path: path,
        min: 1,
      ),
      replayStartPrice: read.number(
        json,
        'replayStartPrice',
        fallback.replayStartPrice,
        path: path,
        min: 1,
      ),
      replayBars: read.integer(
        json,
        'replayBars',
        fallback.replayBars,
        path: path,
        min: 8,
        max: 200,
      ),
      replayHistory: read.integer(
        json,
        'replayHistory',
        fallback.replayHistory,
        path: path,
        min: 4,
      ),
      replayFuture: read.integer(
        json,
        'replayFuture',
        fallback.replayFuture,
        path: path,
        min: 1,
        max: 40,
      ),
    );
  }

  final double tickSize;
  final double riskFreeRate;
  final int sessionMinutes;
  final int tradingDaysPerYear;
  final double startPrice;
  final double trendUpDrift;
  final double trendDownDrift;
  final double trendVolatility;
  final double rangeVolatility;
  final double rangeTheta;
  final double volumeBase;
  final double volumeNoise;
  final double volumeReturnSensitivity;
  final double breakoutVolumeMultiple;
  final double fakeOutVolumeMultiple;
  final int strikeCount;
  final double ivAtm;
  final double ivSkew;
  final double ivConvexity;
  final int chartDrillSeed;
  final double chartDrillStartPrice;
  final int chartDrillBarsPerDay;
  final int chartDrillDays;
  final int replaySeed;
  final double replayStartPrice;
  final int replayBars;
  final int replayHistory;
  final int replayFuture;
}
