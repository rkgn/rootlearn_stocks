import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

/// One entrance per key. The old card leaves the hit-test tree immediately.
class RlEnter extends StatelessWidget {
  const new({
    required this.child,
    this.duration,
    this.sheet = false,
    super.key,
  });

  final Widget child;
  final Duration? duration;
  final bool sheet;

  @override
  Widget build(BuildContext context) {
    if (RLMotion.reduced(context)) return child;
    final motion = context.rlMotion;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration ?? RLMotion.detailEnter,
      builder: (context, t, child) {
        if (sheet) {
          return FractionalTranslation(
            translation: Offset(0, RLMotion.sheetOffset(t)),
            child: child,
          );
        }
        final p = motion.spring.transform(t);
        return Opacity(
          opacity: p.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, motion.popOffset * (1 - p)),
            child: Transform.scale(scale: 0.97 + 0.03 * p, child: child),
          ),
        );
      },
      child: child,
    );
  }
}

/// Move just the missed target, including targets painted inside a chart.
class RlShakeBuilder extends StatelessWidget {
  const new({required this.wrong, required this.builder, super.key});

  final bool wrong;
  final Widget Function(double dx) builder;

  @override
  Widget build(BuildContext context) {
    if (!wrong || RLMotion.reduced(context)) return builder(0);
    final motion = context.rlMotion;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion.shake,
      builder: (_, t, _) => builder(motion.shakeOffset(t)),
    );
  }
}
