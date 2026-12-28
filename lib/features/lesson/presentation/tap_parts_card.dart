import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class TapPartsCard extends StatefulWidget {
  const new({required this.candle, super.key});

  final DrillCandle candle;

  @override
  State<TapPartsCard> createState() => _TapPartsCardState();
}

class _TapPartsCardState extends State<TapPartsCard> {
  String? _part;

  @override
  Widget build(BuildContext context) {
    final candle = widget.candle;
    final colors = context.rlColors;
    final info = switch (_part) {
      'upper' => (
        'Upper wick',
        'From the top of the body to the High. Buyers pushed price up to ${candle.high.toStringAsFixed(0)}, but sellers pushed it back down before the close. A long upper wick means selling pressure near the highs.',
      ),
      'body' => (
        'Body',
        'From Open ${candle.open.toStringAsFixed(0)} to Close ${candle.close.toStringAsFixed(0)}. Green because the close is above the open: buyers won this session. A long body means strong movement in one direction.',
      ),
      'lower' => (
        'Lower wick',
        'From the bottom of the body to the Low. Sellers pushed price down to ${candle.low.toStringAsFixed(0)}, but buyers pulled it back up. A long lower wick means buying support at lower prices.',
      ),
      _ => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
            border: Border.all(color: colors.borderSubtle),
          ),
          child: AspectRatio(
            aspectRatio:
                RLLessonDims.partsViewWidth / RLLessonDims.partsViewHeight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                double yOf(double price) {
                  final h = constraints.maxHeight;
                  return RLLessonDims.partsTopPad +
                      ((RLLessonDims.partsPriceMax - price) /
                              RLLessonDims.partsPriceSpan) *
                          (h - RLLessonDims.partsBottomPad);
                }

                final cx =
                    constraints.maxWidth *
                    (RLLessonDims.partsCandleX / RLLessonDims.partsViewWidth);
                return Stack(
                  children: [
                    CustomPaint(
                      painter: _PartsPainter(
                        candle: candle,
                        selected: _part,
                        up: colors.marketUp,
                        hair: colors.borderSubtle,
                        textSecondary: colors.textSecondary,
                        brandSoft: colors.brandSoft,
                        labelStyle: context.rlText.micro.copyWith(
                          fontFamily: 'JetBrains Mono',
                          color: colors.textSecondary,
                        ),
                      ),
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                    ),
                    _zone(
                      key: const Key('tap-part-upper'),
                      left: cx - RLLessonDims.partsHitPad,
                      top: yOf(candle.high) - 8,
                      height: yOf(candle.close) - yOf(candle.high) + 8,
                      onTap: () => setState(() => _part = 'upper'),
                    ),
                    _zone(
                      key: const Key('tap-part-body'),
                      left: cx - RLLessonDims.partsHitPad,
                      top: yOf(candle.close),
                      height: yOf(candle.open) - yOf(candle.close),
                      onTap: () => setState(() => _part = 'body'),
                    ),
                    _zone(
                      key: const Key('tap-part-lower'),
                      left: cx - RLLessonDims.partsHitPad,
                      top: yOf(candle.open),
                      height: yOf(candle.low) - yOf(candle.open) + 8,
                      onTap: () => setState(() => _part = 'lower'),
                    ),
                    _partLabel(
                      context,
                      'Upper wick',
                      'upper',
                      cx,
                      (yOf(candle.high) + yOf(candle.close)) / 2,
                    ),
                    _partLabel(
                      context,
                      'Body',
                      'body',
                      cx,
                      (yOf(candle.open) + yOf(candle.close)) / 2,
                    ),
                    _partLabel(
                      context,
                      'Lower wick',
                      'lower',
                      cx,
                      (yOf(candle.open) + yOf(candle.low)) / 2,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: RLLessonDims.copyMinHeight,
          ),
          child: RlEnter(
            key: ValueKey(_part),
            child: info == null
                ? Text(
                    'Tap the body, the upper wick or the lower wick.',
                    style: context.rlText.bodySm.copyWith(
                      color: colors.textMuted,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.$1,
                        style: context.rlText.titleSm.copyWith(
                          color: colors.brandSoft,
                        ),
                      ),
                      SizedBox(height: context.rlSpacing.xxs),
                      Text(
                        info.$2,
                        style: context.rlText.bodySm.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _zone({
    required Key key,
    required double left,
    required double top,
    required double height,
    required VoidCallback onTap,
  }) {
    return Positioned(
      key: key,
      left: left,
      top: top,
      width: RLLessonDims.partsHitPad * 2,
      height: height,
      child: GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque),
    );
  }

  Widget _partLabel(
    BuildContext context,
    String label,
    String part,
    double cx,
    double y,
  ) {
    return Positioned(
      left: 0,
      top: y - 10,
      width: cx - 40,
      child: GestureDetector(
        onTap: () => setState(() => _part = part),
        child: Text(
          label,
          textAlign: TextAlign.right,
          style: context.rlText.caption.copyWith(
            color: _part == part
                ? context.rlColors.brandSoft
                : context.rlColors.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _PartsPainter extends CustomPainter {
  const new({
    required this.candle,
    required this.selected,
    required this.up,
    required this.hair,
    required this.textSecondary,
    required this.brandSoft,
    required this.labelStyle,
  });

  final DrillCandle candle;
  final String? selected;
  final Color up;
  final Color hair;
  final Color textSecondary;
  final Color brandSoft;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    double yOf(double price) =>
        RLLessonDims.partsTopPad +
        ((RLLessonDims.partsPriceMax - price) / RLLessonDims.partsPriceSpan) *
            (size.height - RLLessonDims.partsBottomPad);
    final cx =
        size.width * (RLLessonDims.partsCandleX / RLLessonDims.partsViewWidth);
    for (final entry in <(String, double)>[
      ('High', candle.high),
      ('Close', candle.close),
      ('Open', candle.open),
      ('Low', candle.low),
    ]) {
      final y = yOf(entry.$2);
      _dash(canvas, Offset(cx + 26, y), Offset(size.width - 70, y), hair);
      _text(
        canvas,
        '${entry.$1} ${entry.$2.toStringAsFixed(0)}',
        Offset(size.width - 64, y - 6),
        labelStyle,
      );
    }
    canvas
      ..drawLine(
        Offset(cx, yOf(candle.high)),
        Offset(cx, yOf(candle.low)),
        Paint()
          ..color = up
          ..strokeWidth = RLLessonDims.partsWickWidth,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(
            cx - RLLessonDims.partsBodyWidth / 2,
            yOf(candle.close),
            cx + RLLessonDims.partsBodyWidth / 2,
            yOf(candle.open),
          ),
          const Radius.circular(3),
        ),
        Paint()..color = up,
      );
    if (selected == 'upper') {
      canvas.drawLine(
        Offset(cx, yOf(candle.high)),
        Offset(cx, yOf(candle.close)),
        Paint()
          ..color = brandSoft
          ..strokeWidth = 4,
      );
    }
    if (selected == 'lower') {
      canvas.drawLine(
        Offset(cx, yOf(candle.open)),
        Offset(cx, yOf(candle.low)),
        Paint()
          ..color = brandSoft
          ..strokeWidth = 4,
      );
    }
  }

  void _dash(Canvas canvas, Offset start, Offset end, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    var x = start.dx;
    while (x < end.dx) {
      canvas.drawLine(Offset(x, start.dy), Offset(x + 2, start.dy), paint);
      x += 6;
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
  bool shouldRepaint(covariant _PartsPainter oldDelegate) {
    return oldDelegate.selected != selected;
  }
}
