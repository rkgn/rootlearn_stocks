import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_colors.dart';

/// Shared gradients assembled from colour tokens. Widgets never build these.
@immutable
class RLGradients extends ThemeExtension<RLGradients> {
  const new({
    required this.primaryButton,
    required this.progressFill,
    required this.glassCard,
    required this.brandTintCard,
    required this.ambientGlow,
    required this.badgeDisc,
  });

  factory fromColors(RLColors colors) {
    return RLGradients(
      primaryButton: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[colors.brandSoft, colors.brand],
      ),
      progressFill: LinearGradient(
        colors: <Color>[colors.brandDeep, colors.brandSoft],
      ),
      glassCard: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[colors.surfaceStrong, colors.surfaceSubtle],
      ),
      brandTintCard: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          colors.brandOverlayMedium,
          colors.brandOverlaySubtle,
          colors.surfaceSubtle,
        ],
      ),
      ambientGlow: RadialGradient(
        colors: <Color>[
          colors.brandOverlayMedium,
          colors.bg.withValues(alpha: 0),
        ],
      ),
      badgeDisc: RadialGradient(
        center: const Alignment(-0.3, -0.4),
        colors: <Color>[const Color(0xFF2A3348), colors.surface],
      ),
    );
  }

  final LinearGradient primaryButton;
  final LinearGradient progressFill;
  final LinearGradient glassCard;
  final LinearGradient brandTintCard;
  final RadialGradient ambientGlow;
  final RadialGradient badgeDisc;

  @override
  RLGradients copyWith({
    LinearGradient? primaryButton,
    LinearGradient? progressFill,
    LinearGradient? glassCard,
    LinearGradient? brandTintCard,
    RadialGradient? ambientGlow,
    RadialGradient? badgeDisc,
  }) {
    return RLGradients(
      primaryButton: primaryButton ?? this.primaryButton,
      progressFill: progressFill ?? this.progressFill,
      glassCard: glassCard ?? this.glassCard,
      brandTintCard: brandTintCard ?? this.brandTintCard,
      ambientGlow: ambientGlow ?? this.ambientGlow,
      badgeDisc: badgeDisc ?? this.badgeDisc,
    );
  }

  @override
  RLGradients lerp(ThemeExtension<RLGradients>? other, double t) {
    if (other is! RLGradients) return this;
    return t < 0.5 ? this : other;
  }
}
