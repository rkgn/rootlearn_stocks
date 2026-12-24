import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlPrimaryButton extends StatefulWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.glow = false,
    this.icon = false,
    this.enabled = true,
    this.loading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool glow;
  final bool icon;
  final bool enabled;
  final bool loading;

  @override
  State<RlPrimaryButton> createState() => _RlPrimaryButtonState();
}

class _RlPrimaryButtonState extends State<RlPrimaryButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glow;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _glow = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _glow.duration = context.rlMotion.loopGlow;
    final reduce = RLMotionAccess.reduced(context);
    if (widget.glow && widget.enabled && !reduce) {
      _glow.repeat(reverse: true);
    } else {
      _glow
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final motion = context.rlMotion;
    final enabled =
        widget.enabled && widget.onPressed != null && !widget.loading;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTap: enabled ? widget.onPressed : null,
        child: AnimatedScale(
          scale: _pressed ? motion.pressedScale : 1,
          duration: motion.quick,
          curve: motion.tapSpring,
          child: AnimatedBuilder(
            animation: _glow,
            builder: (context, child) {
              final glowT = widget.glow ? _glow.value : 0.0;
              return Opacity(
                opacity: enabled
                    ? 1
                    : RLComponents.buttonPrimaryDisabledOpacity,
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: RLComponents.buttonPrimaryHeight,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: RLComponents.buttonPrimaryPaddingH,
                    vertical: RLComponents.buttonPrimaryPaddingV,
                  ),
                  decoration: BoxDecoration(
                    gradient: context.rlGradients.primaryButton,
                    borderRadius: context.rlRadii.buttonRadius,
                    boxShadow: enabled
                        ? [
                            ...context.rlShadows.brandGlow,
                            if (widget.glow)
                              BoxShadow(
                                color: colors.brand.withValues(
                                  alpha: 0.10 + 0.08 * glowT,
                                ),
                                blurRadius: 28 + 6 * glowT,
                                spreadRadius: 6 * glowT,
                              ),
                          ]
                        : const <BoxShadow>[],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [?child],
                  ),
                ),
              );
            },
            child: widget.loading
                ? SizedBox(
                    width: context.rlSpacing.xl,
                    height: context.rlSpacing.xl,
                    child: CircularProgressIndicator(
                      strokeWidth: RLBorders.strong,
                      color: colors.textOnBrand,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          widget.label,
                          style: context.rlText.buttonPrimary.copyWith(
                            color: colors.textOnBrand,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      if (widget.icon) ...[
                        SizedBox(width: context.rlSpacing.sm),
                        RlIcon(
                          asset: RlIcons.arrow,
                          size: RLComponents.buttonPrimaryIcon,
                          color: colors.textOnBrand,
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class RlSecondaryButton extends StatefulWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.enabled = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool enabled;

  @override
  State<RlSecondaryButton> createState() => _RlSecondaryButtonState();
}

class _RlSecondaryButtonState extends State<RlSecondaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.enabled && widget.onPressed != null;
    final motion = context.rlMotion;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTap: enabled ? widget.onPressed : null,
        child: AnimatedScale(
          scale: _pressed ? motion.pressedScale : 1,
          duration: motion.quick,
          curve: motion.tapSpring,
          child: Opacity(
            opacity: enabled ? 1 : RLComponents.buttonPrimaryDisabledOpacity,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: RLComponents.buttonSecondaryHeight,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: context.rlSpacing.lg,
                vertical: context.rlSpacing.md,
              ),
              decoration: BoxDecoration(
                color: enabled
                    ? context.rlColors.surfaceMuted
                    : context.rlColors.disabledBg,
                borderRadius: context.rlRadii.buttonRadius,
                border: Border.all(
                  color: enabled
                      ? context.rlColors.borderStrong
                      : context.rlColors.disabledBorder,
                ),
              ),
              child: Align(
                heightFactor: 1,
                child: Text(
                  widget.label,
                  style: context.rlText.buttonSecondary.copyWith(
                    color: enabled
                        ? context.rlColors.textPrimary
                        : context.rlColors.disabledFg,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RlTextButton extends StatelessWidget {
  const new({required this.label, required this.onPressed, super.key});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: RLComponents.buttonTextHeight,
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          label,
          style: context.rlText.label.copyWith(
            color: context.rlColors.brandSoft,
          ),
        ),
      ),
    );
  }
}

class RlIconButton extends StatelessWidget {
  const new({
    required this.asset,
    required this.onPressed,
    required this.semanticLabel,
    super.key,
  });

  final String asset;
  final VoidCallback? onPressed;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: RLComponents.iconButtonTouchTarget,
      height: RLComponents.iconButtonTouchTarget,
      child: Center(
        child: Material(
          color: context.rlColors.surfaceMuted,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.rlRadii.lg),
            side: BorderSide(color: context.rlColors.borderSubtle),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(context.rlRadii.lg),
            ),
            child: SizedBox(
              width: RLComponents.iconButtonVisual,
              height: RLComponents.iconButtonVisual,
              child: Center(
                child: RlIcon(
                  asset: asset,
                  size: RLComponents.iconButtonIcon,
                  color: context.rlColors.textPrimary,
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

abstract final class RLMotionAccess {
  static bool reduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);
}
