import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlCompletionBadge extends StatefulWidget {
  const new({super.key});

  @override
  State<RlCompletionBadge> createState() => _RlCompletionBadgeState();
}

class _RlCompletionBadgeState extends State<RlCompletionBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ring;

  @override
  void initState() {
    super.initState();
    _ring = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _ring.duration = context.rlMotion.loopRing;
    if (RLMotion.reduced(context)) {
      _ring
        ..stop()
        ..value = 0;
    } else if (!_ring.isAnimating) {
      _ring.repeat();
    }
  }

  @override
  void dispose() {
    _ring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return SizedBox(
      width: RLComponents.badgeArea,
      height: RLComponents.badgeArea,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _ring,
            builder: (context, child) {
              final t = RLMotion.reduced(context) ? 0.0 : _ring.value;
              return Opacity(
                opacity: RLMotion.reduced(context) ? 0 : 0.9 * (1 - t),
                child: Transform.scale(scale: 0.6 + t, child: child),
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
            width: RLComponents.badgeDisc,
            height: RLComponents.badgeDisc,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: context.rlGradients.badgeDisc,
              border: Border.all(
                color: colors.brandBright,
                width: RLBorders.strong,
              ),
              boxShadow: context.rlShadows.badgeGlow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RlIcon(
                  asset: RlIcons.check,
                  size: RLComponents.badgeCheck,
                  color: colors.brandSoft,
                ),
                Text(
                  'COMPLETED',
                  style: context.rlText.badge.copyWith(color: colors.brandSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
