import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class TapPartDrill extends StatelessWidget {
  const new({
    required this.candle,
    required this.target,
    required this.picked,
    required this.onPick,
    super.key,
  });

  final DrillCandle candle;
  final String target;
  final String? picked;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final answered = picked != null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(context.rlRadii.xxl),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: AspectRatio(
        aspectRatio: RLLessonDims.drillViewWidth / RLLessonDims.drillViewHeight,
        child: LayoutBuilder(
          builder: (context, constraints) {
            double yOf(double price) =>
                RLLessonDims.drillTopPad +
                ((RLLessonDims.drillPriceMax - price) /
                        RLLessonDims.drillPriceSpan) *
                    (constraints.maxHeight - RLLessonDims.drillBottomPad);
            final cx = constraints.maxWidth / 2;
            final up = candle.close >= candle.open;
            final bodyTop = yOf(up ? candle.close : candle.open);
            final bodyBot = yOf(up ? candle.open : candle.close);
            return Stack(
              children: [
                RlShakeBuilder(
                  wrong: answered && picked != target,
                  builder: (dx) => CustomPaint(
                    painter: _TapPartPainter(
                      shake: dx,
                      candle: candle,
                      target: target,
                      picked: picked,
                      down: colors.marketDown,
                      up: colors.marketUp,
                      textMuted: colors.textMuted,
                      brandSoft: colors.brandSoft,
                      brandBright: colors.brandBright,
                      wrong: colors.feedbackWrong,
                      labelStyle: context.rlText.micro.copyWith(
                        fontFamily: 'JetBrains Mono',
                        color: colors.textMuted,
                      ),
                    ),
                    size: Size(constraints.maxWidth, constraints.maxHeight),
                  ),
                ),
                _zone(
                  key: const Key('drill-part-upper'),
                  part: 'upper',
                  left: cx - RLLessonDims.drillHitWidth / 2,
                  top: yOf(candle.high) - 8,
                  height: bodyTop - (yOf(candle.high) - 8),
                  answered: answered,
                ),
                _zone(
                  key: const Key('drill-part-body'),
                  part: 'body',
                  left: cx - RLLessonDims.drillHitWidth / 2,
                  top: bodyTop,
                  height: bodyBot - bodyTop,
                  answered: answered,
                ),
                _zone(
                  key: const Key('drill-part-lower'),
                  part: 'lower',
                  left: cx - RLLessonDims.drillHitWidth / 2,
                  top: bodyBot,
                  height: yOf(candle.low) + 8 - bodyBot,
                  answered: answered,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _zone({
    required Key key,
    required String part,
    required double left,
    required double top,
    required double height,
    required bool answered,
  }) {
    return Positioned(
      key: key,
      left: left,
      top: top,
      width: RLLessonDims.drillHitWidth,
      height: height < RLLessonDims.drillMinHit
          ? RLLessonDims.drillMinHit
          : height,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: answered ? null : () => onPick(part),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _TapPartPainter extends CustomPainter {
  const new({
    required this.candle,
    required this.target,
    required this.picked,
    required this.shake,
    required this.down,
    required this.up,
    required this.textMuted,
    required this.brandSoft,
    required this.brandBright,
    required this.wrong,
    required this.labelStyle,
  });

  final DrillCandle candle;
  final String target;
  final String? picked;
  final double shake;
  final Color down;
  final Color up;
  final Color textMuted;
  final Color brandSoft;
  final Color brandBright;
  final Color wrong;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    double yOf(double price) =>
        RLLessonDims.drillTopPad +
        ((RLLessonDims.drillPriceMax - price) / RLLessonDims.drillPriceSpan) *
            (size.height - RLLessonDims.drillBottomPad);
    final cx = size.width / 2;
    final bullish = candle.close >= candle.open;
    final color = bullish ? up : down;
    final bodyTop = yOf(bullish ? candle.close : candle.open);
    final bodyBot = yOf(bullish ? candle.open : candle.close);
    final answered = picked != null;

    canvas.drawLine(
      Offset(cx, yOf(candle.high)),
      Offset(cx, yOf(candle.low)),
      Paint()
        ..color = color
        ..strokeWidth = RLLessonDims.drillWickWidth
        ..strokeCap = StrokeCap.round,
    );
    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        cx - RLLessonDims.drillBodyWidth / 2,
        bodyTop,
        cx + RLLessonDims.drillBodyWidth / 2,
        bodyBot,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(body, Paint()..color = color);

    if (answered) {
      _highlight(
        canvas,
        part: target,
        cx: cx,
        high: yOf(candle.high),
        low: yOf(candle.low),
        bodyTop: bodyTop,
        bodyBot: bodyBot,
        body: body,
        color: brandSoft,
        glow: brandBright,
      );
      if (picked != target) {
        canvas
          ..save()
          ..translate(shake, 0);
        _highlight(
          canvas,
          part: picked!,
          cx: cx,
          high: yOf(candle.high),
          low: yOf(candle.low),
          bodyTop: bodyTop,
          bodyBot: bodyBot,
          body: body,
          color: wrong,
          glow: wrong,
        );
        canvas.restore();
      }
    }

    _text(
      canvas,
      'High ${candle.high.toStringAsFixed(0)}',
      Offset(cx + 52, yOf(candle.high) - 6),
      labelStyle,
    );
    _text(
      canvas,
      'Low ${candle.low.toStringAsFixed(0)}',
      Offset(cx + 52, yOf(candle.low) - 6),
      labelStyle,
    );
  }

  void _highlight(
    Canvas canvas, {
    required String part,
    required double cx,
    required double high,
    required double low,
    required double bodyTop,
    required double bodyBot,
    required RRect body,
    required Color color,
    required Color glow,
  }) {
    final glowPaint = Paint()
      ..color = glow.withValues(alpha: 0.55)
      ..strokeWidth = RLLessonDims.drillHighlightWidth + 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final stroke = Paint()
      ..color = color
      ..strokeWidth = RLLessonDims.drillHighlightWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    if (part == 'body') {
      canvas
        ..drawRRect(body.inflate(2), glowPaint)
        ..drawRRect(body.inflate(1.5), stroke);
      return;
    }
    final top = part == 'upper' ? high : bodyBot;
    final bottom = part == 'upper' ? bodyTop : low;
    canvas
      ..drawLine(Offset(cx, top), Offset(cx, bottom), glowPaint)
      ..drawLine(Offset(cx, top), Offset(cx, bottom), stroke);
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
  bool shouldRepaint(covariant _TapPartPainter oldDelegate) {
    return oldDelegate.shake != shake ||
        oldDelegate.picked != picked ||
        oldDelegate.target != target ||
        oldDelegate.candle != candle;
  }
}
