import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:market_engine/market_engine.dart';

import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class TapChartDrill extends StatelessWidget {
  const new({
    required this.candles,
    required this.correctIndex,
    required this.pickedIndex,
    required this.onPick,
    super.key,
  });

  final List<DrillCandle> candles;
  final int correctIndex;
  final int? pickedIndex;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final series = <Candle>[
      for (final candle in candles)
        Candle(
          open: candle.open,
          high: candle.high,
          low: candle.low,
          close: candle.close,
          volume: 1,
        ),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.rlColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(context.rlRadii.xxl),
        border: Border.all(color: context.rlColors.borderSubtle),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return GestureDetector(
            onTapUp: pickedIndex != null
                ? null
                : (details) {
                    if (series.isEmpty) return;
                    final index =
                        ((details.localPosition.dx / constraints.maxWidth) *
                                series.length)
                            .floor()
                            .clamp(0, series.length - 1);
                    onPick(index);
                  },
            child: RlCandleChart(
              candles: series,
              showVolume: false,
              highlightFrom: pickedIndex != null ? correctIndex : null,
              height: 180,
            ),
          );
        },
      ),
    );
  }
}
