import 'package:flutter/material.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/drills/mini_candle.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class MomentumCard extends StatefulWidget {
  const new({super.key});

  @override
  State<MomentumCard> createState() => _MomentumCardState();
}

class _MomentumCardState extends State<MomentumCard> {
  static const _items = <(String kind, String tag, String detail)>[
    (
      'marubozuBull',
      'Conviction',
      'Bullish Marubozu: a long body with almost no wicks. Buyers controlled the whole session from open to close. Strong buying momentum.',
    ),
    (
      'spin',
      'Indecision',
      'Spinning Top: a small body with wicks on both sides. Price moved up and down, but closed near where it opened. Neither side won.',
    ),
    (
      'doji',
      'Indecision',
      'Doji: open and close are almost equal, so there is barely a body. A tug of war that ended in a draw. After a strong trend, it can hint that momentum is fading.',
    ),
    (
      'marubozuBear',
      'Conviction',
      'Bearish Marubozu: a long red body with almost no wicks. Sellers controlled the session from open to close. Strong selling momentum.',
    ),
  ];

  var _selected = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final item = _items[_selected];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
            border: Border.all(color: colors.borderSubtle),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: context.rlSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < _items.length; i++)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selected = i),
                      child: AnimatedContainer(
                        duration: RLMotion.respectMotion(
                          context,
                          context.rlMotion.standard,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            context.rlRadii.lg,
                          ),
                          border: Border.all(
                            color: _selected == i
                                ? colors.brandBorderStrong
                                : colors.borderSubtle.withValues(alpha: 0),
                            width: RLBorders.emphasis,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.rlSpacing.xs,
                          ),
                          child: Column(
                            children: [
                              MiniCandle(
                                open: kindCandle(_items[i].$1).open,
                                high: kindCandle(_items[i].$1).high,
                                low: kindCandle(_items[i].$1).low,
                                close: kindCandle(_items[i].$1).close,
                                width: RLLessonDims.momentumCandleWidth,
                                glow: _selected == i,
                                dim: _selected != i,
                              ),
                              Text(
                                kindName(_items[i].$1),
                                textAlign: TextAlign.center,
                                style: context.rlText.micro.copyWith(
                                  color: _selected == i
                                      ? colors.brandSoft
                                      : colors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        RlEnter(
          key: ValueKey(_selected),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: context.rlSpacing.sm),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      kindName(item.$1),
                      style: context.rlText.titleSm.copyWith(
                        color: colors.brandSoft,
                      ),
                    ),
                  ),
                  SizedBox(width: context.rlSpacing.sm),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(context.rlRadii.sm),
                      border: Border.all(color: colors.borderStrong),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.rlSpacing.xs,
                        vertical: context.rlSpacing.xxs,
                      ),
                      child: Text(
                        item.$2.toUpperCase(),
                        style: context.rlText.badge.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.rlSpacing.xs),
              Text(
                item.$3,
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: context.rlSpacing.xs),
              Text(
                'Tap each candle to compare.',
                style: context.rlText.caption.copyWith(color: colors.textMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
