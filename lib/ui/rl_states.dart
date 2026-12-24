import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlSkeleton extends StatefulWidget {
  const new({this.height = RLComponents.skeletonHeight, this.width, super.key});

  final double height;
  final double? width;

  @override
  State<RlSkeleton> createState() => _RlSkeletonState();
}

class _RlSkeletonState extends State<RlSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer;

  @override
  void initState() {
    super.initState();
    _shimmer = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _shimmer.duration = context.rlMotion.shimmer;
    if (RLMotion.reduced(context)) {
      _shimmer
        ..stop()
        ..value = 0;
    } else if (!_shimmer.isAnimating) {
      _shimmer.repeat();
    }
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (context, child) {
        final t = RLMotion.reduced(context) ? 0.0 : _shimmer.value;
        return Container(
          width: widget.width ?? double.infinity,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.rlRadii.sm),
            gradient: LinearGradient(
              begin: Alignment(-1 + 2 * t, 0),
              end: Alignment(1 + 2 * t, 0),
              colors: [
                colors.surfaceMuted,
                colors.surfaceStrong,
                colors.surfaceMuted,
              ],
            ),
          ),
        );
      },
    );
  }
}

class RlEmptyState extends StatelessWidget {
  const new({
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RlIcon(
          asset: RlIcons.learn,
          size: RLComponents.emptyMark,
          color: context.rlColors.textMuted,
        ),
        SizedBox(height: context.rlSpacing.md),
        Text(title, style: context.rlText.titleSm, textAlign: TextAlign.center),
        SizedBox(height: context.rlSpacing.xs),
        Text(
          body,
          style: context.rlText.bodySm.copyWith(
            color: context.rlColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        if (actionLabel != null) ...[
          SizedBox(height: context.rlSpacing.lg),
          RlPrimaryButton(label: actionLabel!, onPressed: onAction),
        ],
      ],
    );
  }
}

class RlErrorPanel extends StatelessWidget {
  const new({required this.cause, required this.onRetry, super.key});

  final String cause;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Padding(
        padding: EdgeInsets.all(context.rlSpacing.cardPaddingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RlIcon(asset: RlIcons.warning, color: colors.warning),
                SizedBox(width: context.rlSpacing.sm),
                Expanded(
                  child: Text(
                    cause,
                    style: context.rlText.bodySm.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.rlSpacing.md),
            RlSecondaryButton(label: 'Retry', onPressed: onRetry),
            SizedBox(height: context.rlSpacing.xs),
            Text(
              'Your progress is saved.',
              style: context.rlText.caption.copyWith(color: colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class RlSuccessBanner extends StatelessWidget {
  const new({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.feedbackCorrectOverlay,
        borderRadius: BorderRadius.circular(context.rlRadii.xl),
        border: Border.all(color: colors.feedbackCorrectBorder),
        boxShadow: context.rlShadows.correctGlow,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: RLComponents.optionTilePadH,
          vertical: RLComponents.optionTilePadV,
        ),
        child: Row(
          children: [
            Container(
              width: RLComponents.drillFeedbackIcon,
              height: RLComponents.drillFeedbackIcon,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.feedbackCorrect,
              ),
              child: Text(
                '✓',
                style: context.rlText.label.copyWith(color: colors.textOnBrand),
              ),
            ),
            SizedBox(width: context.rlSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: context.rlText.bodySm.copyWith(
                  color: colors.feedbackCorrectText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RlDisabledSample extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.rlColors.disabledBg,
        borderRadius: context.rlRadii.buttonRadius,
        border: Border.all(color: context.rlColors.disabledBorder),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.rlSpacing.lg,
          vertical: context.rlSpacing.md,
        ),
        child: Text(
          'Unavailable until this chapter is open',
          textAlign: TextAlign.center,
          style: context.rlText.buttonSecondary.copyWith(
            color: context.rlColors.disabledFg,
          ),
        ),
      ),
    );
  }
}
