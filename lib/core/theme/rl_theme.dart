import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_colors.dart';
import 'package:rootlearn_stocks/core/theme/rl_gradients.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_shadows.dart';
import 'package:rootlearn_stocks/core/theme/rl_spacing.dart';
import 'package:rootlearn_stocks/core/theme/rl_typography.dart';

abstract final class RLTheme {
  static ThemeData dark() => _build(
    Brightness.dark,
    RLColors.dark,
    RLTypography.dark,
    RLShadows.dark,
    RLChartTheme.dark,
  );

  /// Derived light theme. Defined, not exposed in the v1 UI.
  static ThemeData light() => _build(
    Brightness.light,
    RLColors.light,
    RLTypography.light,
    RLShadows.light,
    RLChartTheme.light,
  );

  static ThemeData _build(
    Brightness brightness,
    RLColors colors,
    RLTypography typography,
    RLShadows shadows,
    RLChartTheme chart,
  ) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: colors.brand,
          brightness: brightness,
        ).copyWith(
          primary: colors.brand,
          onPrimary: colors.textOnBrand,
          surface: colors.surface,
          onSurface: colors.textPrimary,
          error: colors.warning,
        );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.bg,
      fontFamily: RLTypography.uiFamily,
      fontFamilyFallback: RLTypography.fallback,
      splashFactory: NoSplash.splashFactory,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: <ThemeExtension<dynamic>>[
        colors,
        typography,
        shadows,
        chart,
        RLSpacing.standard,
        RLRadii.standard,
        RLMotion.standardTokens,
        RLGradients.fromColors(colors),
      ],
    );
  }
}

extension RLThemeX on BuildContext {
  RLColors get rlColors => Theme.of(this).extension<RLColors>()!;
  RLTypography get rlText => Theme.of(this).extension<RLTypography>()!;
  RLShadows get rlShadows => Theme.of(this).extension<RLShadows>()!;
  RLChartTheme get rlChart => Theme.of(this).extension<RLChartTheme>()!;
  RLSpacing get rlSpacing => Theme.of(this).extension<RLSpacing>()!;
  RLRadii get rlRadii => Theme.of(this).extension<RLRadii>()!;
  RLMotion get rlMotion => Theme.of(this).extension<RLMotion>()!;
  RLGradients get rlGradients => Theme.of(this).extension<RLGradients>()!;
}
