import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/core/utils/plural.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlStreakChip extends StatefulWidget {
  const new({required this.days, super.key});

  final int days;

  @override
  State<RlStreakChip> createState() => _RlStreakChipState();
}

class _RlStreakChipState extends State<RlStreakChip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flicker;

  @override
  void initState() {
    super.initState();
    _flicker = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _flicker.duration = context.rlMotion.loopFlicker;
    if (RLMotion.reduced(context)) {
      _flicker
        ..stop()
        ..value = 0;
    } else if (!_flicker.isAnimating) {
      _flicker.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _flicker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Semantics(
      label: '${countLabel(widget.days, 'day', 'days')} streak',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.brandOverlaySubtle,
          borderRadius: context.rlRadii.pillRadius,
          border: Border.all(color: colors.brandBorder),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: RLComponents.streakChipPadH,
            vertical: RLComponents.streakChipPadV,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _flicker,
                builder: (context, child) {
                  final scale = 1 + (0.12 * _flicker.value);
                  return Transform.scale(
                    scaleY: scale,
                    alignment: Alignment.bottomCenter,
                    child: child,
                  );
                },
                child: RlIcon(
                  asset: RlIcons.flame,
                  size: RLComponents.streakFlame,
                  color: colors.brandBright,
                ),
              ),
              SizedBox(width: context.rlSpacing.xs + context.rlSpacing.xxs),
              Text(
                '${widget.days}',
                style: context.rlText.numberSm.copyWith(
                  color: colors.brandSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
