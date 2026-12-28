import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learning_engine/learning_engine.dart';
import 'package:market_engine/market_engine.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/candle_replay.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/market/market_params.dart';
import 'package:rootlearn_stocks/core/responsive/adaptive_layout.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

// Generate the full series once per configuration, not on each replay tick.
final Provider<ChartDrillSeries> _seriesProvider =
    Provider.autoDispose<ChartDrillSeries>((ref) {
      final simulation = ref.watch(
        appConfigProvider.select((c) => c.marketSimulation),
      );
      return ChartDrillSeries(marketParamsFrom(simulation));
    });

enum _DrillMode { timeframes, predict }

enum _Guess { bullish, bearish, wait }

/// Prototype screen 4, built natively. Lesson counts follow the approved spec:
/// M5 Multi-Timeframe Analysis has 4 lessons.
class ChartDrillScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ChartDrillScreen> createState() => _ChartDrillScreenState();
}

class _ChartDrillScreenState extends ConsumerState<ChartDrillScreen>
    with CandleReplay<ChartDrillScreen> {
  _DrillMode _mode = _DrillMode.timeframes;
  ChartDrillTimeframe _timeframe = ChartDrillTimeframe.m5;
  ChartDrillTimeframe _previous = ChartDrillTimeframe.m5;
  final Set<ChartDrillTimeframe> _seen = <ChartDrillTimeframe>{
    ChartDrillTimeframe.m5,
  };
  _Guess? _guess;

  void _changeTimeframe(ChartDrillTimeframe next) {
    if (next == _timeframe) return;
    setState(() {
      _previous = _timeframe;
      _timeframe = next;
      _seen.add(next);
    });
  }

  void _guessMove(_Guess guess, int future) {
    if (_guess != null) return;
    setState(() {
      _guess = guess;
      startReplay(future);
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final series = ref.watch(_seriesProvider);
    final params = series.params;
    final history = math.min(params.replayHistory, series.replay.length - 1);
    final future = math.min(
      params.replayFuture,
      series.replay.length - history,
    );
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
              progress: (_mode == _DrillMode.timeframes ? 2 : 3) / m5Lessons,
              trailing: _ModeToggle(
                mode: _mode,
                onChanged: (mode) {
                  if (_mode == mode) return;
                  resetReplay();
                  setState(() {
                    _mode = mode;
                    _guess = null;
                  });
                },
              ),
            ),
            Expanded(
              child: RlAdaptiveBody(
                child: RlEnter(
                  key: ValueKey(_mode),
                  duration: RLMotion.paneEnter,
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
                          history: history,
                          future: future,
                          guess: _guess,
                          revealed: revealed,
                          onGuess: (guess) => _guessMove(guess, future),
                          onRetry: () {
                            resetReplay();
                            setState(() {
                              _guess = null;
                            });
                          },
                          onNext: () => context.go(AppRoutes.learn),
                        ),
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
      child: AnimatedContainer(
        duration: RLMotion.respectMotion(context, context.rlMotion.standard),
        curve: context.rlMotion.standardCurve,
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

    return _DrillLayout(
      plotHeight: RLChartDims.prototypeChartHeight,
      content: (height) => Column(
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
                      TweenAnimationBuilder<double>(
                        key: ValueKey(timeframe),
                        duration: context.rlMotion.slow,
                        tween: Tween(
                          begin: RLMotion.reduced(context) ? 1.0 : 0.0,
                          end: 1,
                        ),
                        builder: (context, t, _) => Text(
                          formatChartPrice(last * RLMotion.easeBar(t)),
                          style: context.rlText.numberXl,
                        ),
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
          Padding(
            padding: EdgeInsets.only(left: context.rlSpacing.xs),
            child: RlCandleChart(
              candles: candles,
              previousCandles: series.candlesFor(previous),
              morphToken: '$timeframe-$previous',
              drawToken: 'tf0',
              showLast: true,
              height: height,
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
        ],
      ),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
      ),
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
      child: AnimatedContainer(
        duration: RLMotion.respectMotion(context, context.rlMotion.standard),
        curve: context.rlMotion.standardCurve,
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
    final shownClose = series.replay[history + revealed - 1].close;
    final done = guess != null && revealed >= future;
    final move = (finalClose - entry) / entry;
    final grade = const DrillGrader().gradePredict(
      picked: guess?.name ?? '',
      entry: entry,
      exit: finalClose,
    );
    final correct = grade.correct;
    // Only completed bars before the decision candle define the prior range.
    final rangeHigh = hist
        .take(history - 1)
        .map((c) => c.high)
        .reduce(math.max);
    final outcome = finalClose > rangeHigh
        ? 'above'
        : finalClose < rangeHigh
        ? 'below'
        : 'at';
    final sign = move > 0 ? '+' : '';

    return _DrillLayout(
      plotHeight: RLChartDims.prototypePredictHeight,
      content: (height) => Column(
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
              'Where will the price finish after $future sessions?',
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
          Padding(
            padding: EdgeInsets.only(left: context.rlSpacing.xs),
            child: RlCandleChart(
              candles: series.replay.take(history + future).toList(),
              drawToken: 'replay',
              revealCount: history + revealed,
              replayHistory: history,
              height: height,
              priceDecimals: 2,
              levels: [
                RlChartLevel(
                  price: rangeHigh,
                  label: 'Range high',
                  color: context.rlChart.level,
                ),
              ],
            ),
          ),
        ],
      ),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (guess == null) ...[
            Text(
              'Bullish ≥ +1%  ·  Bearish ≤ −1%  ·  Wait in between',
              textAlign: TextAlign.center,
              style: context.rlText.caption.copyWith(
                color: context.rlColors.textSecondary,
              ),
            ),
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
            ),
          ] else if (!done)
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
            RlEnter(
              sheet: true,
              duration: RLMotion.replaySheet,
              child: Padding(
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
                          correct ? 'Good read.' : 'Not quite.',
                          style: context.rlText.feedbackTitle.copyWith(
                            color: correct
                                ? context.rlColors.feedbackCorrectText
                                : context.rlColors.warning,
                          ),
                        ),
                        SizedBox(height: context.rlSpacing.xs),
                        Text(
                          '${grade.answerLabel} · ₹${entry.toStringAsFixed(2)} → ₹${finalClose.toStringAsFixed(2)} ($sign${(move * 100).toStringAsFixed(2)}%). The last candle closed $outcome the prior high of ₹${rangeHigh.toStringAsFixed(2)}.',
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
                                label: 'Finish practice',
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
            ),
        ],
      ),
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

/// Reserve a stable plot independently of the explanation or result height.
/// Short screens and enlarged text can scroll instead of squeezing the chart.
class _DrillLayout extends StatelessWidget {
  const new({
    required this.plotHeight,
    required this.content,
    required this.footer,
  });

  final double plotHeight;
  final Widget Function(double height) content;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final byWidth = plotHeight * box.maxWidth / RLChartDims.referenceWidth;
        final byHeight = box.maxHeight * RLChartDims.drillHeightFraction;
        final height = math.max(
          RLChartDims.chartMinHeight,
          math.min(byWidth, byHeight),
        );
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                content(height),
                Padding(
                  padding: EdgeInsets.only(top: context.rlSpacing.md),
                  child: footer,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
