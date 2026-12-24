import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class ConceptCard extends StatelessWidget {
  const new({required this.card, super.key});

  final LessonCard card;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (card.body != null)
          Text(
            card.body!,
            style: context.rlText.bodySm.copyWith(color: colors.textSecondary),
          ),
        if (card.bullets.isNotEmpty) ...[
          SizedBox(height: context.rlSpacing.lg),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colors.borderSubtle),
                bottom: BorderSide(color: colors.borderSubtle),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: context.rlSpacing.sm),
              child: Column(
                children: [
                  for (final bullet in card.bullets)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.rlSpacing.sm,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: context.rlSpacing.xs),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: colors.brand,
                                shape: BoxShape.circle,
                              ),
                              child: SizedBox(
                                width: context.rlSpacing.sm,
                                height: context.rlSpacing.sm,
                              ),
                            ),
                          ),
                          SizedBox(width: context.rlSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  bullet.title,
                                  style: context.rlText.titleSm,
                                ),
                                Text(
                                  bullet.detail,
                                  style: context.rlText.caption.copyWith(
                                    color: colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
