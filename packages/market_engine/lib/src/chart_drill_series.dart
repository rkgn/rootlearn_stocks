import 'package:market_engine/src/aggregate.dart';
import 'package:market_engine/src/candle.dart';
import 'package:market_engine/src/params.dart';
import 'package:market_engine/src/prng.dart';

/// Timeframes shown on the prototype chart drill.
enum ChartDrillTimeframe { m5, h1, daily, weekly }

/// Prototype chart-drill paths. Seeds, start prices and bar counts come from
/// [MarketSimParams], which the app fills from market-simulation config.
class ChartDrillSeries {
  new(this.params) : base5m = _buildBase(params) {
    timeframes = <ChartDrillTimeframe, List<Candle>>{
      ChartDrillTimeframe.m5: _tail(base5m, 40),
      ChartDrillTimeframe.h1: _tail(aggregateCandles(base5m, 12), 40),
      ChartDrillTimeframe.daily: _tail(
        aggregateCandles(base5m, params.chartDrillBarsPerDay),
        16,
      ),
      ChartDrillTimeframe.weekly: _tail(
        aggregateCandles(base5m, params.chartDrillBarsPerDay * 5),
        16,
      ),
    };
    replay = _buildReplay(params);
  }

  final MarketSimParams params;
  final List<Candle> base5m;
  late final Map<ChartDrillTimeframe, List<Candle>> timeframes;
  late final List<Candle> replay;

  List<Candle> candlesFor(ChartDrillTimeframe timeframe) =>
      timeframes[timeframe]!;

  static const List<double> _lateDrifts = <double>[
    0.25,
    0.1,
    -0.35,
    -0.2,
    0.3,
    0.45,
    0.2,
    -0.1,
    -0.4,
    -0.15,
    0.35,
    0.5,
    0.25,
    0.4,
    0.15,
    0.3,
  ];

  static const List<double> _weekDrifts = <double>[
    0.2,
    -0.25,
    0.3,
    -0.1,
    0.25,
    -0.3,
    0.15,
    0.35,
    -0.2,
    0.1,
    0.3,
    -0.15,
    0.2,
  ];

  static List<Candle> _buildBase(MarketSimParams params) {
    final rng = Mulberry32(params.chartDrillSeed);
    final out = <Candle>[];
    var price = params.chartDrillStartPrice;
    final perDay = params.chartDrillBarsPerDay;
    final days = params.chartDrillDays;
    for (var i = 0; i < perDay * days; i++) {
      final day = i ~/ perDay;
      final week = day ~/ 5;
      final drift = day >= days - 16
          ? _lateDrifts[day - (days - 16)]
          : (week < _weekDrifts.length ? _weekDrifts[week] : 0.1);
      final open = price;
      final close = open + drift + (rng.nextDouble() - 0.5) * 16;
      final high = (open > close ? open : close) + rng.nextDouble() * 7;
      final low = (open < close ? open : close) - rng.nextDouble() * 7;
      final volume =
          40000 + rng.nextDouble() * 60000 + (close - open).abs() * 2500;
      out.add(
        Candle(open: open, high: high, low: low, close: close, volume: volume),
      );
      price = close;
    }
    return out;
  }

  static List<Candle> _buildReplay(MarketSimParams params) {
    final rng = Mulberry32(params.replaySeed);
    final out = <Candle>[];
    var price = params.replayStartPrice;
    for (var i = 0; i < params.replayBars; i++) {
      final open = price;
      final close = i < 26
          ? open + (rng.nextDouble() - 0.42) * 7
          : open + 2.2 + (rng.nextDouble() - 0.5) * 4;
      final high = (open > close ? open : close) + rng.nextDouble() * 2.4;
      final low = (open < close ? open : close) - rng.nextDouble() * 2.4;
      final volume = i < 26
          ? 30000 + rng.nextDouble() * 20000
          : 60000 + rng.nextDouble() * 40000;
      out.add(
        Candle(open: open, high: high, low: low, close: close, volume: volume),
      );
      price = close;
    }
    return out;
  }

  static List<Candle> _tail(List<Candle> source, int count) {
    if (source.length <= count) return List<Candle>.of(source);
    return source.sublist(source.length - count);
  }
}

String chartDrillTimeframeLabel(ChartDrillTimeframe timeframe) {
  return switch (timeframe) {
    ChartDrillTimeframe.m5 => '5-minute · last 1 session',
    ChartDrillTimeframe.h1 => '1-hour · last 6 sessions',
    ChartDrillTimeframe.daily => 'Daily · last 16 sessions',
    ChartDrillTimeframe.weekly => 'Weekly · last 16 weeks',
  };
}

String chartDrillTimeframeCode(ChartDrillTimeframe timeframe) {
  return switch (timeframe) {
    ChartDrillTimeframe.m5 => '5m',
    ChartDrillTimeframe.h1 => '1h',
    ChartDrillTimeframe.daily => 'D',
    ChartDrillTimeframe.weekly => 'W',
  };
}

String chartDrillCandleSpan(ChartDrillTimeframe timeframe) {
  return switch (timeframe) {
    ChartDrillTimeframe.m5 => '5 minutes',
    ChartDrillTimeframe.h1 => '1 hour',
    ChartDrillTimeframe.daily => '1 day',
    ChartDrillTimeframe.weekly => '1 week',
  };
}
