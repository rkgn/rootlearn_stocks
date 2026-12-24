import 'package:market_engine/src/candle.dart';

/// Supported chart timeframes. Factors assume a 1-minute base series and a
/// 375-minute NSE cash session.
enum ChartTimeframe { m1, m5, m15, h1, daily, weekly }

int timeframeFactor(ChartTimeframe timeframe, {int sessionMinutes = 375}) {
  return switch (timeframe) {
    ChartTimeframe.m1 => 1,
    ChartTimeframe.m5 => 5,
    ChartTimeframe.m15 => 15,
    ChartTimeframe.h1 => 60,
    ChartTimeframe.daily => sessionMinutes,
    ChartTimeframe.weekly => sessionMinutes * 5,
  };
}

/// Open = first, high = max, low = min, close = last, volume = sum.
/// A trailing partial group is dropped so every output bar is complete.
List<Candle> aggregateCandles(List<Candle> source, int factor) {
  if (factor <= 1) return List<Candle>.of(source);
  final out = <Candle>[];
  for (var i = 0; i + factor <= source.length; i += factor) {
    var high = source[i].high;
    var low = source[i].low;
    var volume = 0.0;
    for (var j = 0; j < factor; j++) {
      final bar = source[i + j];
      if (bar.high > high) high = bar.high;
      if (bar.low < low) low = bar.low;
      volume += bar.volume;
    }
    out.add(
      Candle(
        open: source[i].open,
        high: high,
        low: low,
        close: source[i + factor - 1].close,
        volume: volume,
      ),
    );
  }
  return out;
}

List<Candle> aggregateTimeframe(
  List<Candle> source,
  ChartTimeframe timeframe, {
  int sessionMinutes = 375,
}) {
  return aggregateCandles(
    source,
    timeframeFactor(timeframe, sessionMinutes: sessionMinutes),
  );
}
