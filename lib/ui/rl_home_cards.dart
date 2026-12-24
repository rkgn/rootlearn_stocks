import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlDailyChallengeCard extends StatelessWidget {
  const new({required this.title, required this.detail, this.onTap, super.key});

  final String title;
  final String detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: context.rlGradients.brandTintCard,
          borderRadius: BorderRadius.circular(context.rlRadii.card),
          border: Border.all(color: colors.brandBorder),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.rlSpacing.cardPaddingLg,
            vertical: context.rlSpacing.cardPadding,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DAILY CHALLENGE · 3 DRILLS',
                      style: context.rlText.overline.copyWith(
                        color: colors.brandSoft,
                      ),
                    ),
                    SizedBox(height: context.rlSpacing.xxs),
                    Text(title, style: context.rlText.appBarTitle),
                    SizedBox(height: context.rlSpacing.xxs),
                    Text(
                      detail,
                      style: context.rlText.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: RLComponents.dailyArrow,
                height: RLComponents.dailyArrow,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: context.rlGradients.primaryButton,
                  boxShadow: context.rlShadows.brandGlowStrong,
                ),
                child: RlIcon(
                  asset: RlIcons.arrow,
                  size: RLComponents.dailyArrowIcon,
                  color: colors.textOnBrand,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RlMasteryCard extends StatelessWidget {
  const new({required this.detail, this.onTap, super.key});

  final String detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: colors.brandBorderStrong,
          radius: context.rlRadii.xxxl,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: context.rlGradients.brandTintCard,
            borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.rlSpacing.cardPadding,
              vertical: context.rlSpacing.md,
            ),
            child: Row(
              children: [
                Container(
                  width: RLComponents.masteryIcon,
                  height: RLComponents.masteryIcon,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.brandOverlaySoft,
                    borderRadius: BorderRadius.circular(context.rlRadii.lg),
                  ),
                  child: Text(
                    '?',
                    style: context.rlText.appBarTitle.copyWith(
                      color: colors.brandSoft,
                    ),
                  ),
                ),
                SizedBox(width: context.rlSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'OPTIONAL MASTERY CHECK',
                        style: context.rlText.overline.copyWith(
                          color: colors.brandSoft,
                        ),
                      ),
                      Text(
                        '6 questions · pass at 5/6 (83%)',
                        style: context.rlText.buttonSecondary.copyWith(
                          color: colors.textPrimary,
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
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  new({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = RLBorders.hairline;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    const dash = 5.0;
    const gap = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = (distance + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
