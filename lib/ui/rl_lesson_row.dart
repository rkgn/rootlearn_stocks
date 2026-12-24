import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlLessonRow extends StatelessWidget {
  const new({
    required this.index,
    required this.title,
    required this.detail,
    this.completed = false,
    this.onTap,
    super.key,
  });

  final int index;
  final String title;
  final String detail;
  final bool completed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Semantics(
      button: onTap != null,
      label: 'Lesson $index $title',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.rlSpacing.sm),
          child: Row(
            children: [
              Container(
                width: RLComponents.lessonNode,
                height: RLComponents.lessonNode,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: completed
                      ? context.rlGradients.primaryButton
                      : null,
                  color: completed ? null : colors.surface,
                  borderRadius: BorderRadius.circular(
                    RLComponents.moduleNodeRadius,
                  ),
                  border: completed
                      ? null
                      : Border.all(
                          color: colors.borderStrong,
                          width: RLBorders.emphasis,
                        ),
                  boxShadow: completed
                      ? context.rlShadows.brandGlowStrong
                      : null,
                ),
                child: completed
                    ? RlIcon(
                        asset: RlIcons.check,
                        size: RLComponents.iconButtonIcon,
                        color: colors.textOnBrand,
                      )
                    : Text(
                        '$index',
                        style: context.rlText.numberSm.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
              ),
              SizedBox(width: context.rlSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: context.rlSpacing.xs,
                      children: [
                        Text(
                          'Lesson $index',
                          style: context.rlText.micro.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                        Text(
                          completed ? 'COMPLETED' : 'NOT STARTED',
                          style: context.rlText.lessonStatus.copyWith(
                            color: completed
                                ? colors.brandSoft
                                : colors.textMuted,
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
                      detail,
                      style: context.rlText.caption.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              RlIcon(
                asset: RlIcons.arrow,
                size: RLIconSize.sm,
                color: colors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
