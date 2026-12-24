import 'package:flutter/material.dart';

@immutable
class RLRadii extends ThemeExtension<RLRadii> {
  const new({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.xxxl,
    required this.card,
    required this.nav,
    required this.sheet,
    required this.sheetLg,
    required this.pill,
  });

  static const standard = RLRadii(
    xs: 4,
    sm: 8,
    md: 10,
    lg: 12,
    xl: 14,
    xxl: 16,
    xxxl: 18,
    card: 20,
    nav: 22,
    sheet: 24,
    sheetLg: 26,
    pill: 999,
  );

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;
  final double card;
  final double nav;
  final double sheet;
  final double sheetLg;
  final double pill;

  BorderRadius get cardRadius => BorderRadius.circular(card);
  BorderRadius get navRadius => BorderRadius.circular(nav);
  BorderRadius get buttonRadius => BorderRadius.circular(xxl);
  BorderRadius get pillRadius => BorderRadius.circular(pill);

  @override
  RLRadii copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? card,
    double? nav,
    double? sheet,
    double? sheetLg,
    double? pill,
  }) {
    return RLRadii(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
      card: card ?? this.card,
      nav: nav ?? this.nav,
      sheet: sheet ?? this.sheet,
      sheetLg: sheetLg ?? this.sheetLg,
      pill: pill ?? this.pill,
    );
  }

  @override
  RLRadii lerp(ThemeExtension<RLRadii>? other, double t) {
    if (other is! RLRadii) return this;
    double l(double a, double b) => a + (b - a) * t;
    return RLRadii(
      xs: l(xs, other.xs),
      sm: l(sm, other.sm),
      md: l(md, other.md),
      lg: l(lg, other.lg),
      xl: l(xl, other.xl),
      xxl: l(xxl, other.xxl),
      xxxl: l(xxxl, other.xxxl),
      card: l(card, other.card),
      nav: l(nav, other.nav),
      sheet: l(sheet, other.sheet),
      sheetLg: l(sheetLg, other.sheetLg),
      pill: l(pill, other.pill),
    );
  }
}

abstract final class RLBorders {
  static const double hairline = 1;
  static const double emphasis = 1.5;
  static const double strong = 2;
}

abstract final class RLIconSize {
  static const double xs = 12;
  static const double sm = 16;
  static const double md = 20;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 40;
  static const double stroke = 1.8;
  static const double strokeCheck = 2.4;
}

abstract final class RLComponents {
  static const double buttonPrimaryHeight = 52;
  static const double buttonPrimaryMinHeight = 48;
  static const double buttonPrimaryPaddingH = 18;
  static const double buttonPrimaryPaddingV = 14;
  static const double buttonPrimaryIcon = 17;
  static const double buttonPrimaryPressedScale = 0.96;
  static const double buttonPrimaryDisabledOpacity = 0.45;
  static const double buttonSecondaryHeight = 50;
  static const double buttonTextHeight = 48;
  static const double iconButtonVisual = 34;
  static const double iconButtonTouchTarget = 48;
  static const double iconButtonIcon = 18;
  static const double chipHeight = 28;
  static const double chipPaddingH = 10;
  static const double optionTileBorderWidth = 1.5;
  static const double optionTileDimOthers = 0.55;
  static const double bottomNavMarginH = 14;
  static const double bottomNavPadding = 6;
  static const double bottomNavRadius = 22;
  static const double bottomNavIcon = 19;
  static const double bottomNavItemRadius = 16;
  static const double bottomNavItemPadTop = 7;
  static const double bottomNavItemPadBottom = 6;
  static const double bottomNavItemGap = 3;
  static const double progressBarHeight = 4;
  static const double progressBarRadius = 4;
  static const double progressRingStroke = 3;
  static const double progressRingSize = 40;
  static const double drillFeedbackIcon = 22;
  static const double checkingOpacity = 0.7;
  static const double offlineMark = 92;
  static const double offlineWave = 110;
  static const double offlineWaveBox = 170;
  static const double offlineWifiBadge = 40;
  static const double offlineWifiBadgeRadius = 14;
  static const double offlineWifiIcon = 22;
  static const double glassBlurNav = 16;
  static const double glassBlurCard = 12;
  static const double glassBlurPanel = 16;
  static const double glassBlurScrim = 4;
  static const double topBarPadTop = 4;
  static const double topBarPadH = 16;
  static const double topBarPadBottom = 8;
  static const double tabBarBottomPad = 8;
  static const double disclaimerPadV = 4;
  static const double wordmarkSize = 17;
  static const double wordmarkMarkScale = 1.7;
  static const double wordmarkGapScale = 0.4;
  static const double wordmarkSubScale = 0.46;
  static const double wordmarkTracking = 3;
  static const double streakChipPadH = 10;
  static const double streakChipPadV = 6;
  static const double streakFlame = 15;
  static const double moduleNode = 40;
  static const double moduleNodeRadius = 14;
  static const double modulePathWidth = 2;
  static const double moduleRing = 30;
  static const double moduleRingStroke = 3;
  static const double lessonNode = 40;
  static const double dailyArrow = 38;
  static const double dailyArrowIcon = 18;
  static const double masteryIcon = 38;
  static const double optionTilePadH = 14;
  static const double optionTilePadV = 12;
  static const double sheetHandleWidth = 36;
  static const double sheetHandleHeight = 4;
  static const double sheetPadTop = 18;
  static const double sheetPadH = 20;
  static const double sheetPadBottom = 20;
  static const double dialogMaxWidth = 400;
  static const double dialogPad = 20;
  static const double toastPadH = 14;
  static const double toastPadV = 12;
  static const double badgeArea = 150;
  static const double badgeDisc = 124;
  static const double badgeCheck = 40;
  static const double completedPillPadH = 8;
  static const double completedPillPadV = 4;
  static const double stepperVisual = 32;
  static const double stepperTarget = 48;
  static const double skeletonHeight = 14;
  static const double skeletonHeightLg = 22;
  static const double emptyMark = 48;
  static const double navRailWidth = 88;
  static const double homeRing = 84;
  static const double homeRingStroke = 6;
  static const double moduleRingLg = 70;
  static const double moduleRingLgStroke = 5;
  static const double feedbackPadH = 14;
  static const double feedbackPadV = 12;
}
