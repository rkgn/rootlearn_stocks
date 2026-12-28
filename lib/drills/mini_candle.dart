import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class MiniCandle extends StatelessWidget {
  const new({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    this.width = RLLessonDims.miniCandleWidth,
    this.height = RLLessonDims.miniCandleHeight,
    this.glow = false,
    this.dim = false,
    super.key,
  });

  final double open;
  final double high;
  final double low;
  final double close;
  final double width;
  final double height;
  final bool glow;
  final bool dim;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: RLMotion.respectMotion(context, context.rlMotion.standard),
      opacity: dim ? 0.45 : 1,
      child: CustomPaint(
        size: Size(width, height),
        painter: _MiniCandlePainter(
          open: open,
          high: high,
          low: low,
          close: close,
          up: context.rlColors.marketUp,
          down: context.rlColors.marketDown,
          glow: glow ? context.rlColors.brandBright : null,
        ),
      ),
    );
  }
}

class _MiniCandlePainter extends CustomPainter {
  const new({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.up,
    required this.down,
    required this.glow,
  });

  final double open;
  final double high;
  final double low;
  final double close;
  final Color up;
  final Color down;
  final Color? glow;

  @override
  void paint(Canvas canvas, Size size) {
    final hi = math.max(high, RLLessonDims.miniPriceMax);
    final lo = math.min(low, RLLessonDims.miniPriceMin);
    double yOf(double price) =>
        6 + ((hi - price) / (hi - lo)) * (size.height - 12);
    final color = close >= open ? up : down;
    final bodyTop = yOf(math.max(open, close));
    final bodyBot = yOf(math.min(open, close));
    final glowColor = glow;
    if (glowColor != null) {
      canvas.drawLine(
        Offset(size.width / 2, yOf(high)),
        Offset(size.width / 2, yOf(low)),
        Paint()
          ..color = glowColor.withValues(alpha: 0.8)
          ..strokeWidth = 6
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
    canvas
      ..drawLine(
        Offset(size.width / 2, yOf(high)),
        Offset(size.width / 2, yOf(low)),
        Paint()
          ..color = color
          ..strokeWidth = 2,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width / 2 - size.width * 0.26,
            bodyTop,
            size.width * 0.52,
            math.max(2, bodyBot - bodyTop),
          ),
          const Radius.circular(2),
        ),
        Paint()..color = color,
      );
  }

  @override
  bool shouldRepaint(covariant _MiniCandlePainter oldDelegate) {
    return oldDelegate.close != close ||
        oldDelegate.open != open ||
        oldDelegate.glow != glow;
  }
}
