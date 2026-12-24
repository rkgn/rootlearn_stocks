import 'dart:async';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_lesson_dims.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/application/progress_providers.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_catalog.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/drill_visual.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_feedback_banner.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class MasteryScreen extends ConsumerStatefulWidget {
  const new({required this.moduleId, this.initialPack, super.key});

  final String moduleId;
  final ModulePack? initialPack;

  @override
  ConsumerState<MasteryScreen> createState() => _MasteryScreenState();
}

class _MasteryScreenState extends ConsumerState<MasteryScreen> {
  ModulePack? _pack;
  var _index = 0;
  int? _pick;
  var _score = 0;
  int? _result;
  var _loggedStart = false;

  @override
  void initState() {
    super.initState();
    _pack = widget.initialPack;
    if (_pack == null) {
      unawaited(_load());
    } else {
      unawaited(_logStart());
    }
  }

  Future<void> _load() async {
    final pack = await const LessonCatalog().modulePack(widget.moduleId);
    if (!mounted) return;
    setState(() => _pack = pack);
    await _logStart();
  }

  Future<void> _logStart() async {
    if (_loggedStart || _pack == null) return;
    _loggedStart = true;
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.masteryStarted, <String, Object?>{
            'module_id': widget.moduleId,
          }),
        );
  }

  Future<void> _skip() async {
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.masteryFinished, <String, Object?>{
            'module_id': widget.moduleId,
            'score': _score,
            'passed': false,
            'skipped': true,
          }),
        );
    if (!mounted) return;
    context.go(AppRoutes.module(widget.moduleId));
  }

  Future<void> _next(MasteryQuestion question) async {
    final pick = _pick;
    if (pick == null) return;
    final nextScore = _score + (pick == question.correctIndex ? 1 : 0);
    final questions = _pack!.mastery;
    if (_index + 1 >= questions.length) {
      final passed = nextScore >= _pack!.passScore;
      final now = ref.read(clockProvider).now();
      await ProgressStore(ref.read(databaseProvider)).recordMastery(
        moduleId: widget.moduleId,
        score: nextScore,
        lessonCount: _pack!.lessonCount,
        now: now,
      );
      await ref
          .read(analyticsPipelineProvider)
          .log(
            AnalyticsEvent(AnalyticsEvents.masteryFinished, <String, Object?>{
              'module_id': widget.moduleId,
              'score': nextScore,
              'passed': passed,
              'skipped': false,
            }),
          );
      if (passed) {
        final snapshot = await ProgressStore(ref.read(databaseProvider))
            .module(widget.moduleId, lessonCount: _pack!.lessonCount);
        if (snapshot.lessonsComplete) {
          await ref
              .read(analyticsPipelineProvider)
              .log(
                AnalyticsEvent(
                  AnalyticsEvents.moduleCompleted,
                  <String, Object?>{
                    'module_id': widget.moduleId,
                    'mastered': true,
                  },
                ),
              );
        }
      }
      ref.read(progressTickProvider.notifier).bump();
      if (!mounted) return;
      setState(() {
        _score = nextScore;
        _result = nextScore;
      });
      return;
    }
    setState(() {
      _score = nextScore;
      _index += 1;
      _pick = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final pack = _pack;
    if (pack == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final result = _result;
    if (result != null) {
      return _MasteryResult(
        score: result,
        questionCount: pack.mastery.length,
        passScore: pack.passScore,
        onRetry: () => setState(() {
          _result = null;
          _index = 0;
          _pick = null;
          _score = 0;
        }),
        onBack: () async {
          final snapshot = await ProgressStore(ref.read(databaseProvider))
              .module(widget.moduleId, lessonCount: pack.lessonCount);
          if (!context.mounted) return;
          context.go(
            snapshot.lessonsComplete
                ? AppRoutes.moduleComplete(widget.moduleId)
                : AppRoutes.module(widget.moduleId),
          );
        },
      );
    }
    final question = pack.mastery[_index];
    final answered = _pick != null;
    final correct = answered && _pick == question.correctIndex;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: '${pack.moduleId} · Optional mastery check',
              subtitle:
                  'Question ${_index + 1} of ${pack.mastery.length} · pass at ${pack.passScore}/${pack.mastery.length}',
              onBack: _skip,
              progress: (_index + 1) / pack.mastery.length,
              trailing: TextButton(
                onPressed: _skip,
                child: Text(
                  'Skip',
                  style: context.rlText.caption.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  context.rlSpacing.xl,
                  context.rlSpacing.xs,
                  context.rlSpacing.xl,
                  context.rlSpacing.sm,
                ),
                children: [
                  Text(question.prompt, style: context.rlText.title),
                  SizedBox(height: context.rlSpacing.md),
                  DrillVisual(visual: question.visual, strip: question.strip),
                  SizedBox(height: context.rlSpacing.sm),
                  RlOptionList(
                    options: question.options,
                    correctIndex: question.correctIndex,
                    pickedIndex: _pick,
                    onPick: (index) {
                      if (_pick != null) return;
                      setState(() => _pick = index);
                    },
                  ),
                  if (answered) ...[
                    SizedBox(height: context.rlSpacing.sm),
                    RlFeedbackBanner(
                      correct: correct,
                      why: question.why,
                      answerLabel: question.answerLabel,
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
                context.rlSpacing.xs,
              ),
              child: RlPrimaryButton(
                label: !answered
                    ? 'Answer to continue'
                    : _index + 1 >= pack.mastery.length
                    ? 'See result'
                    : 'Next question',
                icon: true,
                enabled: answered,
                onPressed: answered ? () => unawaited(_next(question)) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MasteryResult extends StatelessWidget {
  const new({
    required this.score,
    required this.questionCount,
    required this.passScore,
    required this.onRetry,
    required this.onBack,
  });

  final int score;
  final int questionCount;
  final int passScore;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final passed = score >= passScore;
    final pct = questionCount == 0
        ? 0
        : ((passScore / questionCount) * 100).round();
    final colors = context.rlColors;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xxl,
            context.rlSpacing.xl,
            context.rlSpacing.xxl,
            context.rlSpacing.md,
          ),
          child: Column(
            children: [
              const Spacer(),
              RlProgressRing(
                value: questionCount == 0 ? 0 : score / questionCount,
                size: RLLessonDims.masteryRing,
                stroke: RLLessonDims.masteryRingStroke,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '$score',
                            style: context.rlText.display,
                          ),
                          TextSpan(
                            text: '/$questionCount',
                            style: context.rlText.title.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${questionCount == 0 ? 0 : ((score / questionCount) * 100).round()}%',
                      style: context.rlText.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.rlSpacing.xl),
              Text(
                passed ? 'Mastery check passed' : 'Almost there',
                textAlign: TextAlign.center,
                style: context.rlText.titleLg.copyWith(
                  color: passed ? colors.brandSoft : colors.textPrimary,
                ),
              ),
              SizedBox(height: context.rlSpacing.sm),
              Text(
                passed
                    ? 'You scored at least $passScore of $questionCount ($pct%). A pass marks this module Completed · Mastered.'
                    : 'Pass mark is $passScore of $questionCount ($pct%). Review the lessons you found tricky and try again, or skip. Nothing is locked.',
                textAlign: TextAlign.center,
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const Spacer(),
              if (!passed) ...[
                RlSecondaryButton(label: 'Try again', onPressed: onRetry),
                SizedBox(height: context.rlSpacing.sm),
              ],
              RlPrimaryButton(
                label: 'Back to module',
                icon: true,
                onPressed: onBack,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
