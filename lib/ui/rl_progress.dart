import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlProgressBar extends StatelessWidget {
  const new({required this.value, super.key});

  final double value;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final motion = context.rlMotion;
    return ClipRRect(
      borderRadius: BorderRadius.circular(RLComponents.progressBarRadius),
      child: SizedBox(
        height: RLComponents.progressBarHeight,
        child: Stack(
          children: [
            ColoredBox(
              color: context.rlColors.progressTrack,
              child: const SizedBox.expand(),
            ),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: clamped),
              duration: RLMotion.respectMotion(context, motion.slower),
              curve: motion.spring,
              builder: (context, animated, child) {
                return FractionallySizedBox(
                  widthFactor: animated,
                  child: child,
                );
              },
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: context.rlGradients.progressFill,
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RlProgressRing extends StatelessWidget {
  const new({
    required this.value,
    this.size = RLComponents.progressRingSize,
    this.stroke = RLComponents.progressRingStroke,
    this.color,
    this.child,
    super.key,
  });

  final double value;
  final double size;
  final double stroke;
  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final fill = color ?? context.rlColors.brandBright;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          value: value.clamp(0.0, 1.0),
          stroke: stroke,
          track: context.rlColors.progressTrack,
          fill: fill,
          glow: context.rlColors.brand.withValues(alpha: 0.45),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  new({
    required this.value,
    required this.stroke,
    required this.track,
    required this.fill,
    required this.glow,
  });

  final double value;
  final double stroke;
  final Color track;
  final Color fill;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - stroke) / 2;
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final glowPaint = Paint()
      ..color = glow
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final fillPaint = Paint()
      ..color = fill
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(center, radius, trackPaint);
    if (value > 0) {
      canvas
        ..drawArc(rect, -1.5708, 6.2832 * value, false, glowPaint)
        ..drawArc(rect, -1.5708, 6.2832 * value, false, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.fill != fill ||
        oldDelegate.track != track ||
        oldDelegate.glow != glow;
  }
}
