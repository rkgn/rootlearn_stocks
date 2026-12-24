/// Pure-Dart synthetic market engine. Deterministic for a given seed.
library;

export 'src/aggregate.dart';
export 'src/candle.dart';
export 'src/chart_drill_series.dart';
export 'src/indicators.dart';
export 'src/params.dart';
export 'src/patterns.dart';
export 'src/prng.dart';
export 'src/simulator.dart';
export 'src/volume.dart';

/// Package identity used by the workspace smoke test.
const String marketEnginePackageName = 'market_engine';
