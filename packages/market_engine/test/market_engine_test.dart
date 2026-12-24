import 'package:market_engine/market_engine.dart';
import 'package:test/test.dart';

bool _onTick(double price, double tick) {
  final ticks = price / tick;
  return (ticks - ticks.round()).abs() < 1e-6;
}

void main() {
  final params = MarketSimParams.defaults();

  test('package identity stays wired', () {
    expect(marketEnginePackageName, 'market_engine');
  });

  test('xoshiro128** is deterministic and seed-sensitive', () {
    final a = Xoshiro128StarStar(42);
    final b = Xoshiro128StarStar(42);
    final c = Xoshiro128StarStar(43);
    final first = List<int>.generate(8, (_) => a.nextUint32());
    final second = List<int>.generate(8, (_) => b.nextUint32());
    final other = List<int>.generate(8, (_) => c.nextUint32());
    expect(first, second);
    expect(first, isNot(other));
    expect(first.every((word) => word >= 0 && word <= 0xFFFFFFFF), isTrue);
  });

  test('mulberry32 matches the prototype stream', () {
    final rng = Mulberry32(20261224);
    expect(rng.nextDouble(), closeTo(0.958985548466444, 1e-12));
    expect(rng.nextDouble(), closeTo(0.6786284565459937, 1e-12));
    expect(rng.nextDouble(), closeTo(0.5465816075447947, 1e-12));
  });

  test('same seed reproduces the same candles', () {
    const simulator = MarketSimulator();
    final a = simulator.generate(
      seed: 99,
      params: params,
      bars: 120,
      pattern: CandlePattern.hammer,
    );
    final b = simulator.generate(
      seed: 99,
      params: params,
      bars: 120,
      pattern: CandlePattern.hammer,
    );
    expect(a.candles, b.candles);
    expect(a.pattern?.index, b.pattern?.index);
  });

  test('different seeds diverge', () {
    const simulator = MarketSimulator();
    final a = simulator.generate(seed: 1, params: params, bars: 40);
    final b = simulator.generate(seed: 2, params: params, bars: 40);
    expect(a.candles.first.close, isNot(b.candles.first.close));
  });

  test('generated candles keep OHLC invariants and tick prices', () {
    const simulator = MarketSimulator();
    for (final regime in MarketRegime.values) {
      final series = simulator.generate(
        seed: 7,
        params: params,
        bars: 300,
        regime: regime,
      );
      expect(series.candles, hasLength(300));
      for (final candle in series.candles) {
        expect(candle.isValid, isTrue, reason: '$candle');
        expect(_onTick(candle.open, params.tickSize), isTrue);
        expect(_onTick(candle.close, params.tickSize), isTrue);
      }
    }
  });

  test('every curriculum candlestick pattern is injected and recognisable', () {
    const simulator = MarketSimulator();
    for (final pattern in CandlePattern.values) {
      final series = simulator.generate(
        seed: 11,
        params: params,
        bars: 80,
        pattern: pattern,
        patternIndex: 50,
      );
      expect(series.pattern?.pattern, pattern);
      expect(series.pattern?.index, 50);
      expect(matchesPattern(series.candles, pattern, 50), isTrue);
      expect(series.candles.every((candle) => candle.isValid), isTrue);
    }
  });

  test('breakout and fake-out volume respect the configured multiples', () {
    const simulator = MarketSimulator();
    final real = simulator.generate(
      seed: 5,
      params: params,
      bars: 60,
      volumeScenario: VolumeScenario.genuineBreakout,
      patternIndex: 40,
    );
    final fake = simulator.generate(
      seed: 5,
      params: params,
      bars: 60,
      volumeScenario: VolumeScenario.fakeOut,
      patternIndex: 40,
    );
    expect(
      real.volume!.ratioToAverage,
      greaterThanOrEqualTo(params.breakoutVolumeMultiple - 1e-9),
    );
    expect(
      fake.volume!.ratioToAverage,
      lessThanOrEqualTo(params.fakeOutVolumeMultiple + 1e-9),
    );
  });

  test('NSE volume curve is higher at the open than at midday', () {
    final open = nseActivityCurve(0, params.sessionMinutes);
    final midday = nseActivityCurve(180, params.sessionMinutes);
    final close = nseActivityCurve(
      params.sessionMinutes - 1,
      params.sessionMinutes,
    );
    expect(open, greaterThan(midday));
    expect(close, greaterThan(midday));
  });

  test('multi-timeframe aggregation is exact', () {
    final source = <Candle>[
      for (var i = 0; i < 10; i++)
        Candle(
          open: 100 + i.toDouble(),
          high: 110 + i.toDouble(),
          low: 90 + i.toDouble(),
          close: 101 + i.toDouble(),
          volume: 10 + i.toDouble(),
        ),
    ];
    final grouped = aggregateCandles(source, 5);
    expect(grouped, hasLength(2));
    expect(grouped.first.open, source.first.open);
    expect(grouped.first.close, source[4].close);
    expect(grouped.first.high, source[4].high);
    expect(grouped.first.low, source.first.low);
    expect(
      grouped.first.volume,
      source.take(5).fold<double>(0, (sum, candle) => sum + candle.volume),
    );
    expect(aggregateCandles(source, 3), hasLength(3));
  });

  test('timeframe factors follow the 375-minute session', () {
    expect(timeframeFactor(ChartTimeframe.m5), 5);
    expect(timeframeFactor(ChartTimeframe.m15), 15);
    expect(timeframeFactor(ChartTimeframe.h1), 60);
    expect(timeframeFactor(ChartTimeframe.daily), 375);
    expect(timeframeFactor(ChartTimeframe.weekly), 1875);
  });

  test('chart drill series is deterministic and aggregated from one path', () {
    final a = ChartDrillSeries(params);
    final b = ChartDrillSeries(params);
    expect(a.base5m, b.base5m);
    expect(
      a.base5m,
      hasLength(params.chartDrillBarsPerDay * params.chartDrillDays),
    );
    expect(a.candlesFor(ChartDrillTimeframe.m5), hasLength(40));
    expect(a.candlesFor(ChartDrillTimeframe.h1), hasLength(40));
    expect(a.candlesFor(ChartDrillTimeframe.daily), hasLength(16));
    expect(a.candlesFor(ChartDrillTimeframe.weekly), hasLength(16));
    expect(a.replay, hasLength(params.replayBars));
    final hourly = aggregateCandles(a.base5m, 12);
    expect(a.candlesFor(ChartDrillTimeframe.h1).last.close, hourly.last.close);
    expect(a.base5m.every((candle) => candle.isValid), isTrue);
  });

  test('indicators stay aligned with the candle count', () {
    final series = const MarketSimulator().generate(
      seed: 3,
      params: params,
      bars: 80,
    );
    expect(ema(series.candles, 20), hasLength(80));
    expect(rsi(series.candles), hasLength(80));
    expect(macd(series.candles), hasLength(80));
    expect(ema(series.candles, 20).last, isNotNull);
    expect(rsi(series.candles).last, isNotNull);
    expect(macd(series.candles).last.histogram, isNotNull);
  });

  test('300 one-minute candles generate inside a loose budget', () {
    final watch = Stopwatch()..start();
    const MarketSimulator().generate(seed: 8, params: params, bars: 300);
    watch.stop();
    // Device budget is under 4 ms. CI hosts vary, so the test only guards
    // against a pathological regression and prints the measured time.
    // ignore: avoid_print
    print('market_engine 300 candles: ${watch.elapsedMicroseconds} µs');
    expect(watch.elapsedMilliseconds, lessThan(250));
  });
}
