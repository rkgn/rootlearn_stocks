import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlStepper extends StatelessWidget {
  const new({
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 999,
    this.step = 5,
    super.key,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final int step;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepButton(
          asset: RlIcons.minus,
          semanticLabel: 'Decrease',
          onPressed: value - step < min
              ? null
              : () {
                  unawaited(HapticFeedback.selectionClick());
                  onChanged(value - step);
                },
        ),
        SizedBox(
          width: context.rlSpacing.giant - context.rlSpacing.xs,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: context.rlText.number,
          ),
        ),
        _StepButton(
          asset: RlIcons.plus,
          semanticLabel: 'Increase',
          onPressed: value + step > max
              ? null
              : () {
                  unawaited(HapticFeedback.selectionClick());
                  onChanged(value + step);
                },
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const new({
    required this.asset,
    required this.semanticLabel,
    required this.onPressed,
  });

  final String asset;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: RLComponents.stepperTarget,
      height: RLComponents.stepperTarget,
      child: Center(
        child: Material(
          color: context.rlColors.surfaceMuted,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.rlRadii.md),
            side: BorderSide(color: context.rlColors.borderStrong),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(context.rlRadii.md),
            ),
            child: SizedBox(
              width: RLComponents.stepperVisual,
              height: RLComponents.stepperVisual,
              child: Center(
                child: RlIcon(
                  asset: asset,
                  size: RLIconSize.sm,
                  color: onPressed == null
                      ? context.rlColors.disabledFg
                      : context.rlColors.textPrimary,
                  semanticLabel: semanticLabel,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
