import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlChip extends StatelessWidget {
  const new({
    required this.label,
    this.selected = false,
    this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: RLComponents.chipHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: RLComponents.chipPaddingH,
          ),
          decoration: BoxDecoration(
            color: selected ? colors.brandOverlaySoft : colors.surfaceMuted,
            borderRadius: context.rlRadii.pillRadius,
            border: Border.all(
              color: selected ? colors.brandBorder : colors.borderSubtle,
            ),
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              label,
              style: context.rlText.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: selected ? colors.brandSoft : colors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
