import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlCard extends StatelessWidget {
  const new({required this.child, this.glass = false, this.padding, super.key});

  final Widget child;
  final bool glass;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.rlRadii.xxxl);
    final content = Padding(
      padding: padding ?? EdgeInsets.all(context.rlSpacing.cardPadding),
      child: child,
    );
    if (!glass) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: context.rlColors.surfaceSubtle,
          borderRadius: radius,
          border: Border.all(color: context.rlColors.borderSubtle),
        ),
        child: content,
      );
    }
    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: RLComponents.glassBlurCard,
            sigmaY: RLComponents.glassBlurCard,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.rlColors.glass,
              borderRadius: radius,
              border: Border.all(color: context.rlColors.borderSubtle),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
