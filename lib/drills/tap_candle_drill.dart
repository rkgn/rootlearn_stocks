import 'package:flutter/material.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/drills/mini_candle.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class TapCandleDrill extends StatelessWidget {
  const new({
    required this.options,
    required this.correctIndex,
    required this.pickedIndex,
    required this.onPick,
    super.key,
  });

  final List<String> options;
  final int correctIndex;
  final int? pickedIndex;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final answered = pickedIndex != null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.rlColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(context.rlRadii.xxl),
        border: Border.all(color: context.rlColors.borderSubtle),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.rlSpacing.xs,
          vertical: context.rlSpacing.sm,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (var i = 0; i < options.length; i++)
              Flexible(
                child: _CandleChoice(
                  kind: options[i],
                  index: i,
                  answered: answered,
                  correct: answered && i == correctIndex,
                  wrong: answered && pickedIndex == i && i != correctIndex,
                  onPick: () => onPick(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CandleChoice extends StatelessWidget {
  const new({
    required this.kind,
    required this.index,
    required this.answered,
    required this.correct,
    required this.wrong,
    required this.onPick,
  });

  final String kind;
  final int index;
  final bool answered;
  final bool correct;
  final bool wrong;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final candle = kindCandle(kind);
    return GestureDetector(
      onTap: answered ? null : onPick,
      child: RlShakeBuilder(
        wrong: wrong,
        builder: (dx) => Transform.translate(
          offset: Offset(dx, 0),
          child: AnimatedContainer(
            duration: RLMotion.respectMotion(
              context,
              context.rlMotion.standard,
            ),
            decoration: BoxDecoration(
              color: correct
                  ? context.rlColors.feedbackCorrectOverlay
                  : wrong
                  ? context.rlColors.feedbackWrongOverlay
                  : null,
              borderRadius: BorderRadius.circular(context.rlRadii.xl),
              border: Border.all(
                color: correct
                    ? context.rlColors.brandBright
                    : wrong
                    ? context.rlColors.feedbackWrong
                    : context.rlColors.borderSubtle.withValues(alpha: 0),
                width: RLBorders.emphasis,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.rlSpacing.sm,
                vertical: context.rlSpacing.xs,
              ),
              child: Column(
                children: [
                  MiniCandle(
                    open: candle.open,
                    high: candle.high,
                    low: candle.low,
                    close: candle.close,
                  ),
                  Text(
                    '${String.fromCharCode(65 + index)}${correct ? ' ✓' : ''}',
                    style: context.rlText.micro.copyWith(
                      color: correct
                          ? context.rlColors.brandSoft
                          : context.rlColors.textMuted,
                    ),
                  ),
                  if (answered)
                    Text(
                      kindName(kind),
                      textAlign: TextAlign.center,
                      style: context.rlText.micro.copyWith(
                        color: context.rlColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
