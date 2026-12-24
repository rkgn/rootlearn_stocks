import 'dart:math' as math;

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

/// Prototype lesson strip: candles, optional level, mark, and tap feedback.
class RlStripChart extends StatelessWidget {
  const new({
    required this.candles,
    this.markIndex,
    this.markLabel,
    this.level,
    this.levelLabel,
    this.pickedIndex,
    this.answerIndex,
    this.onPick,
    this.height = RLLessonDims.stripHeight,
    super.key,
  });

  final List<DrillCandle> candles;
  final int? markIndex;
  final String? markLabel;
  final double? level;
  final String? levelLabel;
  final int? pickedIndex;
  final int? answerIndex;
  final ValueChanged<int>? onPick;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          onTapUp: onPick == null || candles.isEmpty
              ? null
              : (details) {
                  final slot =
                      (width - RLLessonDims.stripPad * 2) / candles.length;
                  final index =
                      ((details.localPosition.dx - RLLessonDims.stripPad) /
                              slot)
                          .floor()
                          .clamp(0, candles.length - 1);
                  onPick!(index);
                },
          child: CustomPaint(
            size: Size(width, height),
            painter: _StripPainter(
              candles: candles,
              markIndex: markIndex,
              markLabel: markLabel,
              level: level,
              levelLabel: levelLabel,
              pickedIndex: pickedIndex,
              answerIndex: answerIndex,
              up: colors.marketUp,
              down: colors.marketDown,
              brand: colors.brandBright,
              brandSoft: colors.brandSoft,
              wrong: colors.feedbackWrong,
              correctFill: colors.feedbackCorrectOverlay,
              wrongFill: colors.feedbackWrongOverlay,
              markFill: colors.brandOverlaySoft,
              labelStyle: context.rlText.micro.copyWith(
                color: colors.brandSoft,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StripPainter extends CustomPainter {
  const new({
    required this.candles,
    required this.markIndex,
    required this.markLabel,
    required this.level,
    required this.levelLabel,
    required this.pickedIndex,
    required this.answerIndex,
    required this.up,
    required this.down,
    required this.brand,
    required this.brandSoft,
    required this.wrong,
    required this.correctFill,
    required this.wrongFill,
    required this.markFill,
    required this.labelStyle,
  });

  final List<DrillCandle> candles;
  final int? markIndex;
  final String? markLabel;
  final double? level;
  final String? levelLabel;
  final int? pickedIndex;
  final int? answerIndex;
  final Color up;
  final Color down;
  final Color brand;
  final Color brandSoft;
  final Color wrong;
  final Color correctFill;
  final Color wrongFill;
  final Color markFill;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty) return;
    var hi = candles.map((candle) => candle.high).reduce(math.max);
    var lo = candles.map((candle) => candle.low).reduce(math.min);
    final levelPrice = level;
    if (levelPrice != null && levelLabel != null && levelLabel!.isNotEmpty) {
      hi = math.max(hi, levelPrice);
      lo = math.min(lo, levelPrice);
    }
    final pad = (hi - lo) * 0.1;
    hi += pad == 0 ? 1 : pad;
    lo -= pad == 0 ? 1 : pad;
    double yOf(double price) =>
        RLLessonDims.stripTopPad +
        ((hi - price) / (hi - lo)) *
            (size.height - RLLessonDims.stripBottomPad);
    final slot = (size.width - RLLessonDims.stripPad * 2) / candles.length;
    final bodyWidth = slot * 0.6 < 4 ? 4.0 : slot * 0.6;

    if (levelPrice != null && levelLabel != null && levelLabel!.isNotEmpty) {
      final y = yOf(levelPrice);
      canvas.drawRect(
        Rect.fromLTWH(0, y - 5, size.width, 10),
        Paint()..color = markFill,
      );
      _dash(canvas, Offset(0, y), Offset(size.width, y), brand);
      _text(canvas, levelLabel!, Offset(6, y - 16), labelStyle);
    }

    for (var i = 0; i < candles.length; i++) {
      final candle = candles[i];
      final cx = RLLessonDims.stripPad + i * slot + slot / 2;
      final marked = markIndex == i;
      final isAnswer = answerIndex == i;
      final isPick = pickedIndex == i && !isAnswer;
      if (marked || isAnswer || isPick) {
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(cx - slot / 2, 2, slot, size.height - 4),
          const Radius.circular(4),
        );
        canvas
          ..drawRRect(
            rect,
            Paint()
              ..color = isPick
                  ? wrongFill
                  : isAnswer
                  ? correctFill
                  : markFill,
          )
          ..drawRRect(
            rect,
            Paint()
              ..color = isPick ? wrong : brand
              ..style = PaintingStyle.stroke
              ..strokeWidth = isAnswer || isPick ? 1.5 : 1,
          );
      }
      final bullish = candle.close >= candle.open;
      final color = bullish ? up : down;
      final bodyTop = yOf(math.max(candle.open, candle.close));
      final bodyBot = yOf(math.min(candle.open, candle.close));
      canvas
        ..drawLine(
          Offset(cx, yOf(candle.high)),
          Offset(cx, yOf(candle.low)),
          Paint()
            ..color = color
            ..strokeWidth = 1.4,
        )
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              cx - bodyWidth / 2,
              bodyTop,
              bodyWidth,
              math.max(1.5, bodyBot - bodyTop),
            ),
            const Radius.circular(1.5),
          ),
          Paint()..color = color,
        );
      if (marked && markLabel != null && markLabel!.isNotEmpty) {
        final painter = TextPainter(
          text: TextSpan(text: markLabel, style: labelStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        painter.paint(
          canvas,
          Offset(cx - painter.width / 2, math.max(2, yOf(candle.high) - 16)),
        );
      }
    }
  }

  void _dash(Canvas canvas, Offset start, Offset end, Color color) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.7)
      ..strokeWidth = 1;
    const dash = 5.0;
    const gap = 4.0;
    var x = start.dx;
    while (x < end.dx) {
      final next = math.min(x + dash, end.dx);
      canvas.drawLine(Offset(x, start.dy), Offset(next, start.dy), paint);
      x += dash + gap;
    }
  }

  void _text(Canvas canvas, String text, Offset offset, TextStyle style) {
    TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: TextDirection.ltr,
      )
      ..layout()
      ..paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _StripPainter oldDelegate) {
    return oldDelegate.candles != candles ||
        oldDelegate.pickedIndex != pickedIndex ||
        oldDelegate.answerIndex != answerIndex ||
        oldDelegate.markIndex != markIndex;
  }
}
