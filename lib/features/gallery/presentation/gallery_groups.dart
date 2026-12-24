import 'package:flutter/material.dart';
import 'package:market_engine/market_engine.dart';

import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/responsive/adaptive_layout.dart';
import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';
import 'package:rootlearn_stocks/ui/rl_chip.dart';
import 'package:rootlearn_stocks/ui/rl_completed_pill.dart';
import 'package:rootlearn_stocks/ui/rl_completion_badge.dart';
import 'package:rootlearn_stocks/ui/rl_feedback_banner.dart';
import 'package:rootlearn_stocks/ui/rl_home_cards.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_lesson_row.dart';
import 'package:rootlearn_stocks/ui/rl_logo.dart';
import 'package:rootlearn_stocks/ui/rl_module_row.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';
import 'package:rootlearn_stocks/ui/rl_sheet.dart';
import 'package:rootlearn_stocks/ui/rl_states.dart';
import 'package:rootlearn_stocks/ui/rl_stepper.dart';
import 'package:rootlearn_stocks/ui/rl_streak_chip.dart';
import 'package:rootlearn_stocks/ui/rl_tab_bar.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class GallerySection extends StatelessWidget {
  const new({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: context.rlText.titleSm),
        SizedBox(height: context.rlSpacing.sm),
        child,
        SizedBox(height: context.rlSpacing.lg),
      ],
    );
  }
}

class GalleryButtons extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RlPrimaryButton(
          label: 'Continue',
          icon: true,
          glow: true,
          onPressed: () {},
        ),
        SizedBox(height: context.rlSpacing.sm),
        RlSecondaryButton(label: 'Skip for now', onPressed: () {}),
        RlTextButton(label: 'Optional placement', onPressed: () {}),
        Row(
          children: [
            RlIconButton(
              asset: RlIcons.back,
              onPressed: () {},
              semanticLabel: 'Back',
            ),
            const Spacer(),
            RlStepper(value: 25, onChanged: (_) {}),
          ],
        ),
        SizedBox(height: context.rlSpacing.sm),
        const RlPrimaryButton(
          label: 'Continue',
          enabled: false,
          onPressed: null,
        ),
        SizedBox(height: context.rlSpacing.sm),
        RlPrimaryButton(label: 'Saving', loading: true, onPressed: () {}),
        SizedBox(height: context.rlSpacing.sm),
        const RlSecondaryButton(
          label: 'Skip for now',
          enabled: false,
          onPressed: null,
        ),
      ],
    );
  }
}

class GalleryChrome extends StatelessWidget {
  const new({required this.tab, required this.onTab, super.key});

  final String tab;
  final ValueChanged<String> onTab;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Row(children: [RlWordmark(), Spacer(), RlStreakChip(days: 6)]),
        SizedBox(height: context.rlSpacing.md),
        const RlTopBar(
          title: 'M3 · Reading Price & Candlesticks',
          subtitle: '4 lessons · all open',
          trailing: RlCompletedPill(),
          progress: 0.5,
        ),
        SizedBox(height: context.rlSpacing.md),
        RlTabBar(activeId: tab, onTab: onTab),
      ],
    );
  }
}

class GalleryModules extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = moduleGridColumns(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RlDailyChallengeCard(
          title: 'Today: timeframes, volume & OI',
          detail: 'Keeps your 6-day streak alive',
        ),
        SizedBox(height: context.rlSpacing.md),
        const RlPathColumn(
          amber: true,
          children: [
            RlModuleRow(
              moduleId: 'M1',
              title: 'Stock Market Basics for Absolute Beginners',
              lessonCount: 12,
              doneCount: 12,
            ),
            RlModuleRow(
              moduleId: 'M3',
              title: 'Reading Price & Candlesticks',
              lessonCount: 4,
              doneCount: 0,
              recommended: true,
            ),
            RlModuleRow(
              moduleId: 'M4',
              title: 'Volume & Conviction',
              lessonCount: 4,
              doneCount: 2,
            ),
          ],
        ),
        SizedBox(height: context.rlSpacing.md),
        if (columns == 1) ...[
          const RlModuleCard(
            moduleId: 'M3',
            title: 'Reading Price & Candlesticks',
            lessonCount: 4,
            doneCount: 2,
          ),
          SizedBox(height: context.rlSpacing.sm),
          const RlModuleCard(
            moduleId: 'M1',
            title: 'Stock Market Basics',
            lessonCount: 12,
            doneCount: 12,
          ),
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: RlModuleCard(
                  moduleId: 'M3',
                  title: 'Reading Price & Candlesticks',
                  lessonCount: 4,
                  doneCount: 2,
                ),
              ),
              SizedBox(width: context.rlSpacing.sm),
              const Expanded(
                child: RlModuleCard(
                  moduleId: 'M1',
                  title: 'Stock Market Basics',
                  lessonCount: 12,
                  doneCount: 12,
                ),
              ),
            ],
          ),
        SizedBox(height: context.rlSpacing.md),
        const RlPathColumn(
          children: [
            RlLessonRow(
              index: 1,
              title: 'What a candle is saying',
              detail: '4 interactive cards · 3 drills',
              completed: true,
            ),
            RlLessonRow(
              index: 2,
              title: 'Hammers and shooting stars',
              detail: '3 interactive cards · 3 drills',
            ),
          ],
        ),
        SizedBox(height: context.rlSpacing.md),
        const RlMasteryCard(detail: 'Never required. Skip it any time.'),
      ],
    );
  }
}

class GalleryProgress extends StatelessWidget {
  const new({required this.chipSelected, required this.onChip, super.key});

  final bool chipSelected;
  final ValueChanged<bool> onChip;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RlCard(
          child: Text('Surface card with the approved radius and padding.'),
        ),
        SizedBox(height: context.rlSpacing.sm),
        const RlCard(glass: true, child: Text('Glass card with blur.')),
        SizedBox(height: context.rlSpacing.sm),
        Wrap(
          spacing: context.rlSpacing.sm,
          runSpacing: context.rlSpacing.sm,
          children: [
            RlChip(
              label: 'Basics',
              selected: chipSelected,
              onTap: () => onChip(true),
            ),
            RlChip(
              label: 'Charts',
              selected: !chipSelected,
              onTap: () => onChip(false),
            ),
          ],
        ),
        SizedBox(height: context.rlSpacing.md),
        const RlProgressBar(value: 0.62),
        SizedBox(height: context.rlSpacing.md),
        Row(
          children: [
            RlProgressRing(
              value: 0.62,
              size: RLComponents.homeRing,
              stroke: RLComponents.homeRingStroke,
              child: Text('62%', style: context.rlText.numberSm),
            ),
            SizedBox(width: context.rlSpacing.lg),
            RlProgressRing(
              value: 0.4,
              size: RLComponents.moduleRing,
              child: Text('40', style: context.rlText.micro),
            ),
          ],
        ),
      ],
    );
  }
}

class GalleryOverlays extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RlBottomSheet(
          title: 'Optional placement',
          child: Text('Only suggests a starting chapter. Nothing gets locked.'),
        ),
        SizedBox(height: context.rlSpacing.md),
        RlDialog(
          title: 'Leave this lesson?',
          body: 'Your answers on this card stay saved.',
          primaryLabel: 'Stay',
          onPrimary: () {},
          secondaryLabel: 'Leave',
          onSecondary: () {},
        ),
        SizedBox(height: context.rlSpacing.md),
        const RlToast(message: 'Stop-loss hit · −₹1,240'),
      ],
    );
  }
}

class GalleryFeedback extends StatefulWidget {
  const new({super.key});

  @override
  State<GalleryFeedback> createState() => _GalleryFeedbackState();
}

class _GalleryFeedbackState extends State<GalleryFeedback> {
  int? _picked;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RlOptionList(
          options: const [
            'Part-ownership of the company',
            'A loan to the company',
            'A bank deposit',
          ],
          correctIndex: 0,
          pickedIndex: _picked,
          onPick: (index) => setState(() => _picked = index),
        ),
        SizedBox(height: context.rlSpacing.sm),
        RlTextButton(
          label: 'Show a wrong answer',
          onPressed: () => setState(() => _picked = 1),
        ),
        const RlFeedbackBanner(
          correct: true,
          why: 'A share is part-ownership of a company.',
        ),
        SizedBox(height: context.rlSpacing.sm),
        const RlFeedbackBanner(
          correct: false,
          answerLabel: 'Part-ownership of the company',
          why: 'A share is not a loan or a deposit.',
        ),
      ],
    );
  }
}

class GalleryBadge extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [RlCompletionBadge(), SizedBox(height: 12), RlCompletedPill()],
    );
  }
}

class GalleryStates extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RlSkeleton(height: RLComponents.skeletonHeightLg),
        SizedBox(height: context.rlSpacing.sm),
        const RlSkeleton(),
        SizedBox(height: context.rlSpacing.sm),
        const RlSkeleton(width: 160),
        SizedBox(height: context.rlSpacing.lg),
        RlEmptyState(
          title: 'No lessons yet',
          body: 'Open any chapter to start. Nothing is locked.',
          actionLabel: 'Browse chapters',
          onAction: () {},
        ),
        SizedBox(height: context.rlSpacing.lg),
        RlErrorPanel(
          cause: 'This chapter could not load. Check the connection and retry.',
          onRetry: () {},
        ),
        SizedBox(height: context.rlSpacing.md),
        const RlDisabledSample(),
        SizedBox(height: context.rlSpacing.md),
        const RlSuccessBanner(message: 'Lesson saved. Progress is up to date.'),
      ],
    );
  }
}

/// Chart panes used by the M4 gallery demo. Sample module counts stay on the spec.
class GalleryCharts extends StatefulWidget {
  const new({super.key});

  @override
  State<GalleryCharts> createState() => _GalleryChartsState();
}

class _GalleryChartsState extends State<GalleryCharts> {
  late final ChartDrillSeries _series = ChartDrillSeries(
    MarketSimParams.defaults(),
  );
  late double _stop = _series.replay[20].low - 4;

  @override
  Widget build(BuildContext context) {
    final candles = _series.candlesFor(ChartDrillTimeframe.m5);
    final indicatorVisible = _series.base5m.sublist(_series.base5m.length - 48);
    final indicatorHistory = _series.base5m.sublist(
      _series.base5m.length - 168,
      _series.base5m.length - 48,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Candles and volume',
          style: context.rlText.label.copyWith(
            color: context.rlColors.textSecondary,
          ),
        ),
        SizedBox(height: context.rlSpacing.xs),
        RlCandleChart(
          candles: candles,
          drawToken: 'gallery-volume',
          showLast: true,
        ),
        SizedBox(height: context.rlSpacing.md),
        Text(
          'EMA, RSI and MACD panes',
          style: context.rlText.label.copyWith(
            color: context.rlColors.textSecondary,
          ),
        ),
        SizedBox(height: context.rlSpacing.xs),
        RlCandleChart(
          candles: indicatorVisible,
          indicatorHistory: indicatorHistory,
          drawToken: 'gallery-indicators',
          showEma: true,
          showRsi: true,
          showMacd: true,
          height:
              RLChartDims.prototypeChartHeight +
              RLChartDims.indicatorPaneHeight * 2,
        ),
        SizedBox(height: context.rlSpacing.md),
        Text(
          'Stop-loss handle · drag across the price range',
          style: context.rlText.label.copyWith(
            color: context.rlColors.textSecondary,
          ),
        ),
        SizedBox(height: context.rlSpacing.xs),
        RlCandleChart(
          candles: _series.replay.take(28).toList(),
          drawToken: 'gallery-handle',
          handlePrice: _stop,
          handleLabel: 'SL ${formatChartPrice(_stop, decimals: 2)}',
          onHandleChanged: (price) => setState(() => _stop = price),
          priceDecimals: 2,
        ),
        SizedBox(height: context.rlSpacing.xs),
        Text(
          'SL ${formatChartPrice(_stop, decimals: 2)}',
          style: context.rlText.numberSm,
        ),
      ],
    );
  }
}
