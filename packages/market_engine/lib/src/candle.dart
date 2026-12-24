import 'package:meta/meta.dart';

/// One OHLCV bar. Prices are in rupees; volume is in shares.
@immutable
class Candle {
  const new({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
  });

  final double open;
  final double high;
  final double low;
  final double close;
  final double volume;

  bool get isUp => close >= open;

  double get body => (close - open).abs();

  double get range => high - low;

  /// High covers the body, low covers the body, and price stays positive.
  bool get isValid =>
      high >= open &&
      high >= close &&
      low <= open &&
      low <= close &&
      low > 0 &&
      volume >= 0 &&
      open.isFinite &&
      high.isFinite &&
      low.isFinite &&
      close.isFinite &&
      volume.isFinite;

  Candle copyWith({
    double? open,
    double? high,
    double? low,
    double? close,
    double? volume,
  }) {
    return Candle(
      open: open ?? this.open,
      high: high ?? this.high,
      low: low ?? this.low,
      close: close ?? this.close,
      volume: volume ?? this.volume,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Candle &&
        other.open == open &&
        other.high == high &&
        other.low == low &&
        other.close == close &&
        other.volume == volume;
  }

  @override
  int get hashCode => Object.hash(open, high, low, close, volume);
}

/// Linear blend used by the chart morph. Volume blends with price.
Candle lerpCandle(Candle from, Candle to, double t) {
  double mix(double a, double b) => a + (b - a) * t;
  return Candle(
    open: mix(from.open, to.open),
    high: mix(from.high, to.high),
    low: mix(from.low, to.low),
    close: mix(from.close, to.close),
    volume: mix(from.volume, to.volume),
  );
}
