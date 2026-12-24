import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/charts/rl_strip_chart.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';

class PredictReplayDrill extends StatelessWidget {
  const new({
    required this.drill,
    required this.picked,
    required this.onPick,
    super.key,
  });

  final LessonDrill drill;
  final String? picked;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    const options = <(String, String)>[
      ('bullish', 'Bullish'),
      ('bearish', 'Bearish'),
      ('wait', 'Wait'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: context.rlColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(context.rlRadii.xxl),
            border: Border.all(color: context.rlColors.borderSubtle),
          ),
          child: RlStripChart(candles: drill.candles),
        ),
        SizedBox(height: context.rlSpacing.md),
        for (final option in options) ...[
          RlOptionTile(
            label: option.$2,
            state: _state(option.$1),
            onTap: picked == null ? () => onPick(option.$1) : null,
          ),
          SizedBox(height: context.rlSpacing.sm),
        ],
      ],
    );
  }

  RlOptionState _state(String id) {
    if (picked == null) return RlOptionState.idle;
    final entry = drill.candle?.close ?? 0;
    final exit = drill.candles.isEmpty ? 0.0 : drill.candles.last.close;
    final move = entry == 0 ? 0.0 : (exit - entry) / entry;
    final waited = move.abs() < 0.01;
    final answer = waited
        ? 'wait'
        : exit > entry
        ? 'bullish'
        : 'bearish';
    if (id == answer) return RlOptionState.correct;
    if (id == picked) return RlOptionState.wrong;
    return RlOptionState.dimmed;
  }
}
