import 'package:content_schema/content_schema.dart';
import 'package:market_engine/market_engine.dart';

class M3Strip {
  const new({
    required this.candles,
    required this.markIndex,
    required this.level,
    required this.label,
    required this.markLabel,
  });

  final List<DrillCandle> candles;
  final int markIndex;
  final double level;
  final String label;
  final String markLabel;
}

class _Bar {
  const new(this.open, this.high, this.low, this.close);

  final double open;
  final double high;
  final double low;
  final double close;

  DrillCandle get candle =>
      DrillCandle(open: open, high: high, low: low, close: close);
}

List<_Bar> _walk(
  int seed,
  List<(double drift, int count)> steps,
  double start, {
  double noise = 1.6,
}) {
  final random = Mulberry32(seed);
  final out = <_Bar>[];
  var price = start;
  for (final step in steps) {
    for (var i = 0; i < step.$2; i++) {
      final open = price;
      final close = open + step.$1 + (random.nextDouble() - 0.5) * noise * 2;
      final high = (open > close ? open : close) + random.nextDouble() * noise;
      final low = (open < close ? open : close) - random.nextDouble() * noise;
      out.add(_Bar(open, high, low, close));
      price = close;
    }
  }
  return out;
}

/// Prototype lesson 3 downtrend strip. The Hammer sits at index 6.
M3Strip downtrendStrip() {
  final base = _walk(301, const <(double, int)>[(-0.9, 6)], 112);
  final prev = base.last.close;
  final hammer = _Bar(prev - 0.2, prev + 0.4, prev - 6.5, prev + 0.3);
  final after = _walk(302, const <(double, int)>[
    (-0.7, 3),
    (0.9, 3),
  ], hammer.close);
  return M3Strip(
    candles: <DrillCandle>[
      for (final bar in <_Bar>[...base, hammer, ...after]) bar.candle,
    ],
    markIndex: base.length,
    level: 0,
    label: '',
    markLabel: 'Hammer',
  );
}

/// Prototype context strips used by lesson 4 and the mastery check.
M3Strip contextStrip(String kind) {
  if (kind == 'support') {
    final base = _walk(91, const <(double, int)>[(-1.1, 9), (0.2, 2)], 120);
    final low = base
        .sublist(base.length - 4)
        .map((bar) => bar.low)
        .reduce((a, b) => a < b ? a : b);
    final prev = base.last.close;
    final hammer = _Bar(prev - 0.3, prev + 0.6, low - 3.5, prev + 0.4);
    final after = _walk(92, const <(double, int)>[(1.2, 4)], hammer.close);
    return M3Strip(
      candles: <DrillCandle>[
        for (final bar in <_Bar>[...base, hammer, ...after]) bar.candle,
      ],
      markIndex: base.length,
      level: low - 3.8,
      label: 'Support',
      markLabel: 'Hammer',
    );
  }
  if (kind == 'middle') {
    final base = _walk(93, const <(double, int)>[(0.9, 7), (-1.0, 4)], 100);
    final prev = base.last.close;
    final hammer = _Bar(prev - 0.2, prev + 0.5, prev - 6, prev + 0.3);
    final after = _walk(94, const <(double, int)>[(-0.8, 4)], hammer.close);
    return M3Strip(
      candles: <DrillCandle>[
        for (final bar in <_Bar>[...base, hammer, ...after]) bar.candle,
      ],
      markIndex: base.length,
      level: 0,
      label: '',
      markLabel: 'Hammer',
    );
  }
  final base = _walk(95, const <(double, int)>[(1.1, 9), (-0.1, 2)], 100);
  final high = base
      .sublist(base.length - 4)
      .map((bar) => bar.high)
      .reduce((a, b) => a > b ? a : b);
  final prev = base.last.close;
  final star = _Bar(prev + 0.2, high + 3.5, prev - 0.6, prev - 0.3);
  final after = _walk(96, const <(double, int)>[(-1.1, 4)], star.close);
  return M3Strip(
    candles: <DrillCandle>[
      for (final bar in <_Bar>[...base, star, ...after]) bar.candle,
    ],
    markIndex: base.length,
    level: high + 3.8,
    label: 'Resistance',
    markLabel: 'Shooting Star',
  );
}

M3Strip? stripById(String? id) {
  return switch (id) {
    'downtrend' => downtrendStrip(),
    'support' || 'middle' || 'resistance' => contextStrip(id!),
    _ => null,
  };
}

List<DrillCandle> candlesForDrill(LessonDrill drill) {
  if (drill.candles.isNotEmpty) return drill.candles;
  return stripById(drill.strip)?.candles ?? const <DrillCandle>[];
}
