import 'package:flutter/material.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/drills/engulf_pair.dart';
import 'package:rootlearn_stocks/drills/mini_candle.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class ReversalCard extends StatefulWidget {
  const new({super.key});

  @override
  State<ReversalCard> createState() => _ReversalCardState();
}

class _ReversalCardState extends State<ReversalCard> {
  static const _items =
      <(String kind, String name, String detail, String confirm)>[
        (
          'hammer',
          'Hammer',
          'Appears after a fall. A small body at the top with a long lower wick: sellers pushed price down, but buyers pulled it back up by the close.',
          'Needs the next candle to close higher, ideally on rising volume, and it matters most at support.',
        ),
        (
          'star',
          'Shooting Star',
          'Appears after a rise. A small body at the bottom with a long upper wick: buyers pushed price up, but sellers slammed it back down.',
          'Needs the next candle to close lower, and it matters most at resistance.',
        ),
        (
          'engulfBull',
          'Bullish Engulfing',
          'Two candles after a fall: a small red candle followed by a larger green candle whose body completely covers the red body. Buyers overwhelmed the previous sellers.',
          'Needs follow-through: the next candles holding above, volume support, and a sensible location such as support or the end of a downtrend.',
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
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.rlSpacing.xs,
                          ),
                          child: Column(
                            children: [
                              if (_items[i].$1 == 'engulfBull')
                                EngulfPair(
                                  glow: _selected == i,
                                  dim: _selected != i,
                                )
                              else
                                MiniCandle(
                                  open: kindCandle(_items[i].$1).open,
                                  high: kindCandle(_items[i].$1).high,
                                  low: kindCandle(_items[i].$1).low,
                                  close: kindCandle(_items[i].$1).close,
                                  width: RLLessonDims.reversalCandleWidth,
                                  glow: _selected == i,
                                  dim: _selected != i,
                                ),
                              Text(
                                _items[i].$2,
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
              Text(
                item.$2,
                style: context.rlText.titleSm.copyWith(color: colors.brandSoft),
              ),
              SizedBox(height: context.rlSpacing.xxs),
              Text(
                item.$3,
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: context.rlSpacing.sm),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.brandOverlaySubtle,
                  borderRadius: BorderRadius.circular(context.rlRadii.lg),
                  border: Border.all(color: colors.brandBorder),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.rlSpacing.md,
                    vertical: context.rlSpacing.sm,
                  ),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Confirmation: ',
                          style: context.rlText.bodySm.copyWith(
                            color: colors.brandSoft,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: item.$4,
                          style: context.rlText.bodySm.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
