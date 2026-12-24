import 'package:market_engine/market_engine.dart';

/// Prototype lesson 1 session path. Seed 5150 matches the approved builder.
List<double> sessionPath(int seed) {
  final random = Mulberry32(seed);
  const keys = <double>[100, 103, 97, 95, 99, 104, 108, 106, 111, 109, 107];
  final points = <double>[];
  for (var i = 0; i < keys.length - 1; i++) {
    for (var j = 0; j < 6; j++) {
      final t = j / 6;
      points.add(
        keys[i] +
            (keys[i + 1] - keys[i]) * t +
            (random.nextDouble() - 0.5) * 1.2,
      );
    }
  }
  points.add(keys.last);
  return points;
}

/// Prototype MiniCandle kinds used by choice and tap-candle drills.
({double open, double high, double low, double close}) kindCandle(String kind) {
  return switch (kind) {
    'bear' => (open: 110, high: 114, low: 98, close: 100),
    'marubozuBull' => (open: 100, high: 120.5, low: 99.6, close: 120),
    'marubozuBear' => (open: 120, high: 120.4, low: 99.6, close: 100),
    'spin' => (open: 104, high: 116, low: 92, close: 106.5),
    'doji' => (open: 105, high: 116, low: 94, close: 105.4),
    'hammer' => (open: 110, high: 112.6, low: 94, close: 112),
    'star' => (open: 100, high: 118, low: 97.6, close: 98.2),
    'invHammer' => (open: 100, high: 118, low: 98.4, close: 102),
    _ => (open: 100, high: 112, low: 96, close: 110),
  };
}

String kindName(String kind) {
  return switch (kind) {
    'bear' => 'Bearish candle',
    'marubozuBull' => 'Bullish Marubozu',
    'marubozuBear' => 'Bearish Marubozu',
    'spin' => 'Spinning Top',
    'doji' => 'Doji',
    'hammer' => 'Hammer',
    'star' => 'Shooting Star',
    'invHammer' => 'Inverted Hammer',
    _ => 'Bullish candle',
  };
}
