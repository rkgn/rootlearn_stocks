/// Regime the generator walks while building the 1-minute base series.
enum MarketRegime { trendUp, trendDown, range }

/// Candlestick patterns taught in the curriculum.
enum CandlePattern {
  marubozu,
  spinningTop,
  doji,
  hammer,
  shootingStar,
  bullishEngulfing,
  bearishEngulfing,
}

/// Volume story layered on the correlated volume model.
enum VolumeScenario { normal, genuineBreakout, fakeOut }

/// Plain parameters the engine reads. The app fills these from the typed
/// market-simulation config so generation stays free of Flutter and JSON.
class MarketSimParams {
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

  factory defaults() => const MarketSimParams(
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

  double roundTick(double price) {
    final ticks = (price / tickSize).round();
    final rounded = ticks * tickSize;
    return rounded < tickSize ? tickSize : rounded;
  }
}

/// What a generated series recorded for later grading.
class PatternTruth {
  const new({
    required this.pattern,
    required this.index,
    required this.pivotPrice,
  });

  final CandlePattern pattern;
  final int index;
  final double pivotPrice;
}

class VolumeTruth {
  const new({
    required this.scenario,
    required this.index,
    required this.ratioToAverage,
  });

  final VolumeScenario scenario;
  final int index;
  final double ratioToAverage;
}
