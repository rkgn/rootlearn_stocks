import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';

class SessionBuilderCard extends StatefulWidget {
  const new({
    required this.seed,
    required this.initialIndex,
    required this.onIndexChanged,
    super.key,
  });

  final int seed;
  final int initialIndex;
  final ValueChanged<int> onIndexChanged;

  @override
  State<SessionBuilderCard> createState() => _SessionBuilderCardState();
}

class _SessionBuilderCardState extends State<SessionBuilderCard> {
  late final List<double> _path = sessionPath(widget.seed);
  late int _index = widget.initialIndex.clamp(0, _path.length - 1);
  var _played = false;

  @override
  void didUpdateWidget(covariant SessionBuilderCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialIndex != oldWidget.initialIndex &&
        widget.initialIndex != _index) {
      _index = widget.initialIndex.clamp(0, _path.length - 1);
    }
  }

  void _setFromX(double localX, double width) {
    final scale = RLLessonDims.sessionViewWidth / width;
    final px = localX * scale;
    final fraction =
        ((px - RLLessonDims.sessionLeftPad) /
                (RLLessonDims.sessionPathWidth - RLLessonDims.sessionPathInset))
            .clamp(0.0, 1.0);
    final next = (fraction * (_path.length - 1)).round();
    if (_played && next == _index) return;
    setState(() {
      _index = next;
      _played = true;
    });
    widget.onIndexChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final chart = context.rlChart;
    final seen = _path.sublist(0, _index + 1);
    final open = _path.first;
    final close = _path[_index];
    final high = seen.reduce(math.max);
    final low = seen.reduce(math.min);
    final up = close >= open;
    final copy = !_played && _index == 0
        ? 'Drag the yellow dot to the right to move through the session. Watch the candle on the right build itself.'
        : _index >= _path.length - 1
        ? 'Session over. The body runs from Open to Close (${up ? 'green: closed higher' : 'red: closed lower'}). The wicks show the High and Low reached along the way.'
        : 'So far: High ${high.toStringAsFixed(1)}, Low ${low.toStringAsFixed(1)}. The wicks stretch whenever price reaches a new high or low.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
            border: Border.all(color: colors.borderSubtle),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GestureDetector(
                key: const Key('session-builder'),
                onTapDown: (details) =>
                    _setFromX(details.localPosition.dx, constraints.maxWidth),
                onHorizontalDragUpdate: (details) =>
                    _setFromX(details.localPosition.dx, constraints.maxWidth),
                child: CustomPaint(
                  painter: _SessionPainter(
                    path: _path,
                    index: _index,
                    chart: chart,
                    bg: colors.bg,
                    textMuted: colors.textMuted,
                    textSecondary: colors.textSecondary,
                    brandSoft: colors.brandSoft,
                    labelStyle: context.rlText.micro.copyWith(
                      color: colors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                    monoStyle: context.rlText.micro.copyWith(
                      fontFamily: 'JetBrains Mono',
                      fontSize: RLLessonDims.sessionLabelSize,
                      color: colors.textSecondary,
                    ),
                    hintStyle: context.rlText.micro.copyWith(
                      fontSize: RLLessonDims.sessionLabelSize,
                      fontWeight: FontWeight.w600,
                      color: colors.brandSoft,
                    ),
                  ),
                  size: Size(
                    constraints.maxWidth,
                    constraints.maxWidth *
                        RLLessonDims.sessionViewHeight /
                        RLLessonDims.sessionViewWidth,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: context.rlSpacing.sm),
        Row(
          children: [
            _OhlcTile(label: 'Open', value: open, hint: 'First price'),
            const SizedBox(width: RLLessonDims.tileGap),
            _OhlcTile(label: 'High', value: high, hint: 'Highest'),
            const SizedBox(width: RLLessonDims.tileGap),
            _OhlcTile(label: 'Low', value: low, hint: 'Lowest'),
            const SizedBox(width: RLLessonDims.tileGap),
            _OhlcTile(
              label: 'Close',
              value: close,
              hint: 'Last price',
              emphasize: true,
            ),
          ],
        ),
        SizedBox(height: context.rlSpacing.sm),
        Text(
          copy,
          style: context.rlText.bodySm.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _OhlcTile extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.hint,
    this.emphasize = false,
  });

  final String label;
  final double value;
  final String hint;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.rlColors.surfaceSubtle,
          borderRadius: BorderRadius.circular(context.rlRadii.lg),
          border: Border.all(color: context.rlColors.borderSubtle),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.rlSpacing.sm,
            vertical: context.rlSpacing.xs,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: context.rlText.micro.copyWith(
                  color: context.rlColors.textMuted,
                ),
              ),
              Text(
                value.toStringAsFixed(1),
                style: context.rlText.numberSm.copyWith(
                  color: emphasize
                      ? context.rlColors.brandSoft
                      : context.rlColors.textPrimary,
                ),
              ),
              Text(
                hint,
                style: context.rlText.micro.copyWith(
                  color: context.rlColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionPainter extends CustomPainter {
  const new({
    required this.path,
    required this.index,
    required this.chart,
    required this.bg,
    required this.textMuted,
    required this.textSecondary,
    required this.brandSoft,
    required this.labelStyle,
    required this.monoStyle,
    required this.hintStyle,
  });

  final List<double> path;
  final int index;
  final RLChartTheme chart;
  final Color bg;
  final Color textMuted;
  final Color textSecondary;
  final Color brandSoft;
  final TextStyle labelStyle;
  final TextStyle monoStyle;
  final TextStyle hintStyle;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / RLLessonDims.sessionViewWidth;
    final sy = size.height / RLLessonDims.sessionViewHeight;
    canvas.scale(sx, sy);
    double yOf(double price) =>
        RLLessonDims.sessionTopPad +
        ((RLLessonDims.sessionPriceMax - price) /
                (RLLessonDims.sessionPriceMax - RLLessonDims.sessionPriceMin)) *
            (RLLessonDims.sessionViewHeight - RLLessonDims.sessionBottomPad);
    double xOf(int i) =>
        RLLessonDims.sessionLeftPad +
        (i / (path.length - 1)) *
            (RLLessonDims.sessionPathWidth - RLLessonDims.sessionPathInset);

    _label(
      canvas,
      'ONE SESSION · PRICE OVER TIME',
      const Offset(10, 2),
      labelStyle,
    );
    final candleLabel = TextPainter(
      text: TextSpan(text: 'ITS CANDLE', style: labelStyle),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    candleLabel.paint(
      canvas,
      Offset(RLLessonDims.sessionCandleX - candleLabel.width / 2, 2),
    );
    canvas.drawLine(
      const Offset(RLLessonDims.sessionPathWidth + 8, 6),
      const Offset(
        RLLessonDims.sessionPathWidth + 8,
        RLLessonDims.sessionViewHeight - 8,
      ),
      Paint()
        ..color = textMuted.withValues(alpha: 0.35)
        ..strokeWidth = 1,
    );

    final line = Path();
    for (var i = 0; i <= index; i++) {
      final point = Offset(xOf(i), yOf(path[i]));
      if (i == 0) {
        line.moveTo(point.dx, point.dy);
      } else {
        line.lineTo(point.dx, point.dy);
      }
    }
    if (index > 0) {
      canvas.drawPath(
        line,
        Paint()
          ..color = chart.overlay.withValues(alpha: 0.45)
          ..strokeWidth = RLLessonDims.sessionLineWidth + 2
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.normal,
            RLLessonDims.sessionPathGlow,
          ),
      );
    }
    canvas.drawPath(
      line,
      Paint()
        ..color = chart.overlay
        ..strokeWidth = RLLessonDims.sessionLineWidth
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );

    final open = path.first;
    final close = path[index];
    final seen = path.sublist(0, index + 1);
    final high = seen.reduce(math.max);
    final low = seen.reduce(math.min);
    final hi = seen.indexOf(high);
    final li = seen.indexOf(low);
    canvas
      ..drawCircle(
        Offset(xOf(0), yOf(open)),
        RLLessonDims.sessionMarkerRadius,
        Paint()
          ..color = bg
          ..style = PaintingStyle.fill,
      )
      ..drawCircle(
        Offset(xOf(0), yOf(open)),
        RLLessonDims.sessionMarkerRadius,
        Paint()
          ..color = brandSoft
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    _label(
      canvas,
      'O',
      Offset(xOf(0) + 6, yOf(open) - 14),
      monoStyle.copyWith(color: brandSoft),
    );
    if (index > 0 && hi > 0) {
      canvas.drawCircle(
        Offset(xOf(hi), yOf(high)),
        3,
        Paint()..color = textSecondary,
      );
      _label(canvas, 'H', Offset(xOf(hi) - 4, yOf(high) - 16), monoStyle);
    }
    if (index > 0 && li > 0) {
      canvas.drawCircle(
        Offset(xOf(li), yOf(low)),
        3,
        Paint()..color = textSecondary,
      );
      _label(canvas, 'L', Offset(xOf(li) - 4, yOf(low) + 2), monoStyle);
    }

    final scrubX = xOf(index);
    _dash(
      canvas,
      Offset(scrubX, 16),
      Offset(scrubX, RLLessonDims.sessionViewHeight - 20),
      brandSoft.withValues(alpha: 0.7),
    );
    canvas
      ..drawCircle(
        Offset(scrubX, yOf(close)),
        RLLessonDims.sessionScrubberRadius,
        Paint()..color = chart.overlay,
      )
      ..drawCircle(
        Offset(scrubX, yOf(close)),
        RLLessonDims.sessionScrubberRadius,
        Paint()
          ..color = bg
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    final dragLabel = index > 0 ? 'drag' : 'drag me ›';
    final dragPainter = TextPainter(
      text: TextSpan(text: dragLabel, style: hintStyle),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    final dragX = (scrubX + 8).clamp(40.0, RLLessonDims.sessionPathWidth - 34);
    dragPainter.paint(
      canvas,
      Offset(
        dragX - dragPainter.width / 2,
        RLLessonDims.sessionViewHeight - 16,
      ),
    );

    final up = close >= open;
    final color = up ? chart.candleUp : chart.candleDown;
    final bodyTop = yOf(math.max(open, close));
    final bodyBot = yOf(math.min(open, close));
    canvas
      ..drawLine(
        Offset(RLLessonDims.sessionCandleX, yOf(high)),
        Offset(RLLessonDims.sessionCandleX, yOf(low)),
        Paint()
          ..color = color
          ..strokeWidth = RLLessonDims.sessionWickWidth,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            RLLessonDims.sessionCandleX - RLLessonDims.sessionBodyWidth / 2,
            bodyTop,
            RLLessonDims.sessionBodyWidth,
            math.max(RLLessonDims.sessionMinBody, bodyBot - bodyTop),
          ),
          const Radius.circular(2),
        ),
        Paint()..color = color,
      );
    var oShift = 0.0;
    var cShift = 0.0;
    final gap = (yOf(close) - yOf(open)).abs();
    if (gap < 12) {
      final push = (12 - gap) / 2 + 1;
      if (close >= open) {
        oShift = push;
        cShift = -push;
      } else {
        oShift = -push;
        cShift = push;
      }
    }
    canvas
      ..drawLine(
        Offset(RLLessonDims.sessionCandleX - 34, yOf(open)),
        Offset(RLLessonDims.sessionCandleX - 16, yOf(open)),
        Paint()
          ..color = textMuted
          ..strokeWidth = 0.8,
      )
      ..drawLine(
        Offset(RLLessonDims.sessionCandleX + 16, yOf(close)),
        Offset(RLLessonDims.sessionCandleX + 22, yOf(close)),
        Paint()
          ..color = brandSoft
          ..strokeWidth = 0.8,
      );
    final openLabel = TextPainter(
      text: TextSpan(text: 'O ${open.toStringAsFixed(1)}', style: monoStyle),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    // Prototype places these labels on the SVG baseline. Flutter paints from the top.
    const baseline = RLLessonDims.sessionLabelSize * 0.8;
    openLabel.paint(
      canvas,
      Offset(
        RLLessonDims.sessionCandleX - 37 - openLabel.width,
        yOf(open) + 3 + oShift - baseline,
      ),
    );
    _label(
      canvas,
      'C ${close.toStringAsFixed(1)}',
      Offset(
        RLLessonDims.sessionCandleX + 24,
        yOf(close) + 3 + cShift - baseline,
      ),
      monoStyle.copyWith(color: brandSoft),
    );
    final highLabel = TextPainter(
      text: TextSpan(text: 'H ${high.toStringAsFixed(1)}', style: monoStyle),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    highLabel.paint(
      canvas,
      Offset(
        RLLessonDims.sessionCandleX - highLabel.width / 2,
        yOf(high) - 5 - baseline,
      ),
    );
    final lowLabel = TextPainter(
      text: TextSpan(text: 'L ${low.toStringAsFixed(1)}', style: monoStyle),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    lowLabel.paint(
      canvas,
      Offset(
        RLLessonDims.sessionCandleX - lowLabel.width / 2,
        yOf(low) + 12 - baseline,
      ),
    );
  }

  void _label(Canvas canvas, String text, Offset offset, TextStyle style) {
    TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: ui.TextDirection.ltr,
      )
      ..layout()
      ..paint(canvas, offset);
  }

  void _dash(Canvas canvas, Offset start, Offset end, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dash = 3.0;
    const gap = 3.0;
    var y = start.dy;
    while (y < end.dy) {
      final next = math.min(y + dash, end.dy);
      canvas.drawLine(Offset(start.dx, y), Offset(start.dx, next), paint);
      y += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _SessionPainter oldDelegate) {
    return oldDelegate.index != index ||
        oldDelegate.path != path ||
        oldDelegate.hintStyle != hintStyle;
  }
}
