import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/core/utils/plural.dart';
import 'package:rootlearn_stocks/features/lesson/application/progress_providers.dart';
import 'package:rootlearn_stocks/features/onboarding/application/onboarding_controller.dart';
import 'package:rootlearn_stocks/ui/rl_home_cards.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_logo.dart';
import 'package:rootlearn_stocks/ui/rl_module_row.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';
import 'package:rootlearn_stocks/ui/rl_streak_chip.dart';

class LearnScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.rlColors;
    final config = ref.watch(appConfigProvider);
    final snapshot = ref.watch(learningSnapshotProvider);
    final onboarding = ref.watch(onboardingControllerProvider);
    return snapshot.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text(
          'Progress could not be loaded.',
          style: context.rlText.body,
        ),
      ),
      data: (learning) {
        final modules = config.curriculum.modules;
        final total = config.curriculum.totalLessons;
        final done = learning.completedLessons;
        final completedIds = <String>[
          for (final module in modules)
            if ((learning.modules[module.id]?.doneCount ?? 0) >=
                module.lessonCount)
              module.id,
        ];
        final chapters = completedIds.length;
        final suggested = onboarding.asData?.value.suggestedStartModuleId;
        final recommended =
            suggested ??
            modules
                .where(
                  (module) =>
                      (learning.modules[module.id]?.doneCount ?? 0) <
                      module.lessonCount,
                )
                .map((module) => module.id)
                .followedBy(const <String>['M1'])
                .first;
        return ListView(
          padding: EdgeInsets.only(bottom: context.rlSpacing.xxl),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.rlSpacing.lg,
                context.rlSpacing.xs,
                context.rlSpacing.lg,
                context.rlSpacing.sm,
              ),
              child: Row(
                children: [
                  const RlWordmark(),
                  const Spacer(),
                  RlStreakChip(days: learning.streakDays),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.rlSpacing.lg,
                context.rlSpacing.xs,
                context.rlSpacing.lg,
                context.rlSpacing.md,
              ),
              child: Row(
                children: [
                  RlProgressRing(
                    value: total == 0 ? 0 : done / total,
                    size: RLComponents.homeRing,
                    stroke: RLComponents.homeRingStroke,
                    child: Text(
                      '${total == 0 ? 0 : ((done / total) * 100).round()}%',
                      style: context.rlText.titleSm,
                    ),
                  ),
                  SizedBox(width: context.rlSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome', style: context.rlText.titleLg),
                        SizedBox(height: context.rlSpacing.xxs),
                        Text(
                          '$done of ${countLabel(total, 'lesson', 'lessons')} done · ${countLabel(chapters, 'chapter', 'chapters')} completed',
                          style: context.rlText.bodySm.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                        if (completedIds.isNotEmpty) ...[
                          SizedBox(height: context.rlSpacing.sm),
                          Wrap(
                            spacing: context.rlSpacing.xs,
                            children: [
                              for (final id in completedIds)
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: colors.brandOverlaySubtle,
                                    borderRadius: context.rlRadii.pillRadius,
                                    border: Border.all(
                                      color: colors.brandBorder,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: context.rlSpacing.sm,
                                      vertical: context.rlSpacing.xxs,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        RlIcon(
                                          asset: RlIcons.check,
                                          size: RLIconSize.xs,
                                          color: colors.brandSoft,
                                        ),
                                        SizedBox(width: context.rlSpacing.xs),
                                        Text(
                                          id,
                                          style: context.rlText.caption
                                              .copyWith(
                                                color: colors.brandSoft,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.rlSpacing.lg),
              child: RlDailyChallengeCard(
                title: 'Today: timeframes, volume & OI',
                detail: learning.streakDays > 0
                    ? 'Keeps your ${countLabel(learning.streakDays, 'day', 'days')} streak alive'
                    : 'Three drills to start today’s streak',
                onTap: () => context.go(AppRoutes.daily),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.rlSpacing.lg,
                context.rlSpacing.lg,
                context.rlSpacing.lg,
                context.rlSpacing.xs,
              ),
              child: Row(
                children: [
                  Text('All chapters', style: context.rlText.title),
                  SizedBox(width: context.rlSpacing.sm),
                  Expanded(
                    child: Text(
                      'Open any one, in any order',
                      textAlign: TextAlign.end,
                      style: context.rlText.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.rlSpacing.lg),
              child: RlPathColumn(
                amber: true,
                children: [
                  for (var i = 0; i < modules.length; i++) ...[
                    if (i > 0 && modules[i].phase != modules[i - 1].phase)
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          context.rlSpacing.giant,
                          context.rlSpacing.sm,
                          0,
                          context.rlSpacing.xs,
                        ),
                        child: Row(
                          children: [
                            Text(
                              'F&O, OPTIONS & THE TIP',
                              style: context.rlText.overline.copyWith(
                                color: colors.textMuted,
                              ),
                            ),
                            SizedBox(width: context.rlSpacing.sm),
                            Expanded(
                              child: Divider(color: colors.borderSubtle),
                            ),
                          ],
                        ),
                      ),
                    RlModuleRow(
                      moduleId: modules[i].id,
                      title: modules[i].title,
                      lessonCount: modules[i].lessonCount,
                      doneCount:
                          learning.modules[modules[i].id]?.doneCount ?? 0,
                      recommended: modules[i].id == recommended,
                      suggested:
                          suggested != null && modules[i].id == suggested,
                      statusLabel:
                          learning.modules[modules[i].id]?.mastered == true
                          ? 'Completed · Mastered'
                          : learning.modules[modules[i].id]?.lessonsComplete ==
                                true
                          ? 'Completed'
                          : null,
                      onTap: () => unawaited(
                        context.push(AppRoutes.module(modules[i].id)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
