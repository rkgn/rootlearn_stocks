import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlFeedbackBanner extends StatefulWidget {
  const new({
    required this.correct,
    required this.why,
    this.answerLabel,
    super.key,
  });

  final bool correct;
  final String why;
  final String? answerLabel;

  @override
  State<RlFeedbackBanner> createState() => _RlFeedbackBannerState();
}

class _RlFeedbackBannerState extends State<RlFeedbackBanner>
    with TickerProviderStateMixin {
  late final AnimationController _enter;
  late final AnimationController _ring;

  @override
  void initState() {
    super.initState();
    _enter = AnimationController(vsync: this);
    _ring = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motion = context.rlMotion;
    _enter.duration = RLMotion.respectMotion(context, motion.slow);
    _ring.duration = motion.ringOnce;
    if (_enter.value == 0) {
      _enter.forward();
    }
    if (widget.correct && !RLMotion.reduced(context) && _ring.value == 0) {
      _ring.forward();
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _ring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final motion = context.rlMotion;
    final banner = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: RLComponents.feedbackPadH,
        vertical: RLComponents.feedbackPadV,
      ),
      decoration: BoxDecoration(
        color: colors.sheet,
        borderRadius: BorderRadius.circular(context.rlRadii.xxxl),
        border: Border.all(
          color: widget.correct
              ? colors.feedbackCorrectBorder
              : colors.feedbackWrongBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: RLComponents.drillFeedbackIcon,
                height: RLComponents.drillFeedbackIcon,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    if (widget.correct)
                      AnimatedBuilder(
                        animation: _ring,
                        builder: (context, child) {
                          final t = RLMotion.reduced(context)
                              ? 1.0
                              : _ring.value;
                          return Opacity(
                            opacity: (0.9 * (1 - t)).clamp(0.0, 1.0),
                            child: Transform.scale(
                              scale: 0.6 + t,
                              child: child,
                            ),
                          );
                        },
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colors.brandBright,
                              width: RLBorders.strong,
                            ),
                          ),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    Container(
                      width: RLComponents.drillFeedbackIcon,
                      height: RLComponents.drillFeedbackIcon,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.correct
                            ? colors.feedbackCorrect
                            : colors.feedbackWrongOverlay,
                        border: widget.correct
                            ? null
                            : Border.all(
                                color: colors.feedbackWrong,
                                width: RLBorders.emphasis,
                              ),
                      ),
                      child: Text(
                        widget.correct ? '✓' : '!',
                        style: context.rlText.label.copyWith(
                          color: widget.correct
                              ? colors.textOnBrand
                              : colors.feedbackWrong,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: context.rlSpacing.sm),
              Flexible(
                child: Text(
                  widget.correct ? 'Correct' : 'Not quite',
                  style: context.rlText.feedbackTitle.copyWith(
                    color: widget.correct
                        ? colors.feedbackCorrectText
                        : colors.feedbackWrong,
                  ),
                ),
              ),
            ],
          ),
          if (!widget.correct && widget.answerLabel != null) ...[
            SizedBox(height: context.rlSpacing.sm - context.rlSpacing.xxs),
            Text.rich(
              TextSpan(
                style: context.rlText.bodySm.copyWith(
                  color: colors.textPrimary,
                ),
                children: [
                  const TextSpan(text: 'Correct answer: '),
                  TextSpan(
                    text: widget.answerLabel,
                    style: context.rlText.bodySm.copyWith(
                      color: colors.brandSoft,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
          SizedBox(height: context.rlSpacing.xs),
          Text.rich(
            TextSpan(
              style: context.rlText.bodySm.copyWith(
                color: colors.textSecondary,
              ),
              children: [
                TextSpan(
                  text: 'Why: ',
                  style: context.rlText.bodySm.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: widget.why),
              ],
            ),
          ),
        ],
      ),
    );

    if (RLMotion.reduced(context)) {
      return FadeTransition(opacity: _enter, child: banner);
    }
    return AnimatedBuilder(
      animation: _enter,
      builder: (context, child) {
        final t = motion.spring.transform(_enter.value);
        return Opacity(
          opacity: _enter.value,
          child: Transform.translate(
            offset: Offset(0, motion.popOffset * (1 - t)),
            child: child,
          ),
        );
      },
      child: banner,
    );
  }
}
