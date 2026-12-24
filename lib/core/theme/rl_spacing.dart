import 'package:flutter/material.dart';

/// 4 pt spacing scale. Access with `context.rlSpacing` or the static tokens.
@immutable
class RLSpacing extends ThemeExtension<RLSpacing> {
  const new({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.xxxl,
    required this.huge,
    required this.giant,
    required this.screenPaddingCompact,
    required this.screenPaddingMedium,
    required this.screenPaddingExpanded,
    required this.cardPadding,
    required this.cardPaddingLg,
    required this.sectionGap,
    required this.listGap,
    required this.inlineGap,
  });

  static const double xxsToken = 2;
  static const double xsToken = 4;
  static const double smToken = 8;
  static const double mdToken = 12;
  static const double lgToken = 16;
  static const double xlToken = 20;
  static const double xxlToken = 24;
  static const double xxxlToken = 32;
  static const double hugeToken = 40;
  static const double giantToken = 48;
  static const double screenPaddingCompactToken = 20;
  static const double screenPaddingMediumToken = 24;
  static const double screenPaddingExpandedToken = 32;
  static const double cardPaddingToken = 14;
  static const double cardPaddingLgToken = 16;
  static const double sectionGapToken = 24;
  static const double listGapToken = 8;
  static const double inlineGapToken = 8;

  static const standard = RLSpacing(
    xxs: xxsToken,
    xs: xsToken,
    sm: smToken,
    md: mdToken,
    lg: lgToken,
    xl: xlToken,
    xxl: xxlToken,
    xxxl: xxxlToken,
    huge: hugeToken,
    giant: giantToken,
    screenPaddingCompact: screenPaddingCompactToken,
    screenPaddingMedium: screenPaddingMediumToken,
    screenPaddingExpanded: screenPaddingExpandedToken,
    cardPadding: cardPaddingToken,
    cardPaddingLg: cardPaddingLgToken,
    sectionGap: sectionGapToken,
    listGap: listGapToken,
    inlineGap: inlineGapToken,
  );

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;
  final double huge;
  final double giant;
  final double screenPaddingCompact;
  final double screenPaddingMedium;
  final double screenPaddingExpanded;
  final double cardPadding;
  final double cardPaddingLg;
  final double sectionGap;
  final double listGap;
  final double inlineGap;

  @override
  RLSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? huge,
    double? giant,
    double? screenPaddingCompact,
    double? screenPaddingMedium,
    double? screenPaddingExpanded,
    double? cardPadding,
    double? cardPaddingLg,
    double? sectionGap,
    double? listGap,
    double? inlineGap,
  }) {
    return RLSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
      huge: huge ?? this.huge,
      giant: giant ?? this.giant,
      screenPaddingCompact: screenPaddingCompact ?? this.screenPaddingCompact,
      screenPaddingMedium: screenPaddingMedium ?? this.screenPaddingMedium,
      screenPaddingExpanded:
          screenPaddingExpanded ?? this.screenPaddingExpanded,
      cardPadding: cardPadding ?? this.cardPadding,
      cardPaddingLg: cardPaddingLg ?? this.cardPaddingLg,
      sectionGap: sectionGap ?? this.sectionGap,
      listGap: listGap ?? this.listGap,
      inlineGap: inlineGap ?? this.inlineGap,
    );
  }

  @override
  RLSpacing lerp(ThemeExtension<RLSpacing>? other, double t) {
    if (other is! RLSpacing) return this;
    double l(double a, double b) => a + (b - a) * t;
    return RLSpacing(
      xxs: l(xxs, other.xxs),
      xs: l(xs, other.xs),
      sm: l(sm, other.sm),
      md: l(md, other.md),
      lg: l(lg, other.lg),
      xl: l(xl, other.xl),
      xxl: l(xxl, other.xxl),
      xxxl: l(xxxl, other.xxxl),
      huge: l(huge, other.huge),
      giant: l(giant, other.giant),
      screenPaddingCompact: l(screenPaddingCompact, other.screenPaddingCompact),
      screenPaddingMedium: l(screenPaddingMedium, other.screenPaddingMedium),
      screenPaddingExpanded: l(
        screenPaddingExpanded,
        other.screenPaddingExpanded,
      ),
      cardPadding: l(cardPadding, other.cardPadding),
      cardPaddingLg: l(cardPaddingLg, other.cardPaddingLg),
      sectionGap: l(sectionGap, other.sectionGap),
      listGap: l(listGap, other.listGap),
      inlineGap: l(inlineGap, other.inlineGap),
    );
  }
}

enum RLWindowClass { compact, medium, expanded, large }

abstract final class RLBreakpoints {
  static const double medium = 600;
  static const double expanded = 840;
  static const double large = 1200;
  static const double maxReading = 680;
  static const double maxContent = 960;
  static const double maxWide = 1200;
  static const double minTouchTarget = 48;

  static RLWindowClass of(double width) {
    if (width < medium) return RLWindowClass.compact;
    if (width < expanded) return RLWindowClass.medium;
    if (width < large) return RLWindowClass.expanded;
    return RLWindowClass.large;
  }

  static double screenPadding(double width) => switch (of(width)) {
    RLWindowClass.compact => RLSpacing.screenPaddingCompactToken,
    RLWindowClass.medium => RLSpacing.screenPaddingMediumToken,
    _ => RLSpacing.screenPaddingExpandedToken,
  };
}
