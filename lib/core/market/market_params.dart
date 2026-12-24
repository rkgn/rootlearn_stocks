import 'package:content_schema/content_schema.dart';
import 'package:market_engine/market_engine.dart';

/// Maps the typed market-simulation config onto the pure-Dart engine.
MarketSimParams marketParamsFrom(MarketSimulationConfig config) {
  return MarketSimParams(
    tickSize: config.tickSize,
    riskFreeRate: config.riskFreeRate,
    sessionMinutes: config.sessionMinutes,
    tradingDaysPerYear: config.tradingDaysPerYear,
    startPrice: config.startPrice,
    trendUpDrift: config.trendUpDrift,
    trendDownDrift: config.trendDownDrift,
    trendVolatility: config.trendVolatility,
    rangeVolatility: config.rangeVolatility,
    rangeTheta: config.rangeTheta,
    volumeBase: config.volumeBase,
    volumeNoise: config.volumeNoise,
    volumeReturnSensitivity: config.volumeReturnSensitivity,
    breakoutVolumeMultiple: config.breakoutVolumeMultiple,
    fakeOutVolumeMultiple: config.fakeOutVolumeMultiple,
    strikeCount: config.strikeCount,
    ivAtm: config.ivAtm,
    ivSkew: config.ivSkew,
    ivConvexity: config.ivConvexity,
    chartDrillSeed: config.chartDrillSeed,
    chartDrillStartPrice: config.chartDrillStartPrice,
    chartDrillBarsPerDay: config.chartDrillBarsPerDay,
    chartDrillDays: config.chartDrillDays,
    replaySeed: config.replaySeed,
    replayStartPrice: config.replayStartPrice,
    replayBars: config.replayBars,
    replayHistory: config.replayHistory,
    replayFuture: config.replayFuture,
  );
}
