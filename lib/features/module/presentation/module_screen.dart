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
import 'package:rootlearn_stocks/core/utils/plural.dart';
import 'package:rootlearn_stocks/features/lesson/application/progress_providers.dart';
import 'package:rootlearn_stocks/features/lesson/data/lesson_catalog.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_completed_pill.dart';
import 'package:rootlearn_stocks/ui/rl_home_cards.dart';
import 'package:rootlearn_stocks/ui/rl_lesson_row.dart';
import 'package:rootlearn_stocks/ui/rl_module_row.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class ModuleScreen extends ConsumerStatefulWidget {
  const new({required this.moduleId, this.initialPack, super.key});

  final String moduleId;
  final ModulePack? initialPack;

  @override
  ConsumerState<ModuleScreen> createState() => _ModuleScreenState();
}

class _ModuleScreenState extends ConsumerState<ModuleScreen> {
  ModulePack? _pack;
  CurriculumIndexModule? _outline;
  var _logged = false;
  var _loaded = false;

  @override
  void initState() {
    super.initState();
    _pack = widget.initialPack;
    if (_pack != null) _loaded = true;
    unawaited(_load());
    unawaited(_logOpen());
  }

  Future<void> _load() async {
    try {
      const catalog = LessonCatalog();
      final pack = _pack ?? await catalog.modulePack(widget.moduleId);
      final index = await catalog.curriculum();
      CurriculumIndexModule? outline;
      if (index != null) {
        for (final module in index.modules) {
          if (module.id == widget.moduleId) outline = module;
        }
      }
      if (!mounted) return;
      setState(() {
        _pack = pack;
        _outline = outline;
        _loaded = true;
      });
    } on Object {
      if (!mounted) return;
      setState(() => _loaded = true);
    }
  }

  Future<void> _logOpen() async {
    if (_logged) return;
    _logged = true;
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.moduleOpened, <String, Object?>{
            'module_id': widget.moduleId,
            'source': 'learn',
          }),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final pack = _pack;
    if (!_loaded) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (pack == null) {
      return _outlineScreen(context);
    }
    final progress = ref.watch(learningSnapshotProvider);
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: progress.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(
            child: Text(
              'Progress could not be loaded.',
              style: context.rlText.body,
            ),
          ),
          data: (learning) {
            final snapshot =
                learning.modules[widget.moduleId] ??
                ModuleSnapshot(
                  moduleId: widget.moduleId,
                  completedLessonIds: const <String>{},
                  lessonCount: pack.lessonCount,
                );
            final done = snapshot.doneCount;
            final allDone = snapshot.lessonsComplete;
            final mastery = snapshot.bestMasteryScore;
            final questionCount = pack.mastery.length;
            final pass = pack.passScore;
            final masteryDetail = mastery == null
                ? 'Never required. Skip it any time.'
                : 'Best score: $mastery/$questionCount${mastery >= pass ? ' · Passed' : ' · Try again any time'}';
            return Column(
              children: [
                RlTopBar(
                  title: '${pack.moduleId} · ${pack.title}',
                  subtitle:
                      '${countLabel(pack.lessonCount, 'lesson', 'lessons')} · all open',
                  onBack: () => context.go(AppRoutes.learn),
                ),
                if (allDone)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      context.rlSpacing.xl,
                      0,
                      context.rlSpacing.xl,
                      context.rlSpacing.xs,
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: RlCompletedPill(
                        label: snapshot.mastered
                            ? 'Completed · Mastered'
                            : 'Completed',
                      ),
                    ),
                  ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      context.rlSpacing.xl,
                      context.rlSpacing.xs,
                      context.rlSpacing.xl,
                      context.rlSpacing.lg,
                    ),
                    children: [
                      Row(
                        children: [
                          RlProgressRing(
                            value: done / pack.lessonCount,
                            size: RLLessonDims.moduleRing,
                            stroke: RLLessonDims.moduleRingStroke,
                            child: Text(
                              '$done/${pack.lessonCount}',
                              style: context.rlText.numberSm,
                            ),
                          ),
                          SizedBox(width: context.rlSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'STORY',
                                  style: context.rlText.overline.copyWith(
                                    color: colors.brandSoft,
                                  ),
                                ),
                                SizedBox(height: context.rlSpacing.xxs),
                                Text(
                                  pack.storyBeat ?? 'The tip says “Strong bullish engulfing on daily.” What is that candle actually saying about buyers vs sellers?',
                                  style: context.rlText.titleSm,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: context.rlSpacing.md),
                      Row(
                        children: [
                          Text('Lessons', style: context.rlText.title),
                          SizedBox(width: context.rlSpacing.sm),
                          Expanded(
                            child: Text(
                              'Open any lesson, in any order',
                              textAlign: TextAlign.end,
                              style: context.rlText.caption.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      RlPathColumn(
                        children: [
                          for (final lesson in pack.lessons)
                            RlLessonRow(
                              index: lesson.index,
                              title: lesson.title,
                              detail:
                                  '${countLabel(lesson.cards.length, 'interactive card', 'interactive cards')} · ${countLabel(lesson.drills.length, 'drill', 'drills')}',
                              completed: snapshot.completedLessonIds.contains(
                                lesson.id,
                              ),
                              onTap: () =>
                                  context.push(AppRoutes.lesson(lesson.id)),
                            ),
                        ],
                      ),
                      SizedBox(height: context.rlSpacing.md),
                      if (pack.mastery.isNotEmpty)
                        RlMasteryCard(
                          detail: masteryDetail,
                          onTap: () =>
                              context.push(AppRoutes.mastery(widget.moduleId)),
                        ),
                      if (allDone) ...[
                        SizedBox(height: context.rlSpacing.md),
                        RlPrimaryButton(
                          label: 'See module completion',
                          icon: true,
                          onPressed: () => context.push(
                            AppRoutes.moduleComplete(widget.moduleId),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _outlineScreen(BuildContext context) {
    final colors = context.rlColors;
    final config = ref.watch(appConfigProvider);
    final module = config.curriculum.modules.firstWhere(
      (item) => item.id == widget.moduleId,
      orElse: () => config.curriculum.modules.first,
    );
    final outline = _outline;
    final titles = outline?.lessonTitles ?? const <String>[];
    final ids = outline?.lessonIds ?? const <String>[];
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: '${module.id} · ${module.title}',
              subtitle:
                  '${countLabel(module.lessonCount, 'lesson', 'lessons')} · all open',
              onBack: () => context.go(AppRoutes.learn),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  context.rlSpacing.xl,
                  context.rlSpacing.xs,
                  context.rlSpacing.xl,
                  context.rlSpacing.lg,
                ),
                children: [
                  Text(
                    'Open any lesson, in any order. Nothing is locked.',
                    style: context.rlText.bodySm.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.md),
                  RlPathColumn(
                    children: [
                      for (var i = 0; i < module.lessonCount; i++)
                        RlLessonRow(
                          index: i + 1,
                          title: i < titles.length
                              ? titles[i]
                              : 'Lesson ${i + 1}',
                          detail: 'Opens this lesson',
                          onTap: () {
                            final lessonId = i < ids.length
                                ? ids[i]
                                : '${module.id.toLowerCase()}-l${i + 1}';
                            unawaited(context.push(AppRoutes.lesson(lessonId)));
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
