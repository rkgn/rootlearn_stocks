import 'dart:math' as math;

import 'package:market_engine/src/candle.dart';
import 'package:market_engine/src/params.dart';

/// Rewrites a short window so the requested candlestick pattern is present,
/// then records the pivot. Surrounding bars stay on the generated path.
class PatternInjector {
  const new();

  PatternTruth inject({
    required List<Candle> candles,
    required CandlePattern pattern,
    required MarketSimParams params,
    int? index,
  }) {
    final at = (index ?? (candles.length * 2 ~/ 3)).clamp(
      pattern == CandlePattern.bullishEngulfing ||
              pattern == CandlePattern.bearishEngulfing
          ? 1
          : 0,
      candles.length - 1,
    );
    switch (pattern) {
      case CandlePattern.marubozu:
        candles[at] = _marubozu(candles[at], params, bullish: true);
      case CandlePattern.spinningTop:
        candles[at] = _spinningTop(candles[at], params);
      case CandlePattern.doji:
        candles[at] = _doji(candles[at], params);
      case CandlePattern.hammer:
        candles[at] = _hammer(candles[at], params);
      case CandlePattern.shootingStar:
        candles[at] = _shootingStar(candles[at], params);
      case CandlePattern.bullishEngulfing:
        _engulf(candles, at, params, bullish: true);
      case CandlePattern.bearishEngulfing:
        _engulf(candles, at, params, bullish: false);
    }
    final pivot = candles[at];
    return PatternTruth(
      pattern: pattern,
      index: at,
      pivotPrice: pattern == CandlePattern.hammer
          ? pivot.low
          : pattern == CandlePattern.shootingStar
          ? pivot.high
          : pivot.close,
    );
  }

  Candle _marubozu(
    Candle bar,
    MarketSimParams params, {
    required bool bullish,
  }) {
    final open = params.roundTick(bar.open);
    final close = params.roundTick(bullish ? open * 1.012 : open * 0.988);
    return Candle(
      open: open,
      high: math.max(open, close),
      low: math.min(open, close),
      close: close,
      volume: bar.volume,
    );
  }

  Candle _spinningTop(Candle bar, MarketSimParams params) {
    final mid = params.roundTick((bar.open + bar.close) / 2);
    final body = params.roundTick(math.max(params.tickSize * 2, mid * 0.001));
    final open = params.roundTick(mid - body / 2);
    final close = params.roundTick(mid + body / 2);
    final wick = params.roundTick(math.max(body * 2.2, mid * 0.004));
    return Candle(
      open: open,
      high: params.roundTick(math.max(open, close) + wick),
      low: params.roundTick(math.min(open, close) - wick),
      close: close,
      volume: bar.volume,
    );
  }

  Candle _doji(Candle bar, MarketSimParams params) {
    final price = params.roundTick(bar.close);
    final wick = params.roundTick(math.max(params.tickSize * 8, price * 0.004));
    return Candle(
      open: price,
      high: params.roundTick(price + wick),
      low: params.roundTick(price - wick),
      close: price,
      volume: bar.volume,
    );
  }

  Candle _hammer(Candle bar, MarketSimParams params) {
    final close = params.roundTick(bar.close);
    final body = params.roundTick(math.max(params.tickSize * 4, close * 0.002));
    final open = params.roundTick(close - body);
    final lower = params.roundTick(body * 2.6);
    return Candle(
      open: open,
      high: params.roundTick(close + params.tickSize),
      low: params.roundTick(open - lower),
      close: close,
      volume: bar.volume,
    );
  }

  Candle _shootingStar(Candle bar, MarketSimParams params) {
    final close = params.roundTick(bar.close);
    final body = params.roundTick(math.max(params.tickSize * 4, close * 0.002));
    final open = params.roundTick(close + body);
    final upper = params.roundTick(body * 2.6);
    return Candle(
      open: open,
      high: params.roundTick(open + upper),
      low: params.roundTick(close - params.tickSize),
      close: close,
      volume: bar.volume,
    );
  }

  void _engulf(
    List<Candle> candles,
    int at,
    MarketSimParams params, {
    required bool bullish,
  }) {
    final prev = candles[at - 1];
    final anchor = params.roundTick(prev.close);
    final small = params.roundTick(
      math.max(params.tickSize * 6, anchor * 0.003),
    );
    final firstOpen = bullish
        ? params.roundTick(anchor + small)
        : params.roundTick(anchor - small);
    final firstClose = anchor;
    candles[at - 1] = Candle(
      open: firstOpen,
      high: params.roundTick(math.max(firstOpen, firstClose) + params.tickSize),
      low: params.roundTick(math.min(firstOpen, firstClose) - params.tickSize),
      close: firstClose,
      volume: prev.volume,
    );
    final secondOpen = bullish
        ? params.roundTick(firstClose - params.tickSize)
        : params.roundTick(firstClose + params.tickSize);
    final secondClose = bullish
        ? params.roundTick(firstOpen + small)
        : params.roundTick(firstOpen - small);
    candles[at] = Candle(
      open: secondOpen,
      high: params.roundTick(
        math.max(secondOpen, secondClose) + params.tickSize,
      ),
      low: params.roundTick(
        math.min(secondOpen, secondClose) - params.tickSize,
      ),
      close: secondClose,
      volume: candles[at].volume,
    );
  }
}

/// Shape checks used by tests and by later drill grading.
bool matchesPattern(List<Candle> candles, CandlePattern pattern, int index) {
  if (index < 0 || index >= candles.length) return false;
  final bar = candles[index];
  final range = bar.range;
  if (range <= 0) return pattern == CandlePattern.doji && bar.body == 0;
  final bodyRatio = bar.body / range;
  final upper = bar.high - math.max(bar.open, bar.close);
  final lower = math.min(bar.open, bar.close) - bar.low;
  return switch (pattern) {
    CandlePattern.marubozu => bodyRatio >= 0.9,
    CandlePattern.spinningTop =>
      bodyRatio <= 0.35 && upper > bar.body && lower > bar.body,
    CandlePattern.doji => bodyRatio <= 0.1,
    CandlePattern.hammer =>
      lower >= bar.body * 2 && upper <= bar.body && bar.close >= bar.open,
    CandlePattern.shootingStar =>
      upper >= bar.body * 2 && lower <= bar.body && bar.close <= bar.open,
    CandlePattern.bullishEngulfing =>
      index > 0 &&
          candles[index - 1].close < candles[index - 1].open &&
          bar.close > bar.open &&
          bar.open <= candles[index - 1].close &&
          bar.close >= candles[index - 1].open,
    CandlePattern.bearishEngulfing =>
      index > 0 &&
          candles[index - 1].close > candles[index - 1].open &&
          bar.close < bar.open &&
          bar.open >= candles[index - 1].close &&
          bar.close <= candles[index - 1].open,
  };
}
