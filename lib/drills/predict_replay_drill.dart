import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:learning_engine/learning_engine.dart';
import 'package:market_engine/market_engine.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';

/// The first candle is the decision point. All later closes are hidden
/// until an answer has been recorded by the lesson runner.
class PredictReplayDrill extends StatelessWidget {
  const new({
    required this.drill,
    required this.picked,
    required this.onPick,
    this.revealed = 0,
    super.key,
  });

  final LessonDrill drill;
  final String? picked;
  final int revealed;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    const options = <(String, String)>[
      ('bullish', 'Bullish'),
      ('bearish', 'Bearish'),
      ('wait', 'Wait'),
    ];
    final candles = drill.candles;
    final future = candles.length - 1;
    final count = picked == null ? 0 : revealed.clamp(0, future);
    final done = count == future;
    final close = candles[count].close;
    final entry = candles.first.close;
    final move = (close - entry) / entry * 100;
    final colors = context.rlColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxl),
            border: Border.all(color: colors.borderSubtle),
          ),
          child: Padding(
            padding: EdgeInsets.all(context.rlSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${formatChartPrice(close, decimals: 2)}',
                      style: context.rlText.numberSm,
                    ),
                    Text(
                      done
                          ? '${move > 0 ? '+' : ''}${move.toStringAsFixed(2)}%'
                          : picked == null
                          ? 'Current close'
                          : '$count/$future candles',
                      style: context.rlText.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
                RlCandleChart(
                  drawToken: drill.id,
                  candles: [
                    for (final c in candles)
                      Candle(
                        open: c.open,
                        high: c.high,
                        low: c.low,
                        close: c.close,
                        volume: 0,
                      ),
                  ],
                  revealCount: count + 1,
                  replayHistory: 1,
                  showVolume: false,
                  height: RLLessonDims.stripDrillHeight,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.sm),
        if (picked != null && !done)
          Text(
            'Replaying the next $future sessions…',
            style: context.rlText.bodySm,
          )
        else ...[
          if (!done)
            Text(
              'Choose Wait if you expect a move of less than 1% either way.',
              style: context.rlText.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
          for (final option in options) ...[
            SizedBox(height: context.rlSpacing.sm),
            RlOptionTile(
              label: option.$2,
              state: _state(option.$1),
              onTap: picked == null ? () => onPick(option.$1) : null,
            ),
          ],
        ],
      ],
    );
  }

  RlOptionState _state(String id) {
    if (picked == null) return RlOptionState.idle;
    final grade = const DrillGrader().gradePredict(
      picked: id,
      entry: drill.candles.first.close,
      exit: drill.candles.last.close,
    );
    if (grade.correct) return RlOptionState.correct;
    if (id == picked) return RlOptionState.wrong;
    return RlOptionState.dimmed;
  }
}
