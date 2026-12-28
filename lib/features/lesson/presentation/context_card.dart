import 'package:flutter/material.dart';
import 'package:rootlearn_stocks/charts/rl_strip_chart.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/domain/m3_series.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';

class ContextCard extends StatefulWidget {
  const new({super.key});

  @override
  State<ContextCard> createState() => _ContextCardState();
}

class _ContextCardState extends State<ContextCard> {
  static const _items = <(String id, String tab, String detail)>[
    (
      'support',
      'At support',
      'The same Hammer shape, but here it forms right at a support level after a fall, and the next candles close higher. Location and follow-through confirm it.',
    ),
    (
      'middle',
      'Mid-range',
      'An identical Hammer in the middle of a range, with no level nearby. The next candles keep falling. Without location, the shape alone meant little.',
    ),
    (
      'resistance',
      'At resistance',
      'A Shooting Star right at resistance after a rise, followed by lower closes. Again, the level and the follow-through give the candle its meaning.',
    ),
  ];

  var _selected = 0;
  var _showAfter = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final item = _items[_selected];
    final strip = contextStrip(item.$1);
    final shown = _showAfter
        ? strip.candles
        : strip.candles.sublist(0, strip.markIndex + 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < _items.length; i++) ...[
              if (i > 0) SizedBox(width: context.rlSpacing.xs),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selected = i;
                    _showAfter = false;
                  }),
                  child: AnimatedContainer(
                    duration: RLMotion.respectMotion(
                      context,
                      context.rlMotion.standard,
                    ),
                    decoration: BoxDecoration(
                      color: _selected == i
                          ? colors.brandOverlaySoft
                          : colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(context.rlRadii.lg),
                      border: Border.all(
                        color: _selected == i
                            ? colors.brandBright
                            : colors.borderSubtle,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.rlSpacing.sm,
                      ),
                      child: Text(
                        _items[i].$2,
                        textAlign: TextAlign.center,
                        style: context.rlText.caption.copyWith(
                          color: _selected == i
                              ? colors.brandSoft
                              : colors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: context.rlSpacing.sm),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
            border: Border.all(color: colors.borderSubtle),
          ),
          child: RlStripChart(
            key: ValueKey((item.$1, _showAfter)),
            candles: shown,
            markIndex: strip.markIndex,
            markLabel: strip.markLabel,
            level: strip.label.isEmpty ? null : strip.level,
            levelLabel: strip.label.isEmpty ? null : strip.label,
          ),
        ),
        SizedBox(height: context.rlSpacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () => setState(() => _showAfter = !_showAfter),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(context.rlRadii.lg),
                border: Border.all(color: colors.borderStrong),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.rlSpacing.md,
                  vertical: context.rlSpacing.sm,
                ),
                child: Text(
                  _showAfter
                      ? 'Hide what happened next'
                      : 'Show what happened next →',
                  style: context.rlText.caption.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.sm),
        RlEnter(
          key: ValueKey((item.$1, _showAfter)),
          child: Text(
            _showAfter
                ? item.$3
                : switch (item.$1) {
                    'support' => 'A Hammer has formed near support after a decline. Will the next candles confirm a reversal?',
                    'middle' => 'The same Hammer appears in the middle of a range. How much does its location tell you?',
                    _ => 'A Shooting Star has formed near resistance. What would confirm a reversal?',
                  },
            style: context.rlText.bodySm.copyWith(color: colors.textSecondary),
          ),
        ),
      ],
    );
  }
}
