import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/core/utils/plural.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';

class RlModuleRow extends StatelessWidget {
  const new({
    required this.moduleId,
    required this.title,
    required this.lessonCount,
    required this.doneCount,
    this.recommended = false,
    this.suggested = false,
    this.statusLabel,
    this.onTap,
    super.key,
  });

  final String moduleId;
  final String title;
  final int lessonCount;
  final int doneCount;
  final bool recommended;
  final bool suggested;
  final String? statusLabel;
  final VoidCallback? onTap;

  bool get _complete => lessonCount > 0 && doneCount >= lessonCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final progress = lessonCount == 0 ? 0.0 : doneCount / lessonCount;
    return Semantics(
      button: onTap != null,
      label: '$moduleId $title',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.rlSpacing.sm),
          child: Row(
            children: [
              _ModuleNode(
                label: moduleId.replaceFirst('M', ''),
                complete: _complete,
                recommended: recommended,
              ),
              SizedBox(width: context.rlSpacing.md),
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(context.rlRadii.xl),
                    gradient: recommended
                        ? LinearGradient(
                            colors: [
                              colors.brandOverlaySubtle,
                              colors.bg.withValues(alpha: 0),
                            ],
                          )
                        : null,
                  ),
                  child: Padding(
                    padding: recommended
                        ? EdgeInsets.symmetric(
                            horizontal: context.rlSpacing.sm,
                            vertical: context.rlSpacing.sm,
                          )
                        : EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: context.rlSpacing.xs,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              moduleId,
                              style: context.rlText.micro.copyWith(
                                color: colors.textMuted,
                              ),
                            ),
                            if (recommended)
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colors.brandBright,
                                  borderRadius: BorderRadius.circular(
                                    context.rlRadii.sm,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.rlSpacing.xs,
                                    vertical: context.rlSpacing.xxs,
                                  ),
                                  child: Text(
                                    suggested
                                        ? 'SUGGESTED START'
                                        : 'RECOMMENDED NEXT',
                                    style: context.rlText.badge.copyWith(
                                      color: colors.textOnBrand,
                                    ),
                                  ),
                                ),
                              ),
                            if (_complete)
                              Text(
                                statusLabel ?? 'COMPLETED',
                                style: context.rlText.badge.copyWith(
                                  color: colors.brandSoft,
                                ),
                              ),
                          ],
                        ),
                        Text(
                          title,
                          style: context.rlText.buttonSecondary.copyWith(
                            color: context.rlColors.textPrimary,
                          ),
                        ),
                        Text(
                          doneCount > 0 && !_complete
                              ? '${countLabel(lessonCount, 'lesson', 'lessons')} · $doneCount done'
                              : countLabel(lessonCount, 'lesson', 'lessons'),
                          style: context.rlText.caption.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_complete)
                RlIcon(
                  asset: RlIcons.arrow,
                  size: RLIconSize.sm,
                  color: colors.textMuted,
                )
              else
                RlProgressRing(
                  value: progress,
                  size: RLComponents.moduleRing,
                  color: doneCount == 0
                      ? colors.borderStrong
                      : colors.brandBright,
                  child: Text(
                    doneCount == 0 ? '' : '${(progress * 100).round()}',
                    style: context.rlText.micro.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class RlModuleCard extends StatelessWidget {
  const new({
    required this.moduleId,
    required this.title,
    required this.lessonCount,
    required this.doneCount,
    this.onTap,
    super.key,
  });

  final String moduleId;
  final String title;
  final int lessonCount;
  final int doneCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final complete = lessonCount > 0 && doneCount >= lessonCount;
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.rlColors.surfaceSubtle,
          borderRadius: BorderRadius.circular(context.rlRadii.card),
          border: Border.all(color: context.rlColors.borderSubtle),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.rlSpacing.cardPaddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    moduleId,
                    style: context.rlText.micro.copyWith(
                      color: context.rlColors.textMuted,
                    ),
                  ),
                  const Spacer(),
                  if (complete) const RlCompletedLabel(),
                ],
              ),
              SizedBox(height: context.rlSpacing.sm),
              Text(title, style: context.rlText.titleSm),
              SizedBox(height: context.rlSpacing.sm),
              RlProgressBar(
                value: lessonCount == 0 ? 0 : doneCount / lessonCount,
              ),
              SizedBox(height: context.rlSpacing.xs),
              Text(
                '$doneCount of ${countLabel(lessonCount, 'lesson', 'lessons')}',
                style: context.rlText.caption.copyWith(
                  color: context.rlColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RlPathColumn extends StatelessWidget {
  const new({required this.children, this.amber = false, super.key});

  final List<Widget> children;
  final bool amber;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: (RLComponents.moduleNode - RLComponents.modulePathWidth) / 2,
          top: context.rlSpacing.lg,
          bottom: context.rlSpacing.lg,
          child: SizedBox(
            width: RLComponents.modulePathWidth,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: amber
                    ? LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          context.rlColors.brand,
                          context.rlColors.brandBorder,
                          context.rlColors.borderSubtle,
                        ],
                      )
                    : null,
                color: amber ? null : context.rlColors.borderSubtle,
              ),
            ),
          ),
        ),
        Column(children: children),
      ],
    );
  }
}

class RlCompletedLabel extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'COMPLETED',
      style: context.rlText.badge.copyWith(color: context.rlColors.brandSoft),
    );
  }
}

class _ModuleNode extends StatelessWidget {
  const new({
    required this.label,
    required this.complete,
    required this.recommended,
  });

  final String label;
  final bool complete;
  final bool recommended;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Container(
      width: RLComponents.moduleNode,
      height: RLComponents.moduleNode,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: complete ? context.rlGradients.primaryButton : null,
        color: complete ? null : colors.surface,
        borderRadius: BorderRadius.circular(RLComponents.moduleNodeRadius),
        border: complete
            ? null
            : Border.all(
                color: recommended ? colors.brandBright : colors.borderStrong,
                width: RLBorders.emphasis,
              ),
        boxShadow: recommended
            ? context.rlShadows.brandGlow
            : complete
            ? context.rlShadows.brandGlowStrong
            : null,
      ),
      child: complete
          ? RlIcon(
              asset: RlIcons.check,
              size: RLComponents.iconButtonIcon,
              color: colors.textOnBrand,
            )
          : Text(
              label,
              style: context.rlText.numberSm.copyWith(
                color: recommended ? colors.brandSoft : colors.textSecondary,
              ),
            ),
    );
  }
}
