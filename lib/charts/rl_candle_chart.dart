import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:market_engine/market_engine.dart';

import 'package:rootlearn_stocks/charts/chart_format.dart';
import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlChartLevel {
  const new({required this.price, required this.label, this.color});

  final double price;
  final String label;
  final Color? color;
}

/// Native candlestick chart. Draw-in and morph follow the prototype timings.
class RlCandleChart extends StatefulWidget {
  const new({
    required this.candles,
    this.previousCandles,
    this.morphToken,
    this.drawToken,
    this.showVolume = true,
    this.showEma = false,
    this.showRsi = false,
    this.showMacd = false,
    this.indicatorHistory = const <Candle>[],
    this.levels = const <RlChartLevel>[],
    this.showLast = false,
    this.revealCount,
    this.replayHistory,
    this.highlightFrom,
    this.height = RLChartDims.prototypeChartHeight,
    this.panZoom = false,
    this.handlePrice,
    this.handleLabel = 'SL',
    this.onHandleChanged,
    this.priceDecimals = 0,
    super.key,
  });

  final List<Candle> candles;
  final List<Candle>? previousCandles;
  final Object? morphToken;
  final Object? drawToken;
  final bool showVolume;
  final bool showEma;
  final bool showRsi;
  final bool showMacd;

  /// Earlier candles used only to warm up EMA, RSI and MACD.
  final List<Candle> indicatorHistory;
  final List<RlChartLevel> levels;
  final bool showLast;
  final int? revealCount;
  final int? replayHistory;
  final int? highlightFrom;
  final double height;
  final bool panZoom;
  final double? handlePrice;
  final String handleLabel;
  final ValueChanged<double>? onHandleChanged;
  final int priceDecimals;

  @override
  State<RlCandleChart> createState() => _RlCandleChartState();
}

class _RlCandleChartState extends State<RlCandleChart>
    with TickerProviderStateMixin {
  late final AnimationController _draw;
  late final AnimationController _morph;
  int _windowStart = 0;
  int _windowCount = 0;
  double _scaleStartCount = 0;
  double _rangePad = 0;

  @override
  void initState() {
    super.initState();
    _draw = AnimationController(vsync: this);
    _morph = AnimationController(vsync: this, value: 1);
    _windowCount = widget.candles.length;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motion = context.rlMotion;
    _draw.duration = motion.chartDraw;
    _morph.duration = motion.chartMorph;
    if (RLMotion.reduced(context)) {
      _draw.value = 1;
      _morph.value = 1;
    } else if (_draw.value == 0 && !_draw.isAnimating) {
      _draw.forward();
    }
  }

  @override
  void didUpdateWidget(covariant RlCandleChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.drawToken != widget.drawToken) {
      if (RLMotion.reduced(context)) {
        _draw.value = 1;
      } else {
        _draw.forward(from: 0);
      }
    }
    // A quick prediction must not race the chart's initial draw-in.
    if (widget.revealCount != oldWidget.revealCount &&
        widget.revealCount != null) {
      _draw.value = 1;
    }
    if (oldWidget.morphToken != widget.morphToken &&
        widget.previousCandles != null) {
      if (RLMotion.reduced(context)) {
        _morph.value = 1;
      } else {
        _morph.forward(from: 0);
      }
    }
    if (oldWidget.candles.length != widget.candles.length || !widget.panZoom) {
      _windowStart = 0;
      _windowCount = widget.candles.length;
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    _morph.dispose();
    super.dispose();
  }

  List<Candle> get _visible {
    if (!widget.panZoom || widget.candles.isEmpty) return widget.candles;
    final count = _windowCount.clamp(8, widget.candles.length);
    final start = _windowStart.clamp(0, widget.candles.length - count);
    return widget.candles.sublist(start, start + count);
  }

  void _onScaleStart(ScaleStartDetails details) {
    _scaleStartCount = _windowCount.toDouble();
  }

  void _onScaleUpdate(ScaleUpdateDetails details, double width) {
    if (!widget.panZoom || widget.candles.isEmpty) return;
    setState(() {
      if (details.pointerCount >= 2) {
        final next = (_scaleStartCount / details.scale).round();
        _windowCount = next.clamp(8, widget.candles.length);
      } else {
        final slot = width / math.max(1, _windowCount);
        final shift = (-details.focalPointDelta.dx / slot).round();
        _windowStart += shift;
      }
      final count = _windowCount.clamp(8, widget.candles.length);
      _windowStart = _windowStart.clamp(0, widget.candles.length - count);
      _windowCount = count;
    });
  }

  void _dragHandle(double localY, double height) {
    final callback = widget.onHandleChanged;
    if (callback == null) return;
    final layout = _ChartLayout.measure(
      height: height,
      showVolume: widget.showVolume,
      showRsi: widget.showRsi,
      showMacd: widget.showMacd,
    );
    final candles = _visible;
    if (candles.isEmpty) return;
    var hi = candles.map((c) => c.high).reduce(math.max);
    var lo = candles.map((c) => c.low).reduce(math.min);
    final handle = widget.handlePrice;
    if (handle != null) {
      hi = math.max(hi, handle);
      lo = math.min(lo, handle);
    }
    final pad = (hi - lo) * RLChartDims.prototypePricePadRatio;
    hi += pad + _rangePad;
    lo -= pad + _rangePad;
    final span = layout.priceBottom - layout.priceTop;
    if (span <= 0) return;
    final price = hi - ((localY - layout.priceTop) / span) * (hi - lo);
    final edge = (hi - lo) * 0.04;
    if (price > hi - edge || price < lo + edge) {
      _rangePad += (hi - lo) * 0.08;
    }
    callback(price);
  }

  @override
  Widget build(BuildContext context) {
    final chart = context.rlChart;
    final colors = context.rlColors;
    final visible = _visible;
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final chartBody = AnimatedBuilder(
            animation: Listenable.merge(<Listenable>[_draw, _morph]),
            builder: (context, _) {
              return CustomPaint(
                painter: _CandlePainter(
                  candles: visible,
                  previous: widget.previousCandles,
                  draw: _draw.value,
                  morph: widget.previousCandles == null
                      ? 1
                      : RLMotion.easeBar(_morph.value),
                  theme: chart,
                  badgeFill: colors.brand,
                  badgeText: colors.textOnBrand,
                  highlight: chart.overlay,
                  showVolume: widget.showVolume,
                  showEma: widget.showEma,
                  showRsi: widget.showRsi,
                  showMacd: widget.showMacd,
                  indicatorHistory: widget.indicatorHistory,
                  levels: widget.levels,
                  showLast: widget.showLast,
                  revealCount: widget.revealCount,
                  replayHistory: widget.replayHistory,
                  highlightFrom: widget.highlightFrom,
                  handlePrice: widget.handlePrice,
                  handleLabel: widget.handleLabel,
                  rangePad: _rangePad,
                  priceDecimals: widget.priceDecimals,
                  axisStyle: context.rlText.micro.copyWith(
                    color: chart.axisText,
                    fontSize: RLChartDims.axisLabelSize,
                  ),
                  badgeStyle: context.rlText.micro.copyWith(
                    color: colors.textOnBrand,
                    fontWeight: FontWeight.w600,
                  ),
                  labelStyle: context.rlText.caption.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                size: Size(constraints.maxWidth, widget.height),
              );
            },
          );

          Widget interactive = chartBody;
          if (widget.panZoom) {
            interactive = GestureDetector(
              onScaleStart: _onScaleStart,
              onScaleUpdate: (details) =>
                  _onScaleUpdate(details, constraints.maxWidth),
              child: interactive,
            );
          }
          if (widget.onHandleChanged != null) {
            interactive = GestureDetector(
              behavior: HitTestBehavior.opaque,
              onVerticalDragUpdate: (details) =>
                  _dragHandle(details.localPosition.dy, widget.height),
              child: interactive,
            );
          }
          return RepaintBoundary(child: interactive);
        },
      ),
    );
  }
}

class _ChartLayout {
  const new({
    required this.priceTop,
    required this.priceBottom,
    required this.volumeTop,
    required this.rsiTop,
    required this.macdTop,
    required this.height,
  });

  factory measure({
    required double height,
    required bool showVolume,
    required bool showRsi,
    required bool showMacd,
  }) {
    final volume = showVolume ? RLChartDims.prototypeVolumePaneHeight : 0.0;
    final rsi = showRsi ? RLChartDims.indicatorPaneHeight : 0.0;
    final macd = showMacd ? RLChartDims.indicatorPaneHeight : 0.0;
    final priceBottom =
        height - volume - rsi - macd - RLChartDims.prototypeBottomGap;
    return _ChartLayout(
      priceTop: RLChartDims.prototypeTopPad,
      priceBottom: priceBottom,
      volumeTop: priceBottom + RLChartDims.prototypeBottomGap,
      rsiTop: height - macd - rsi,
      macdTop: height - macd,
      height: height,
    );
  }

  final double priceTop;
  final double priceBottom;
  final double volumeTop;
  final double rsiTop;
  final double macdTop;
  final double height;
}

class _CandlePainter extends CustomPainter {
  new({
    required this.candles,
    required this.previous,
    required this.draw,
    required this.morph,
    required this.theme,
    required this.badgeFill,
    required this.badgeText,
    required this.highlight,
    required this.showVolume,
    required this.showEma,
    required this.showRsi,
    required this.showMacd,
    required this.indicatorHistory,
    required this.levels,
    required this.showLast,
    required this.revealCount,
    required this.replayHistory,
    required this.highlightFrom,
    required this.handlePrice,
    required this.handleLabel,
    required this.rangePad,
    required this.priceDecimals,
    required this.axisStyle,
    required this.badgeStyle,
    required this.labelStyle,
  });

  final List<Candle> candles;
  final List<Candle>? previous;
  final double draw;
  final double morph;
  final RLChartTheme theme;
  final Color badgeFill;
  final Color badgeText;
  final Color highlight;
  final bool showVolume;
  final bool showEma;
  final bool showRsi;
  final bool showMacd;
  final List<Candle> indicatorHistory;
  final List<RlChartLevel> levels;
  final bool showLast;
  final int? revealCount;
  final int? replayHistory;
  final int? highlightFrom;
  final double? handlePrice;
  final String handleLabel;
  final double rangePad;
  final int priceDecimals;
  final TextStyle axisStyle;
  final TextStyle badgeStyle;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty || size.width <= 0 || size.height <= 0) return;
    final layout = _ChartLayout.measure(
      height: size.height,
      showVolume: showVolume,
      showRsi: showRsi,
      showMacd: showMacd,
    );
    final shown = _morphed();
    final visibleCount = (revealCount ?? shown.length).clamp(0, shown.length);
    var hi = -double.infinity;
    var lo = double.infinity;
    var vmax = 0.0;
    // A hidden outcome cannot set the price or volume scale. Keep symmetric
    // headroom while reserving the horizontal slots of the unrevealed bars.
    if (visibleCount == 0) return;
    for (var i = 0; i < visibleCount; i++) {
      final candle = shown[i];
      hi = math.max(hi, candle.high);
      lo = math.min(lo, candle.low);
      vmax = math.max(vmax, candle.volume);
      if (i + 1 == replayHistory) {
        // Reserve room in either direction at the decision close. An
        // unusually large move can still expand the scale once revealed.
        final radius =
            (hi - lo) *
            (i == 0
                ? RLChartDims.singleBarReplayRadius
                : RLChartDims.replayRadius);
        hi = math.max(hi, candle.close + radius);
        lo = math.min(lo, candle.close - radius);
      }
    }
    for (final level in levels) {
      hi = math.max(hi, level.price);
      lo = math.min(lo, level.price);
    }
    final handle = handlePrice;
    if (handle != null) {
      hi = math.max(hi, handle);
      lo = math.min(lo, handle);
    }
    final pad = ((hi - lo) * RLChartDims.prototypePricePadRatio) + rangePad;
    final safePad = pad == 0 ? 1.0 : pad;
    hi += safePad;
    lo -= safePad;

    double yOf(double price) {
      final span = layout.priceBottom - layout.priceTop;
      return layout.priceTop + ((hi - price) / (hi - lo)) * span;
    }

    const padRight = RLChartDims.prototypePadRight;
    final plotWidth = size.width - padRight;
    final slot = plotWidth / shown.length;
    final bodyWidth = math.max(
      RLChartDims.prototypeBodyMinWidth,
      slot * RLChartDims.candleBodyWidthRatio,
    );

    final gridPaint = Paint()
      ..color = theme.grid
      ..strokeWidth = RLChartDims.gridStroke;
    for (final fraction in RLChartDims.prototypeGridFractions) {
      final price = lo + (hi - lo) * fraction;
      final y = yOf(price);
      _dash(
        canvas,
        Offset(0, y),
        Offset(plotWidth + 4, y),
        gridPaint,
        RLChartDims.prototypeGridDash,
        RLChartDims.prototypeGridGap,
      );
      final hide =
          showLast &&
          visibleCount > 0 &&
          (y - yOf(shown[visibleCount - 1].close)).abs() < 22;
      if (!hide) {
        _text(
          canvas,
          formatChartPrice(price, decimals: priceDecimals),
          Offset(plotWidth + 8, y - 6),
          axisStyle,
        );
      }
    }

    final from = highlightFrom;
    if (from != null && from < shown.length) {
      canvas.drawRect(
        Rect.fromLTWH(from * slot, 0, plotWidth - from * slot, size.height),
        Paint()..color = theme.selection,
      );
    }

    final indicatorSeries = <Candle>[...indicatorHistory, ...shown];
    List<T> tail<T>(List<T> values) {
      if (values.length <= shown.length) return values;
      return values.sublist(values.length - shown.length);
    }

    if (showEma) {
      _polyline(
        canvas,
        tail(ema(indicatorSeries, 20)),
        yOf,
        slot,
        Paint()
          ..color = theme.ma
          ..strokeWidth = RLChartDims.wickWidth
          ..style = PaintingStyle.stroke,
        visibleCount,
      );
    }

    for (var i = 0; i < visibleCount; i++) {
      final candle = shown[i];
      final eased = RLMotion.barProgress(
        draw,
        i,
        shown.length,
        RLChartDims.revealLead,
      );
      if (eased <= 0) continue;
      final cx = i * slot + slot / 2;
      final up = candle.close >= candle.open;
      final color = up ? theme.candleUp : theme.candleDown;
      final bodyTop = yOf(math.max(candle.open, candle.close));
      final bodyBot = yOf(math.min(candle.open, candle.close));
      final bodyHeight = math.max(
        RLChartDims.prototypeMinBodyHeight,
        bodyBot - bodyTop,
      );
      final mid = (bodyTop + bodyBot) / 2;
      final wickPaint = Paint()
        ..color = (up ? theme.wickUp : theme.wickDown).withValues(alpha: eased)
        ..strokeWidth = RLChartDims.prototypeWickWidth;
      canvas.drawLine(
        Offset(cx, mid - (mid - yOf(candle.high)) * eased),
        Offset(cx, mid + (yOf(candle.low) - mid) * eased),
        wickPaint,
      );
      final bodyRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, mid),
          width: bodyWidth,
          height: bodyHeight * eased,
        ),
        const Radius.circular(1.2),
      );
      canvas.drawRRect(
        bodyRect,
        Paint()..color = color.withValues(alpha: eased),
      );
      final newest = revealCount != null && i == visibleCount - 1;
      if (newest) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(cx, mid),
              width: bodyWidth + 4,
              height: bodyHeight * eased + 4,
            ),
            const Radius.circular(2),
          ),
          Paint()
            ..color = highlight.withValues(alpha: 0.8 * eased)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1,
        );
      }
      if (showVolume && vmax > 0) {
        final volumeHeight =
            (candle.volume / vmax) *
            (RLChartDims.prototypeVolumePaneHeight -
                RLChartDims.prototypeVolumeInset) *
            eased;
        final volumeColor = up ? theme.volumeUp : theme.volumeDown;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              cx - bodyWidth / 2,
              size.height -
                  (showRsi ? RLChartDims.indicatorPaneHeight : 0) -
                  (showMacd ? RLChartDims.indicatorPaneHeight : 0) -
                  2 -
                  volumeHeight,
              bodyWidth,
              volumeHeight,
            ),
            const Radius.circular(1),
          ),
          Paint()..color = volumeColor.withValues(alpha: volumeColor.a * eased),
        );
      }
    }

    for (final level in levels) {
      final y = yOf(level.price);
      final color = level.color ?? theme.level;
      final paint = Paint()
        ..color = color.withValues(alpha: draw)
        ..strokeWidth = 1.2;
      _dash(
        canvas,
        Offset(0, y),
        Offset(plotWidth + 4, y),
        paint,
        RLChartDims.prototypeLevelDash,
        RLChartDims.prototypeLevelGap,
      );
      final labelWidth = level.label.length * 5.6 + 10;
      final labelRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(plotWidth - labelWidth - 4, y - 16, labelWidth, 14),
        const Radius.circular(4),
      );
      canvas
        ..drawRRect(
          labelRect,
          Paint()..color = theme.background.withValues(alpha: draw),
        )
        ..drawRRect(
          labelRect,
          Paint()
            ..color = color.withValues(alpha: 0.5 * draw)
            ..style = PaintingStyle.stroke,
        );
      _text(
        canvas,
        level.label,
        Offset(plotWidth - labelWidth + 1, y - 15),
        labelStyle.copyWith(color: color.withValues(alpha: draw)),
      );
    }

    if (showLast && visibleCount > 0) {
      final last = shown[visibleCount - 1].close;
      final y = yOf(last);
      _dash(
        canvas,
        Offset(0, y),
        Offset(plotWidth + 4, y),
        Paint()
          ..color = theme.overlay.withValues(alpha: 0.7)
          ..strokeWidth = 0.8,
        RLChartDims.prototypeLastDash,
        RLChartDims.prototypeLastGap,
      );
      final badge = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          plotWidth + 4,
          y - RLChartDims.prototypeBadgeHeight / 2,
          padRight - 6,
          RLChartDims.prototypeBadgeHeight,
        ),
        const Radius.circular(4),
      );
      canvas.drawRRect(badge, Paint()..color = badgeFill);
      _text(
        canvas,
        formatChartPrice(last, decimals: priceDecimals),
        Offset(plotWidth + 7, y - 6),
        badgeStyle.copyWith(color: badgeText),
      );
    }

    if (handle != null) {
      final y = yOf(handle).clamp(layout.priceTop, layout.priceBottom);
      canvas.drawLine(
        Offset(0, y),
        Offset(plotWidth + 2, y),
        Paint()
          ..color = theme.stopLine
          ..strokeWidth = 1.3,
      );
      final handleCenter = Offset(26, y);
      canvas
        ..drawCircle(
          handleCenter,
          RLChartDims.prototypeHandleRadius,
          Paint()..color = theme.background,
        )
        ..drawCircle(
          handleCenter,
          RLChartDims.prototypeHandleRadius,
          Paint()
            ..color = theme.level
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      final chevron = Paint()
        ..color = theme.level
        ..strokeWidth = 1.6
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas
        ..drawPath(
          Path()
            ..moveTo(21, y - 2)
            ..lineTo(26, y - 6)
            ..lineTo(31, y - 2),
          chevron,
        )
        ..drawPath(
          Path()
            ..moveTo(21, y + 2)
            ..lineTo(26, y + 6)
            ..lineTo(31, y + 2),
          chevron,
        );
      final badgeTextValue = handleLabel;
      final badgePainter = TextPainter(
        text: TextSpan(text: badgeTextValue, style: badgeStyle),
        textDirection: ui.TextDirection.ltr,
      )..layout();
      final badgeWidth = badgePainter.width + 10;
      final badge = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width - badgeWidth - 2,
          y - RLChartDims.prototypeBadgeHeight / 2,
          badgeWidth,
          RLChartDims.prototypeBadgeHeight,
        ),
        const Radius.circular(4),
      );
      canvas.drawRRect(badge, Paint()..color = theme.overlay);
      badgePainter.paint(canvas, Offset(size.width - badgeWidth + 3, y - 6));
    }

    if (showRsi) {
      _text(canvas, 'RSI', Offset(4, layout.rsiTop + 2), axisStyle);
      _guide(
        canvas,
        layout.rsiTop,
        RLChartDims.indicatorPaneHeight,
        30,
        0,
        100,
        '30',
      );
      _guide(
        canvas,
        layout.rsiTop,
        RLChartDims.indicatorPaneHeight,
        70,
        0,
        100,
        '70',
      );
      _paneLine(
        canvas,
        tail(rsi(indicatorSeries)),
        layout.rsiTop,
        RLChartDims.indicatorPaneHeight,
        slot,
        visibleCount,
        0,
        100,
      );
    }
    if (showMacd) {
      _text(canvas, 'MACD', Offset(4, layout.macdTop + 2), axisStyle);
      _macdPane(
        canvas,
        tail(macd(indicatorSeries)),
        layout.macdTop,
        RLChartDims.indicatorPaneHeight,
        slot,
        visibleCount,
        bodyWidth,
      );
    }
  }

  List<Candle> _morphed() {
    final from = previous;
    if (from == null || from.isEmpty || morph >= 1) return candles;
    return List<Candle>.generate(candles.length, (i) {
      final sourceIndex = candles.length == 1
          ? 0
          : ((i * (from.length - 1)) / (candles.length - 1)).round();
      final source = from[sourceIndex.clamp(0, from.length - 1)];
      return lerpCandle(source, candles[i], morph);
    });
  }

  void _polyline(
    Canvas canvas,
    List<double?> values,
    double Function(double price) yOf,
    double slot,
    Paint paint,
    int visibleCount,
  ) {
    final path = Path();
    var started = false;
    for (var i = 0; i < visibleCount && i < values.length; i++) {
      final value = values[i];
      if (value == null) continue;
      final point = Offset(i * slot + slot / 2, yOf(value));
      if (!started) {
        path.moveTo(point.dx, point.dy);
        started = true;
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(path, paint);
  }

  void _paneLine(
    Canvas canvas,
    List<double?> values,
    double top,
    double height,
    double slot,
    int visibleCount,
    double min,
    double max,
  ) {
    canvas.drawLine(
      Offset(0, top),
      Offset(10000, top),
      Paint()
        ..color = theme.grid
        ..strokeWidth = RLChartDims.gridStroke,
    );
    final path = Path();
    var started = false;
    for (var i = 0; i < visibleCount && i < values.length; i++) {
      final value = values[i];
      if (value == null) continue;
      final y = top + height - ((value - min) / (max - min)) * (height - 6) - 3;
      final point = Offset(i * slot + slot / 2, y);
      if (!started) {
        path.moveTo(point.dx, point.dy);
        started = true;
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = theme.ma
        ..strokeWidth = RLChartDims.prototypeWickWidth
        ..style = PaintingStyle.stroke,
    );
  }

  void _macdPane(
    Canvas canvas,
    List<MacdPoint> points,
    double top,
    double height,
    double slot,
    int visibleCount,
    double bodyWidth,
  ) {
    var peak = 0.0;
    for (var i = 0; i < visibleCount && i < points.length; i++) {
      final hist = points[i].histogram;
      if (hist != null) peak = math.max(peak, hist.abs());
      final line = points[i].macd;
      if (line != null) peak = math.max(peak, line.abs());
    }
    if (peak == 0) peak = 1;
    final mid = top + height / 2;
    canvas.drawLine(
      Offset(0, top),
      Offset(10000, top),
      Paint()
        ..color = theme.grid
        ..strokeWidth = RLChartDims.gridStroke,
    );
    _dash(
      canvas,
      Offset(0, mid),
      Offset(10000, mid),
      Paint()
        ..color = theme.axisText
        ..strokeWidth = RLChartDims.gridStroke,
      RLChartDims.prototypeGridDash,
      RLChartDims.prototypeGridGap,
    );
    _text(canvas, '0', Offset(4, mid - 12), axisStyle);
    for (var i = 0; i < visibleCount && i < points.length; i++) {
      final hist = points[i].histogram;
      if (hist == null) continue;
      final barHeight = (hist.abs() / peak) * (height / 2 - 4);
      final up = hist >= 0;
      canvas.drawRect(
        Rect.fromLTWH(
          i * slot + slot / 2 - bodyWidth / 2,
          up ? mid - barHeight : mid,
          bodyWidth,
          barHeight,
        ),
        Paint()..color = up ? theme.volumeUp : theme.volumeDown,
      );
    }
    final path = Path();
    var started = false;
    for (var i = 0; i < visibleCount && i < points.length; i++) {
      final line = points[i].macd;
      if (line == null) continue;
      final y = mid - (line / peak) * (height / 2 - 4);
      final point = Offset(i * slot + slot / 2, y);
      if (!started) {
        path.moveTo(point.dx, point.dy);
        started = true;
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = theme.ma
        ..strokeWidth = RLChartDims.prototypeWickWidth
        ..style = PaintingStyle.stroke,
    );
  }

  void _guide(
    Canvas canvas,
    double top,
    double height,
    double value,
    double min,
    double max,
    String label,
  ) {
    final y = top + height - ((value - min) / (max - min)) * (height - 6) - 3;
    _dash(
      canvas,
      Offset(0, y),
      Offset(10000, y),
      Paint()
        ..color = theme.axisText
        ..strokeWidth = RLChartDims.gridStroke,
      RLChartDims.prototypeGridDash,
      RLChartDims.prototypeGridGap,
    );
    _text(canvas, label, Offset(28, y - 6), axisStyle);
  }

  void _dash(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint,
    double dash,
    double gap,
  ) {
    final delta = end - start;
    final length = delta.distance;
    if (length == 0) return;
    final direction = delta / length;
    var drawn = 0.0;
    while (drawn < length) {
      final next = math.min(drawn + dash, length);
      canvas.drawLine(
        start + direction * drawn,
        start + direction * next,
        paint,
      );
      drawn = next + gap;
    }
  }

  void _text(Canvas canvas, String text, Offset offset, TextStyle style) {
    TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: ui.TextDirection.ltr,
      )
      ..layout()
      ..paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _CandlePainter oldDelegate) {
    return oldDelegate.draw != draw ||
        oldDelegate.morph != morph ||
        oldDelegate.candles != candles ||
        oldDelegate.revealCount != revealCount ||
        oldDelegate.replayHistory != replayHistory ||
        oldDelegate.levels != levels ||
        oldDelegate.showVolume != showVolume ||
        oldDelegate.showLast != showLast ||
        oldDelegate.highlightFrom != highlightFrom ||
        oldDelegate.handlePrice != handlePrice ||
        oldDelegate.handleLabel != handleLabel ||
        oldDelegate.rangePad != rangePad ||
        oldDelegate.showEma != showEma ||
        oldDelegate.showRsi != showRsi ||
        oldDelegate.showMacd != showMacd ||
        oldDelegate.indicatorHistory != indicatorHistory;
  }
}
