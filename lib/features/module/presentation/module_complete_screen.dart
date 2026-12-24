import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/lesson/application/progress_providers.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_completion_badge.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class ModuleCompleteScreen extends ConsumerWidget {
  const new({required this.moduleId, super.key});

  final String moduleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.rlColors;
    final progress = ref.watch(learningSnapshotProvider);
    final config = ref.watch(appConfigProvider);
    final module = config.curriculum.modules.firstWhere(
      (item) => item.id == moduleId,
      orElse: () => config.curriculum.modules.first,
    );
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
                learning.modules[moduleId] ??
                ModuleSnapshot(
                  moduleId: moduleId,
                  completedLessonIds: const <String>{},
                  lessonCount: module.lessonCount,
                );
            final mastery = snapshot.bestMasteryScore;
            return Padding(
              padding: EdgeInsets.fromLTRB(
                context.rlSpacing.xxl,
                context.rlSpacing.sm,
                context.rlSpacing.xxl,
                context.rlSpacing.sm,
              ),
              child: Column(
                children: [
                  const Spacer(),
                  const RlCompletionBadge(),
                  SizedBox(height: context.rlSpacing.xl),
                  Text(
                    'MODULE ${module.id}',
                    style: context.rlText.overline.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.xs),
                  Text(
                    module.title,
                    textAlign: TextAlign.center,
                    style: context.rlText.titleLg,
                  ),
                  SizedBox(height: context.rlSpacing.sm),
                  Text(
                    snapshot.statusLabel,
                    style: context.rlText.titleSm.copyWith(
                      color: colors.brandSoft,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.sm),
                  Text(
                    module.id == 'M1'
                        ? 'You can now explain shares, accounts, settlement, charges and corporate actions in plain words, and tell investing apart from trading and gambling.'
                        : "You can now decode a candle's buyer–seller battle in plain words, and judge it by its location instead of trusting the shape alone.",
                    textAlign: TextAlign.center,
                    style: context.rlText.bodySm.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.md),
                  Wrap(
                    spacing: context.rlSpacing.xs,
                    runSpacing: context.rlSpacing.xs,
                    alignment: WrapAlignment.center,
                    children: [
                      for (var i = 1; i <= module.lessonCount; i++)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.brandOverlaySubtle,
                            borderRadius: context.rlRadii.pillRadius,
                            border: Border.all(color: colors.brandBorder),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.rlSpacing.sm,
                              vertical: context.rlSpacing.xs,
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
                                  'Lesson $i',
                                  style: context.rlText.caption.copyWith(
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
                  if (mastery != null) ...[
                    SizedBox(height: context.rlSpacing.sm),
                    Text(
                      'Optional mastery check: $mastery/${module.id == 'M1' ? 10 : 6}',
                      style: context.rlText.caption.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (mastery == null) ...[
                    RlSecondaryButton(
                      label: 'Take the optional mastery check',
                      onPressed: () =>
                          context.push(AppRoutes.mastery(moduleId)),
                    ),
                    SizedBox(height: context.rlSpacing.sm),
                  ],
                  RlPrimaryButton(
                    label: 'Back to Home',
                    icon: true,
                    glow: true,
                    onPressed: () => context.go(AppRoutes.learn),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
