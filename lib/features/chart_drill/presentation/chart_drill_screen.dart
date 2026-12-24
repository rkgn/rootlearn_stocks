import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:market_engine/market_engine.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/market/market_params.dart';
import 'package:rootlearn_stocks/core/responsive/adaptive_layout.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

enum _DrillMode { timeframes, predict }

enum _Guess { bullish, bearish, wait }

/// Prototype screen 4, built natively. Lesson counts follow the approved spec:
/// M5 Multi-Timeframe Analysis has 4 lessons.
class ChartDrillScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ChartDrillScreen> createState() => _ChartDrillScreenState();
}

class _ChartDrillScreenState extends ConsumerState<ChartDrillScreen> {
  _DrillMode _mode = _DrillMode.timeframes;
  ChartDrillTimeframe _timeframe = ChartDrillTimeframe.m5;
  ChartDrillTimeframe _previous = ChartDrillTimeframe.m5;
  final Set<ChartDrillTimeframe> _seen = <ChartDrillTimeframe>{
    ChartDrillTimeframe.m5,
  };
  _Guess? _guess;
  int _revealed = 0;
  Timer? _revealTimer;

  @override
  void dispose() {
    _revealTimer?.cancel();
    super.dispose();
  }

  void _changeTimeframe(ChartDrillTimeframe next) {
    if (next == _timeframe) return;
    setState(() {
      _previous = _timeframe;
      _timeframe = next;
      _seen.add(next);
    });
  }

  void _guessMove(_Guess guess, int future) {
    _revealTimer?.cancel();
    setState(() {
      _guess = guess;
      _revealed = 0;
    });
    final step = context.rlMotion.chartReveal;
    _revealTimer = Timer.periodic(step, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _revealed += 1);
      if (_revealed >= future) timer.cancel();
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final params = marketParamsFrom(config.marketSimulation);
    final series = ChartDrillSeries(params);
    final m5Lessons = config.curriculum.modules
        .firstWhere((module) => module.id == 'M5')
        .lessonCount;

    return Scaffold(
      backgroundColor: context.rlColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: _mode == _DrillMode.timeframes
                  ? 'M5 · Multi-Timeframe'
                  : 'M5 · Predict & replay',
              subtitle: _mode == _DrillMode.timeframes
                  ? 'Drill 2 of $m5Lessons'
                  : 'Drill 3 of $m5Lessons',
              onBack: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.gallery);
                }
              },
              progress: _mode == _DrillMode.timeframes ? 0.4 : 0.6,
              trailing: _ModeToggle(
                mode: _mode,
                onChanged: (mode) {
                  _revealTimer?.cancel();
                  setState(() {
                    _mode = mode;
                    _guess = null;
                    _revealed = 0;
                  });
                },
              ),
            ),
            Expanded(
              child: RlAdaptiveBody(
                child: _mode == _DrillMode.timeframes
                    ? _TimeframePane(
                        series: series,
                        timeframe: _timeframe,
                        previous: _previous,
                        seenCount: _seen.length,
                        onTimeframe: _changeTimeframe,
                        onNext: () => setState(() {
                          _mode = _DrillMode.predict;
                        }),
                      )
                    : _PredictPane(
                        series: series,
                        history: params.replayHistory,
                        future: params.replayFuture,
                        guess: _guess,
                        revealed: _revealed,
                        onGuess: (guess) =>
                            _guessMove(guess, params.replayFuture),
                        onRetry: () {
                          _revealTimer?.cancel();
                          setState(() {
                            _guess = null;
                            _revealed = 0;
                          });
                        },
                        onNext: () => context.go(AppRoutes.gallery),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeToggle extends StatelessWidget {
  const new({required this.mode, required this.onChanged});

  final _DrillMode mode;
  final ValueChanged<_DrillMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.rlColors.surfaceMuted,
        borderRadius: BorderRadius.circular(context.rlRadii.lg),
        border: Border.all(color: context.rlColors.borderSubtle),
      ),
      child: Padding(
        padding: EdgeInsets.all(context.rlSpacing.xxs + 1),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ModeChip(
              label: 'Timeframes',
              selected: mode == _DrillMode.timeframes,
              onTap: () => onChanged(_DrillMode.timeframes),
            ),
            _ModeChip(
              label: 'Predict',
              selected: mode == _DrillMode.predict,
              onTap: () => onChanged(_DrillMode.predict),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const new({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? context.rlColors.brand : null,
          borderRadius: BorderRadius.circular(context.rlRadii.md),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.rlSpacing.sm,
            vertical: context.rlSpacing.xs,
          ),
          child: Text(
            label,
            style: context.rlText.caption.copyWith(
              color: selected
                  ? context.rlColors.textOnBrand
                  : context.rlColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _TimeframePane extends StatelessWidget {
  const new({
    required this.series,
    required this.timeframe,
    required this.previous,
    required this.seenCount,
    required this.onTimeframe,
    required this.onNext,
  });

  final ChartDrillSeries series;
  final ChartDrillTimeframe timeframe;
  final ChartDrillTimeframe previous;
  final int seenCount;
  final ValueChanged<ChartDrillTimeframe> onTimeframe;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final candles = series.candlesFor(timeframe);
    final last = candles.last.close;
    final first = candles.first.open;
    final change = ((last - first) / first) * 100;
    final high = candles.map((candle) => candle.high).reduce(math.max);
    final low = candles.map((candle) => candle.low).reduce(math.min);
    final up = change >= 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xl,
            context.rlSpacing.xs,
            context.rlSpacing.xl,
            0,
          ),
          child: Text(
            'Same stock, different zoom. Switch the timeframe.',
            style: context.rlText.title,
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xl,
            context.rlSpacing.md,
            context.rlSpacing.xl,
            context.rlSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NIFTY-SIM · ${chartDrillTimeframeCode(timeframe)}',
                      style: context.rlText.caption.copyWith(
                        color: context.rlColors.textSecondary,
                      ),
                    ),
                    Text(
                      formatChartPrice(last),
                      style: context.rlText.numberXl,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${up ? '▲ +' : '▼ '}${change.toStringAsFixed(2)}%',
                    style: context.rlText.numberSm.copyWith(
                      color: up
                          ? context.rlColors.marketUp
                          : context.rlColors.marketDown,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.xxs),
                  Text(
                    'H ${formatChartPrice(high)} · L ${formatChartPrice(low)}',
                    style: context.rlText.micro.copyWith(
                      color: context.rlColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: context.rlSpacing.xs),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return RlCandleChart(
                  candles: candles,
                  previousCandles: series.candlesFor(previous),
                  morphToken: '$timeframe-$previous',
                  drawToken: 'tf0',
                  showLast: true,
                  height: constraints.maxHeight,
                );
              },
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.lg,
            context.rlSpacing.sm,
            context.rlSpacing.lg,
            0,
          ),
          child: Row(
            children: [
              for (final item in ChartDrillTimeframe.values) ...[
                if (item != ChartDrillTimeframe.values.first)
                  SizedBox(width: context.rlSpacing.xs),
                Expanded(
                  child: _TimeframeButton(
                    label: chartDrillTimeframeCode(item),
                    selected: item == timeframe,
                    onTap: () => onTimeframe(item),
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xl,
            context.rlSpacing.sm,
            context.rlSpacing.xl,
            0,
          ),
          child: Text(
            '${chartDrillTimeframeLabel(timeframe)} · one candle = ${chartDrillCandleSpan(timeframe)}',
            style: context.rlText.caption.copyWith(
              color: context.rlColors.textMuted,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.rlSpacing.lg),
          child: RlCard(
            glass: true,
            child: seenCount < 3
                ? Text(
                    'Try 5m, then D and W. Notice how the swings shrink as each candle covers more time.',
                    style: context.rlText.bodySm.copyWith(
                      color: context.rlColors.textSecondary,
                    ),
                  )
                : Text.rich(
                    TextSpan(
                      style: context.rlText.bodySm.copyWith(
                        color: context.rlColors.textSecondary,
                      ),
                      children: [
                        TextSpan(
                          text: 'Seen it? ',
                          style: context.rlText.bodySm.copyWith(
                            color: context.rlColors.brandSoft,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const TextSpan(
                          text: 'The 5-minute chart looks jumpy, but the weekly view shows one steady climb. Long-term investors read D and W; intraday and F&O traders use 5m–15m with the 1h for direction.',
                        ),
                      ],
                    ),
                  ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.lg,
            context.rlSpacing.sm,
            context.rlSpacing.lg,
            context.rlSpacing.xs,
          ),
          child: RlPrimaryButton(
            label: 'Next: predict & replay',
            icon: true,
            onPressed: onNext,
          ),
        ),
      ],
    );
  }
}

class _TimeframeButton extends StatelessWidget {
  const new({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected
              ? context.rlColors.brandOverlaySoft
              : context.rlColors.surfaceMuted,
          borderRadius: BorderRadius.circular(context.rlRadii.lg),
          border: Border.all(
            color: selected
                ? context.rlColors.brand
                : context.rlColors.borderSubtle,
          ),
          boxShadow: selected ? context.rlShadows.brandGlow : null,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.rlSpacing.sm),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.rlText.label.copyWith(
              color: selected
                  ? context.rlColors.brandSoft
                  : context.rlColors.textSecondary,
              fontFamily: context.rlText.number.fontFamily,
            ),
          ),
        ),
      ),
    );
  }
}

class _PredictPane extends StatelessWidget {
  const new({
    required this.series,
    required this.history,
    required this.future,
    required this.guess,
    required this.revealed,
    required this.onGuess,
    required this.onRetry,
    required this.onNext,
  });

  final ChartDrillSeries series;
  final int history;
  final int future;
  final _Guess? guess;
  final int revealed;
  final ValueChanged<_Guess> onGuess;
  final VoidCallback onRetry;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final hist = series.replay.take(history).toList();
    final entry = hist.last.close;
    final finalClose = series.replay[history + future - 1].close;
    final shownClose = guess == null
        ? entry
        : series.replay[history + math.max<int>(0, revealed) - 1].close;
    final done = guess != null && revealed >= future;
    final move = (finalClose - entry) / entry;
    final wentUp = finalClose > entry;
    final waited = move.abs() < 0.01;
    final correct =
        done &&
        switch (guess!) {
          _Guess.bullish => wentUp && !waited,
          _Guess.bearish => !wentUp && !waited,
          _Guess.wait => waited,
        };
    final rangeHigh =
        hist.skip(8).take(16).map((candle) => candle.high).reduce(math.max) - 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xl,
            context.rlSpacing.xs,
            context.rlSpacing.xl,
            0,
          ),
          child: Text(
            'Price just broke above its range. Where does it go next?',
            style: context.rlText.title,
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xl,
            context.rlSpacing.sm,
            context.rlSpacing.xl,
            context.rlSpacing.xs,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'APEXIND (SIM) · Daily',
                      style: context.rlText.caption.copyWith(
                        color: context.rlColors.textSecondary,
                      ),
                    ),
                    Text(
                      '₹${shownClose.toStringAsFixed(2)}',
                      style: context.rlText.numberLg,
                    ),
                  ],
                ),
              ),
              if (guess != null)
                Text(
                  '$revealed/$future candles',
                  style: context.rlText.caption.copyWith(
                    color: context.rlColors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: context.rlSpacing.xs),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return RlCandleChart(
                  candles: series.replay.take(history + future).toList(),
                  drawToken: 'replay',
                  revealCount: history + revealed,
                  height: constraints.maxHeight,
                  priceDecimals: 2,
                  levels: [
                    RlChartLevel(
                      price: rangeHigh,
                      label: 'Range high',
                      color: context.rlChart.level,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        if (guess == null)
          Padding(
            padding: EdgeInsets.fromLTRB(
              context.rlSpacing.lg,
              context.rlSpacing.sm,
              context.rlSpacing.lg,
              context.rlSpacing.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _GuessButton(
                    label: 'Bullish',
                    color: context.rlColors.marketUp,
                    fill: context.rlColors.marketUpOverlay,
                    onTap: () => onGuess(_Guess.bullish),
                  ),
                ),
                SizedBox(width: context.rlSpacing.sm),
                Expanded(
                  child: _GuessButton(
                    label: 'Bearish',
                    color: context.rlColors.marketDown,
                    fill: context.rlColors.marketDownOverlay,
                    onTap: () => onGuess(_Guess.bearish),
                  ),
                ),
                SizedBox(width: context.rlSpacing.sm),
                Expanded(
                  child: _GuessButton(
                    label: 'Wait',
                    color: context.rlColors.brandSoft,
                    fill: context.rlColors.brandOverlaySoft,
                    onTap: () => onGuess(_Guess.wait),
                  ),
                ),
              ],
            ),
          )
        else if (!done)
          Padding(
            padding: EdgeInsets.all(context.rlSpacing.lg),
            child: Text(
              'Replaying the next $future sessions…',
              textAlign: TextAlign.center,
              style: context.rlText.bodySm.copyWith(
                color: context.rlColors.textSecondary,
              ),
            ),
          )
        else
          Padding(
            padding: EdgeInsets.fromLTRB(
              context.rlSpacing.md,
              0,
              context.rlSpacing.md,
              context.rlSpacing.xs,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.rlColors.sheet,
                borderRadius: BorderRadius.circular(context.rlRadii.card),
                border: Border.all(
                  color: correct
                      ? context.rlColors.feedbackCorrectBorder
                      : context.rlColors.feedbackWrongBorder,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(context.rlSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      correct ? 'Good read.' : 'It went the other way.',
                      style: context.rlText.feedbackTitle.copyWith(
                        color: correct
                            ? context.rlColors.feedbackCorrectText
                            : context.rlColors.warning,
                      ),
                    ),
                    SizedBox(height: context.rlSpacing.xs),
                    Text(
                      'Price moved from ₹${entry.toStringAsFixed(2)} to ₹${finalClose.toStringAsFixed(2)} (${(move * 100).toStringAsFixed(1)}%) on rising volume. A breakout backed by volume is more likely to continue, but it still fails often. Always plan the stop-loss first.',
                      style: context.rlText.bodySm.copyWith(
                        color: context.rlColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: context.rlSpacing.sm),
                    Row(
                      children: [
                        SizedBox(
                          width: 110,
                          child: RlSecondaryButton(
                            label: 'Try again',
                            onPressed: onRetry,
                          ),
                        ),
                        SizedBox(width: context.rlSpacing.sm),
                        Expanded(
                          child: RlPrimaryButton(
                            label: 'Next drill',
                            icon: true,
                            onPressed: onNext,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _GuessButton extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.fill,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color fill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(context.rlRadii.xxl),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.rlSpacing.md),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.rlText.titleSm.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
