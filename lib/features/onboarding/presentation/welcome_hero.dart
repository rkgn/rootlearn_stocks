import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

/// Prototype welcome hero: rising practice candles and an amber path.
class WelcomeHero extends StatefulWidget {
  const new({super.key});

  @override
  State<WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<WelcomeHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _draw;

  @override
  void initState() {
    super.initState();
    _draw = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _draw.duration = context.rlMotion.chartDraw;
    if (RLMotion.reduced(context)) {
      _draw.value = 1;
    } else if (!_draw.isAnimating && _draw.value == 0) {
      _draw.forward();
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return AnimatedBuilder(
      animation: _draw,
      builder: (context, _) {
        return CustomPaint(
          painter: _HeroPainter(
            progress: _draw.value,
            up: colors.marketUp,
            down: colors.marketDown,
            line: colors.brand,
            fill: colors.brandOverlayMedium,
          ),
          child: const SizedBox(width: double.infinity, height: 190),
        );
      },
    );
  }
}

class _HeroPainter extends CustomPainter {
  const new({
    required this.progress,
    required this.up,
    required this.down,
    required this.line,
    required this.fill,
  });

  final double progress;
  final Color up;
  final Color down;
  final Color line;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    final pts = <Offset>[
      for (var i = 0; i < 12; i++)
        Offset(20 + i * 27, 150 - i * 7 + math.sin(i * 1.3) * 16),
    ];
    final scaleX = size.width / 340;
    final scaleY = size.height / 190;
    Offset map(Offset p) => Offset(p.dx * scaleX, p.dy * scaleY);

    for (var i = 0; i < pts.length; i++) {
      final t = ((progress * 14) - i).clamp(0.0, 1.0);
      if (t <= 0) continue;
      final p = map(pts[i]);
      final rising = i == 0 || pts[i].dy <= pts[i - 1].dy;
      final paint = Paint()
        ..color = (rising ? up : down).withValues(alpha: 0.8 * t)
        ..strokeWidth = 1.2;
      canvas
        ..drawLine(
          Offset(p.dx, p.dy - 16 * scaleY),
          Offset(p.dx, p.dy + 18 * scaleY),
          paint,
        )
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: p,
              width: 10 * scaleX,
              height: (14 + (i % 3) * 3) * scaleY,
            ),
            const Radius.circular(1.5),
          ),
          Paint()..color = (rising ? up : down).withValues(alpha: 0.8 * t),
        );
    }

    final path = Path()..moveTo(map(pts.first).dx, map(pts.first).dy);
    for (var i = 1; i < pts.length; i++) {
      path.lineTo(map(pts[i]).dx, map(pts[i]).dy);
    }
    final fillPath = Path.from(path)
      ..lineTo(map(pts.last).dx, size.height)
      ..lineTo(map(pts.first).dx, size.height)
      ..close();
    canvas.drawPath(
      fillPath,
      Paint()..color = fill.withValues(alpha: progress),
    );
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress),
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _HeroPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
