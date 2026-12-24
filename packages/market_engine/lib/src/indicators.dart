import 'package:market_engine/src/candle.dart';

/// Exponential moving average of closes. Leading values before [period] are null.
List<double?> ema(List<Candle> candles, int period) {
  final out = List<double?>.filled(candles.length, null);
  if (period <= 0 || candles.length < period) return out;
  var sum = 0.0;
  for (var i = 0; i < period; i++) {
    sum += candles[i].close;
  }
  var value = sum / period;
  out[period - 1] = value;
  final k = 2 / (period + 1);
  for (var i = period; i < candles.length; i++) {
    value = candles[i].close * k + value * (1 - k);
    out[i] = value;
  }
  return out;
}

/// Wilder RSI. Leading values before [period] are null.
List<double?> rsi(List<Candle> candles, {int period = 14}) {
  final out = List<double?>.filled(candles.length, null);
  if (candles.length <= period) return out;
  var gain = 0.0;
  var loss = 0.0;
  for (var i = 1; i <= period; i++) {
    final change = candles[i].close - candles[i - 1].close;
    if (change >= 0) {
      gain += change;
    } else {
      loss -= change;
    }
  }
  gain /= period;
  loss /= period;
  out[period] = _rsiFrom(gain, loss);
  for (var i = period + 1; i < candles.length; i++) {
    final change = candles[i].close - candles[i - 1].close;
    final up = change > 0 ? change : 0.0;
    final down = change < 0 ? -change : 0.0;
    gain = (gain * (period - 1) + up) / period;
    loss = (loss * (period - 1) + down) / period;
    out[i] = _rsiFrom(gain, loss);
  }
  return out;
}

double _rsiFrom(double gain, double loss) {
  if (loss == 0) return 100;
  final rs = gain / loss;
  return 100 - (100 / (1 + rs));
}

class MacdPoint {
  const new({this.macd, this.signal, this.histogram});

  final double? macd;
  final double? signal;
  final double? histogram;
}

/// MACD(12, 26, 9) on closes.
List<MacdPoint> macd(
  List<Candle> candles, {
  int fast = 12,
  int slow = 26,
  int signalPeriod = 9,
}) {
  final fastEma = ema(candles, fast);
  final slowEma = ema(candles, slow);
  final macdLine = List<double?>.filled(candles.length, null);
  for (var i = 0; i < candles.length; i++) {
    final a = fastEma[i];
    final b = slowEma[i];
    if (a != null && b != null) macdLine[i] = a - b;
  }
  final signal = List<double?>.filled(candles.length, null);
  final first = macdLine.indexWhere((value) => value != null);
  if (first >= 0 && candles.length >= first + signalPeriod) {
    var sum = 0.0;
    for (var i = 0; i < signalPeriod; i++) {
      sum += macdLine[first + i]!;
    }
    var value = sum / signalPeriod;
    signal[first + signalPeriod - 1] = value;
    final k = 2 / (signalPeriod + 1);
    for (var i = first + signalPeriod; i < candles.length; i++) {
      value = macdLine[i]! * k + value * (1 - k);
      signal[i] = value;
    }
  }
  return List<MacdPoint>.generate(candles.length, (i) {
    final line = macdLine[i];
    final sig = signal[i];
    return MacdPoint(
      macd: line,
      signal: sig,
      histogram: line != null && sig != null ? line - sig : null,
    );
  });
}
