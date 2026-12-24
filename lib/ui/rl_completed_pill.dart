import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlCompletedPill extends StatelessWidget {
  const new({this.label = 'COMPLETED', super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.brandOverlaySubtle,
        borderRadius: context.rlRadii.pillRadius,
        border: Border.all(color: colors.brandBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: RLComponents.completedPillPadH,
          vertical: RLComponents.completedPillPadV,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            RlIcon(
              asset: RlIcons.check,
              size: RLIconSize.xs,
              color: colors.brandSoft,
            ),
            SizedBox(width: context.rlSpacing.xs),
            Text(
              label,
              style: context.rlText.badge.copyWith(color: colors.brandSoft),
            ),
          ],
        ),
      ),
    );
  }
}
