import 'dart:async';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learning_engine/learning_engine.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/candle_replay.dart';
import 'package:rootlearn_stocks/charts/rl_strip_chart.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/drills/drills.dart';
import 'package:rootlearn_stocks/features/lesson/application/progress_providers.dart';
import 'package:rootlearn_stocks/features/lesson/data/charge_catalog.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_catalog.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_store.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';
import 'package:rootlearn_stocks/features/lesson/domain/m3_series.dart';
import 'package:rootlearn_stocks/features/lesson/domain/session_path.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/concept_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/context_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/drill_visual.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/momentum_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/order_flow_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/reversal_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/session_builder_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/tap_parts_card.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_feedback_banner.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_motion_effects.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const new({required this.lessonId, this.initialLesson, super.key});

  final String lessonId;
  final LessonContent? initialLesson;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen>
    with WidgetsBindingObserver, CandleReplay<LessonScreen> {
  static const _grader = DrillGrader();
  static const _catalog = LessonCatalog();

  LessonContent? _lesson;
  var _loading = true;
  var _missing = false;
  String? _error;
  var _step = 0;
  String? _pick;
  var _builderIndex = 0;
  final Map<String, String> _answers = <String, String>{};
  final Map<String, String> _predictions = {};
  DateTime? _startedAt;
  DateTime? _drillShownAt;
  var _finished = false;
  var _loggedStart = false;
  var _resumed = false;
  ChargeSchedule? _deliverySchedule;

  LessonStore get _store => LessonStore(ref.read(databaseProvider));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_boot());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(_persist());
    }
  }

  Future<void> _boot() async {
    try {
      final lesson =
          widget.initialLesson ?? await _catalog.lesson(widget.lessonId);
      if (!mounted) return;
      if (lesson == null) {
        setState(() {
          _loading = false;
          _missing = true;
        });
        return;
      }
      final store = _store;
      final saved = await store.loadSession(lesson.id);
      final started =
          await store.sessionStartedAt() ?? ref.read(clockProvider).now();
      var scheduleId = 'equity_delivery_discount_broker_v1';
      for (final drill in lesson.drills) {
        final id = drill.chargeScheduleId;
        if (id != null && id.isNotEmpty) {
          scheduleId = id;
          break;
        }
      }
      final schedule = await const ChargeCatalog().schedule(scheduleId);
      if (!mounted) return;
      setState(() {
        _lesson = lesson;
        _loading = false;
        _startedAt = started;
        _deliverySchedule = schedule;
        if (saved != null) {
          _resumed = true;
          _step = restoredStep(saved.stepIndex, lesson.stepCount);
          _answers
            ..clear()
            ..addAll(saved.answers);
          _predictions.addAll(saved.predictions);
          _pick = saved.pendingPick;
          final drill = _currentDrill(lesson);
          if (drill != null &&
              drill.type == 'PREDICT_REPLAY' &&
              _pick != null) {
            _predictions[drill.id] = _pick!;
          }
          _builderIndex = saved.builderIndex;
        }
      });
      if (saved == null) {
        await _logStart(lesson);
      }
      await _persist();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error.toString();
      });
    }
  }

  Future<void> _logStart(LessonContent lesson) async {
    if (_loggedStart) return;
    _loggedStart = true;
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.lessonStarted, <String, Object?>{
            'lesson_id': lesson.id,
            'module_id': lesson.moduleId,
          }),
        );
  }

  Future<void> _persist() async {
    final lesson = _lesson;
    if (lesson == null || _finished) return;
    final snapshot = LessonSnapshot(
      lessonId: lesson.id,
      stepIndex: _step,
      answers: Map<String, String>.from(_answers),
      predictions: Map.of(_predictions),
      pendingPick: _pick,
      builderIndex: _builderIndex,
    );
    final drill = _currentDrill(lesson);
    await _store.saveSession(
      snapshot: snapshot,
      route: AppRoutes.lesson(lesson.id),
      startedAt: _startedAt ?? ref.read(clockProvider).now(),
      drillId: drill?.id,
    );
  }

  LessonDrill? _currentDrill(LessonContent lesson) {
    if (_step < lesson.cards.length) return null;
    final index = _step - lesson.cards.length;
    if (index < 0 || index >= lesson.drills.length) return null;
    return lesson.drills[index];
  }

  DrillGrade? _grade(LessonDrill drill, String pick) {
    switch (drill.type) {
      case 'TAP_PART':
        return _grader.gradeTapPart(
          target: drill.target ?? 'body',
          picked: pick,
        );
      case 'CHOICE':
        return _grader.gradeChoice(
          options: drill.options,
          correctIndex: drill.correctIndex ?? 0,
          picked: int.tryParse(pick) ?? -1,
        );
      case 'TAP_CANDLE':
        final index = drill.correctIndex ?? 0;
        final kind = index < drill.options.length ? drill.options[index] : '';
        return _grader.gradeTapIndex(
          correctIndex: index,
          picked: int.tryParse(pick) ?? -1,
          answerLabel:
              'Candle ${String.fromCharCode(65 + index)} (${kindName(kind)})',
          tolerance: drill.tolerance,
        );
      case 'TAP_CHART':
      case 'TAP_PATTERN':
        return _grader.gradeTapIndex(
          correctIndex: drill.correctIndex ?? 0,
          picked: int.tryParse(pick) ?? -1,
          answerLabel: drill.answerLabel ?? 'The marked candle',
          tolerance: drill.tolerance,
        );
      case 'PREDICT_REPLAY':
        return _grader.gradePredict(
          picked: pick,
          entry: drill.candles.first.close,
          exit: drill.candles.last.close,
        );
      case 'CONCEPT_SORT':
        return _grader.gradeSort(
          expected: <String, String>{
            for (final item in drill.sortItems) item.id: item.category,
          },
          picked: decodeSort(pick),
          passThreshold:
              drill.passThreshold ??
              (drill.sortItems.isEmpty ? 0 : drill.sortItems.length - 1),
        );
      case 'CHARGES_CALCULATOR':
        final schedule = _deliverySchedule;
        final picked = double.tryParse(pick);
        if (schedule == null || picked == null) {
          return const DrillGrade(correct: false, answerLabel: 'Enter a price');
        }
        final expected = const ChargeCalculator().breakevenSellPrice(
          schedule: schedule,
          buyPrice: drill.buyPrice ?? 0,
          quantity: drill.quantity ?? 0,
        );
        return _grader.gradeNumber(
          expected: expected,
          picked: picked,
          tolerancePct: drill.tolerancePct ?? 0.02,
          answerLabel: '₹${expected.toStringAsFixed(2)}',
        );
      case 'CORPORATE_ACTION_SIM':
        final parts = pick.split('|');
        if (parts.length != 3) {
          return const DrillGrade(
            correct: false,
            answerLabel: 'Enter shares, price and value',
          );
        }
        return _grader.gradeCorporateAction(
          expectedShares: drill.expectedShares ?? 0,
          expectedPrice: drill.expectedPrice ?? 0,
          expectedValue: drill.expectedValue ?? 0,
          shares: int.tryParse(parts[0]) ?? -1,
          price: double.tryParse(parts[1]) ?? -1,
          value: double.tryParse(parts[2]) ?? -1,
          priceTolerancePct: drill.priceTolerancePct ?? 0.01,
        );
      default:
        return null;
    }
  }

  Future<void> _answer(String pick) async {
    final lesson = _lesson;
    final drill = lesson == null ? null : _currentDrill(lesson);
    if (lesson == null || drill == null || _pick != null) return;
    final grade = _grade(drill, pick);
    if (grade == null) return;
    final now = ref.read(clockProvider).now();
    final shown = _drillShownAt ?? now;
    setState(() {
      _pick = pick;
      if (drill.type == 'PREDICT_REPLAY') {
        _predictions[drill.id] = pick;
        startReplay(drill.candles.length - 1);
      }
      _answers[drill.id] = grade.correct ? 'correct' : 'wrong';
    });
    final store = _store;
    final analytics = ref.read(analyticsPipelineProvider);
    final attempts = await store.attemptCount(drill.id);
    await store.recordAttempt(
      drillId: drill.id,
      drillType: drill.type,
      moduleId: lesson.moduleId,
      passed: grade.correct,
      durationMs: now.difference(shown).inMilliseconds,
      attemptedAt: now,
    );
    await analytics.log(
      AnalyticsEvent(AnalyticsEvents.drillAnswered, <String, Object?>{
        'drill_type': drill.type,
        'module_id': lesson.moduleId,
        'source': 'lesson',
        'correct': grade.correct,
        'attempt_no': attempts + 1,
        'duration_ms': now.difference(shown).inMilliseconds,
      }),
    );
    if (mounted) await _persist();
  }

  Future<void> _next() async {
    if (replaying) return;
    final lesson = _lesson;
    if (lesson == null) return;
    if (_step + 1 >= lesson.stepCount) {
      await _finish(lesson);
      return;
    }
    setState(() {
      _step += 1;
      final drill = _currentDrill(lesson);
      _pick = drill == null ? null : _predictions[drill.id];
      _resumed = false;
      _drillShownAt = ref.read(clockProvider).now();
    });
    await _persist();
  }

  Future<void> _back() async {
    if (_step == 0 || replaying) return;
    setState(() {
      _step -= 1;
      final drill = _lesson == null ? null : _currentDrill(_lesson!);
      _pick = drill == null ? null : _restoredPick(drill);
    });
    await _persist();
  }

  String? _restoredPick(LessonDrill drill) {
    final result = _answers[drill.id];
    if (result == null) return null;
    if (drill.type == 'TAP_PART') {
      return result == 'correct' ? drill.target : _wrongPart(drill.target);
    }
    if (drill.type == 'PREDICT_REPLAY') return _predictions[drill.id];
    if (drill.type == 'CONCEPT_SORT' ||
        drill.type == 'CHARGES_CALCULATOR' ||
        drill.type == 'CORPORATE_ACTION_SIM') {
      return result;
    }
    if (result == 'correct') return '${drill.correctIndex ?? 0}';
    final correct = drill.correctIndex ?? 0;
    return correct == 0 ? '1' : '0';
  }

  String _wrongPart(String? target) {
    return target == 'body' ? 'upper' : 'body';
  }

  Future<void> _finish(LessonContent lesson) async {
    final snapshot = LessonSnapshot(
      lessonId: lesson.id,
      stepIndex: _step,
      answers: _answers,
    );
    final score = snapshot.scorePct(lesson.drills.length);
    final now = ref.read(clockProvider).now();
    final started = _startedAt ?? now;
    await _store.completeLesson(
      lessonId: lesson.id,
      moduleId: lesson.moduleId,
      scorePct: score,
      completedAt: now,
    );
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.lessonCompleted, <String, Object?>{
            'lesson_id': lesson.id,
            'module_id': lesson.moduleId,
            'score_pct': score,
            'duration_s': now.difference(started).inSeconds,
          }),
        );
    final progress = ProgressStore(ref.read(databaseProvider));
    final lessonCount = ref
        .read(appConfigProvider)
        .curriculum
        .modules
        .firstWhere((module) => module.id == lesson.moduleId)
        .lessonCount;
    final before = await progress.module(
      lesson.moduleId,
      lessonCount: lessonCount,
    );
    await progress.syncModule(
      moduleId: lesson.moduleId,
      lessonCount: lessonCount,
      now: now,
    );
    final after = await progress.module(
      lesson.moduleId,
      lessonCount: lessonCount,
    );
    if (after.lessonsComplete && !before.lessonsComplete) {
      await ref
          .read(analyticsPipelineProvider)
          .log(
            AnalyticsEvent(AnalyticsEvents.moduleCompleted, <String, Object?>{
              'module_id': lesson.moduleId,
              'mastered': after.mastered,
            }),
          );
    }
    ref.read(progressTickProvider.notifier).bump();
    if (!mounted) return;
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.go(
        after.lessonsComplete
            ? AppRoutes.moduleComplete(lesson.moduleId)
            : AppRoutes.module(lesson.moduleId),
      );
      return;
    }
    setState(() => _finished = true);
  }

  Future<void> _exit() async {
    final lesson = _lesson;
    if (lesson != null && !_finished) {
      await _persist();
      await ref
          .read(analyticsPipelineProvider)
          .log(
            AnalyticsEvent(AnalyticsEvents.lessonExited, <String, Object?>{
              'lesson_id': lesson.id,
              'step_index': _step,
            }),
          );
    }
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.learn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    if (_loading) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: Center(
          child: Text(
            'This lesson could not be opened.',
            style: context.rlText.body,
          ),
        ),
      );
    }
    if (_missing || _lesson == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: Center(
          child: Text(
            'This lesson is not in the bundled pack yet.',
            style: context.rlText.body,
          ),
        ),
      );
    }
    final lesson = _lesson!;
    if (_finished) {
      final score = LessonSnapshot(
        lessonId: lesson.id,
        stepIndex: _step,
        answers: _answers,
      ).scorePct(lesson.drills.length);
      return Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(context.rlSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Lesson complete', style: context.rlText.titleLg),
                SizedBox(height: context.rlSpacing.sm),
                Text(
                  lesson.outcome,
                  style: context.rlText.body.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                SizedBox(height: context.rlSpacing.md),
                Text('Score $score%', style: context.rlText.number),
                const Spacer(),
                RlPrimaryButton(
                  label: 'Done',
                  icon: true,
                  onPressed: () => context.go(AppRoutes.learn),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final isCard = _step < lesson.cards.length;
    final card = isCard ? lesson.cards[_step] : null;
    final drill = isCard ? null : lesson.drills[_step - lesson.cards.length];
    final answered = _pick != null && !replaying;
    final grade = drill != null && answered ? _grade(drill, _pick!) : null;
    final total = lesson.stepCount;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: '${lesson.moduleId} · Lesson ${lesson.index}',
              subtitle: lesson.title,
              onBack: _exit,
              progress: (_step + 1) / total,
              trailing: RlIconButton(
                asset: RlIcons.close,
                onPressed: _exit,
                semanticLabel: 'Close',
              ),
            ),
            Expanded(
              child: RlEnter(
                key: ValueKey(_step),
                duration: RLMotion.paneEnter,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    context.rlSpacing.xl,
                    context.rlSpacing.xs,
                    context.rlSpacing.xl,
                    context.rlSpacing.sm,
                  ),
                  children: [
                    if (_resumed) ...[
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: colors.brandOverlaySubtle,
                          borderRadius: BorderRadius.circular(
                            context.rlRadii.lg,
                          ),
                          border: Border.all(color: colors.brandBorder),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.rlSpacing.md,
                            vertical: context.rlSpacing.sm,
                          ),
                          child: Text(
                            'Resumed where you left off',
                            style: context.rlText.label.copyWith(
                              color: colors.brandSoft,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: context.rlSpacing.md),
                    ],
                    if (card != null) ...[
                      Text(
                        card.kicker,
                        style: context.rlText.overline.copyWith(
                          color: colors.brandSoft,
                        ),
                      ),
                      SizedBox(height: context.rlSpacing.xs),
                      Text(card.title, style: context.rlText.titleLg),
                      SizedBox(height: context.rlSpacing.md),
                      if (card.kind == 'sessionBuilder')
                        SessionBuilderCard(
                          seed: card.seed ?? 5150,
                          initialIndex: _builderIndex,
                          onIndexChanged: (index) {
                            _builderIndex = index;
                            unawaited(_persist());
                          },
                        ),
                      if (card.kind == 'tapParts')
                        TapPartsCard(
                          candle:
                              card.candle ??
                              const DrillCandle(
                                open: 102,
                                high: 114,
                                low: 94,
                                close: 109,
                              ),
                        ),
                      if (card.kind == 'momentum') const MomentumCard(),
                      if (card.kind == 'reversal') const ReversalCard(),
                      if (card.kind == 'context') const ContextCard(),
                      if (card.kind == 'concept') ConceptCard(card: card),
                      if (card.kind == 'orderFlow') OrderFlowCard(card: card),
                    ],
                    if (drill != null) ...[
                      Text(
                        'DRILL ${_step - lesson.cards.length + 1} OF ${lesson.drills.length}',
                        style: context.rlText.overline.copyWith(
                          color: colors.brandSoft,
                        ),
                      ),
                      SizedBox(height: context.rlSpacing.xs),
                      Text(drill.prompt, style: context.rlText.title),
                      SizedBox(height: context.rlSpacing.md),
                      _drillBody(drill),
                      if (grade != null) ...[
                        SizedBox(height: context.rlSpacing.sm),
                        RlFeedbackBanner(
                          correct: grade.correct,
                          why: drill.why,
                          answerLabel: grade.answerLabel,
                        ),
                      ],
                    ],
                  ],
                ),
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
                children: [
                  if (_step > 0) ...[
                    SizedBox(
                      width: RLLessonDims.backButtonWidth,
                      child: RlSecondaryButton(
                        label: 'Back',
                        onPressed: replaying ? null : _back,
                      ),
                    ),
                    SizedBox(width: context.rlSpacing.sm),
                  ],
                  Expanded(
                    child: RlPrimaryButton(
                      label: isCard
                          ? (_step + 1 == lesson.cards.length
                                ? 'Start drills'
                                : 'Next')
                          : replaying
                          ? 'Replaying…'
                          : (!answered
                                ? 'Answer to continue'
                                : _step + 1 >= total
                                ? 'Finish lesson'
                                : 'Next'),
                      icon: true,
                      enabled: isCard || answered,
                      onPressed: isCard || answered ? _next : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drillBody(LessonDrill drill) {
    switch (drill.type) {
      case 'TAP_PART':
        return TapPartDrill(
          candle:
              drill.candle ??
              const DrillCandle(open: 109, high: 113, low: 95, close: 103),
          target: drill.target ?? 'lower',
          picked: _pick,
          onPick: (part) => unawaited(_answer(part)),
        );
      case 'CHOICE':
        return Column(
          children: [
            DrillVisual(visual: drill.visual, strip: drill.strip),
            if (drill.visual != null || drill.strip != null)
              SizedBox(height: context.rlSpacing.sm),
            RlOptionList(
              options: drill.options,
              correctIndex: drill.correctIndex ?? 0,
              pickedIndex: _pick == null ? null : int.tryParse(_pick!),
              onPick: (index) => unawaited(_answer('$index')),
            ),
          ],
        );
      case 'TAP_CANDLE':
        return TapCandleDrill(
          options: drill.options,
          correctIndex: drill.correctIndex ?? 0,
          pickedIndex: _pick == null ? null : int.tryParse(_pick!),
          onPick: (index) => unawaited(_answer('$index')),
        );
      case 'TAP_CHART':
      case 'TAP_PATTERN':
        final candles = candlesForDrill(drill);
        final picked = _pick == null ? null : int.tryParse(_pick!);
        final correct = drill.correctIndex ?? 0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: context.rlColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(context.rlRadii.xxl),
                border: Border.all(color: context.rlColors.borderSubtle),
              ),
              child: RlStripChart(
                candles: candles,
                pickedIndex: picked != null && picked != correct
                    ? picked
                    : null,
                answerIndex: picked == null ? null : correct,
                onPick: picked == null
                    ? (index) => unawaited(_answer('$index'))
                    : null,
              ),
            ),
            if (picked == null) ...[
              SizedBox(height: context.rlSpacing.sm),
              Text(
                'Tap a candle on the chart.',
                style: context.rlText.caption.copyWith(
                  color: context.rlColors.textMuted,
                ),
              ),
            ],
          ],
        );
      case 'PREDICT_REPLAY':
        return PredictReplayDrill(
          drill: drill,
          revealed: replaying
              ? revealed
              : _pick == null
              ? 0
              : drill.candles.length - 1,
          picked: _pick,
          onPick: (value) => unawaited(_answer(value)),
        );
      case 'CONCEPT_SORT':
        return ConceptSortDrill(
          drill: drill,
          locked: _pick != null,
          onSubmit: (value) => unawaited(_answer(value)),
        );
      case 'CHARGES_CALCULATOR':
        final schedule = _deliverySchedule;
        if (schedule == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return ChargesCalculatorDrill(
          drill: drill,
          schedule: schedule,
          locked: _pick != null,
          onSubmit: (value) => unawaited(_answer(value)),
        );
      case 'CORPORATE_ACTION_SIM':
        return CorporateActionDrill(
          drill: drill,
          locked: _pick != null,
          onSubmit: (value) => unawaited(_answer(value)),
        );
      default:
        return Text(
          'This drill type arrives with a later lesson.',
          style: context.rlText.bodySm,
        );
    }
  }
}
