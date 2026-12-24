import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/charts/rl_strip_chart.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/drills/engulf_pair.dart';
import 'package:rootlearn_stocks/drills/mini_candle.dart';
import 'package:rootlearn_stocks/features/lesson/domain/m3_series.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';

class DrillVisual extends StatelessWidget {
  const new({this.visual, this.strip, super.key});

  final String? visual;
  final String? strip;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final stripId = strip;
    if (stripId != null) {
      final series = stripById(stripId);
      if (series == null) return const SizedBox.shrink();
      final contextStrip = stripId != 'downtrend';
      final candles = contextStrip
          ? series.candles.sublist(0, series.markIndex + 1)
          : series.candles;
      return DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceSubtle,
          borderRadius: BorderRadius.circular(context.rlRadii.xxl),
          border: Border.all(color: colors.borderSubtle),
        ),
        child: RlStripChart(
          candles: candles,
          markIndex: contextStrip ? series.markIndex : null,
          level: series.label.isEmpty ? null : series.level,
          levelLabel: series.label.isEmpty ? null : series.label,
          height: RLLessonDims.stripDrillHeight,
        ),
      );
    }
    final kind = visual;
    if (kind == null) return const SizedBox.shrink();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(context.rlRadii.xxl),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.rlSpacing.xs),
        child: Center(
          child: kind == 'engulfBull' || kind == 'engulfBear'
              ? EngulfPair(bear: kind == 'engulfBear', width: 70)
              : MiniCandle(
                  open: kindCandle(kind).open,
                  high: kindCandle(kind).high,
                  low: kindCandle(kind).low,
                  close: kindCandle(kind).close,
                ),
        ),
      ),
    );
  }
}
