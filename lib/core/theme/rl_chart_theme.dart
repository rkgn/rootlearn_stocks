// Design tokens from assets/tokens/design_tokens.json.
// Review before adding to lib/core/theme/. Do not hardcode colours, sizes or durations in widgets; read them from these extensions.

import 'package:flutter/material.dart';

@immutable
class RLChartTheme extends ThemeExtension<RLChartTheme> {
  const new({
    required this.background,
    required this.grid,
    required this.axisText,
    required this.candleUp,
    required this.candleDown,
    required this.wickUp,
    required this.wickDown,
    required this.volumeUp,
    required this.volumeDown,
    required this.ma,
    required this.overlay,
    required this.level,
    required this.crosshair,
    required this.entryLine,
    required this.stopLine,
    required this.targetLine,
    required this.oiCall,
    required this.oiPut,
    required this.selection,
  });

  final Color background;
  final Color grid;
  final Color axisText;
  final Color candleUp;
  final Color candleDown;
  final Color wickUp;
  final Color wickDown;
  final Color volumeUp;
  final Color volumeDown;
  final Color ma;
  final Color overlay;
  final Color level;
  final Color crosshair;
  final Color entryLine;
  final Color stopLine;
  final Color targetLine;
  final Color oiCall;
  final Color oiPut;
  final Color selection;

  static const dark = RLChartTheme(
    background: Color(0xFF070B14),
    grid: Color(0x0FFFFFFF),
    axisText: Color(0xFF6E7A90),
    candleUp: Color(0xFF1FBF7A),
    candleDown: Color(0xFFE5484D),
    wickUp: Color(0xFF1FBF7A),
    wickDown: Color(0xFFE5484D),
    volumeUp: Color(0x611FBF7A),
    volumeDown: Color(0x61E5484D),
    ma: Color(0xFF6EA8FF),
    overlay: Color(0xFFFFC53D),
    level: Color(0xFFFFD15C),
    crosshair: Color(0x73F4F1E8),
    entryLine: Color(0xFFFFC53D),
    stopLine: Color(0xFFFF8A4C),
    targetLine: Color(0xFF6EA8FF),
    oiCall: Color(0xFFE5484D),
    oiPut: Color(0xFF1FBF7A),
    selection: Color(0x24F5B820),
  );

  static const light = RLChartTheme(
    background: Color(0xFFFFFFFF),
    grid: Color(0x140B1220),
    axisText: Color(0xFF667085),
    candleUp: Color(0xFF0B7A4B),
    candleDown: Color(0xFFC62828),
    wickUp: Color(0xFF0B7A4B),
    wickDown: Color(0xFFC62828),
    volumeUp: Color(0x610B7A4B),
    volumeDown: Color(0x61C62828),
    ma: Color(0xFF1F5FBF),
    overlay: Color(0xFF8A5E05),
    level: Color(0xFF7A5204),
    crosshair: Color(0x73141A26),
    entryLine: Color(0xFF8A5E05),
    stopLine: Color(0xFFA8480C),
    targetLine: Color(0xFF1F5FBF),
    oiCall: Color(0xFFC62828),
    oiPut: Color(0xFF0B7A4B),
    selection: Color(0x29D99A0E),
  );

  @override
  RLChartTheme copyWith({
    Color? background,
    Color? grid,
    Color? axisText,
    Color? candleUp,
    Color? candleDown,
    Color? wickUp,
    Color? wickDown,
    Color? volumeUp,
    Color? volumeDown,
    Color? ma,
    Color? overlay,
    Color? level,
    Color? crosshair,
    Color? entryLine,
    Color? stopLine,
    Color? targetLine,
    Color? oiCall,
    Color? oiPut,
    Color? selection,
  }) => RLChartTheme(
    background: background ?? this.background,
    grid: grid ?? this.grid,
    axisText: axisText ?? this.axisText,
    candleUp: candleUp ?? this.candleUp,
    candleDown: candleDown ?? this.candleDown,
    wickUp: wickUp ?? this.wickUp,
    wickDown: wickDown ?? this.wickDown,
    volumeUp: volumeUp ?? this.volumeUp,
    volumeDown: volumeDown ?? this.volumeDown,
    ma: ma ?? this.ma,
    overlay: overlay ?? this.overlay,
    level: level ?? this.level,
    crosshair: crosshair ?? this.crosshair,
    entryLine: entryLine ?? this.entryLine,
    stopLine: stopLine ?? this.stopLine,
    targetLine: targetLine ?? this.targetLine,
    oiCall: oiCall ?? this.oiCall,
    oiPut: oiPut ?? this.oiPut,
    selection: selection ?? this.selection,
  );

  @override
  RLChartTheme lerp(ThemeExtension<RLChartTheme>? other, double t) {
    if (other is! RLChartTheme) return this;
    return RLChartTheme(
      background: Color.lerp(background, other.background, t)!,
      grid: Color.lerp(grid, other.grid, t)!,
      axisText: Color.lerp(axisText, other.axisText, t)!,
      candleUp: Color.lerp(candleUp, other.candleUp, t)!,
      candleDown: Color.lerp(candleDown, other.candleDown, t)!,
      wickUp: Color.lerp(wickUp, other.wickUp, t)!,
      wickDown: Color.lerp(wickDown, other.wickDown, t)!,
      volumeUp: Color.lerp(volumeUp, other.volumeUp, t)!,
      volumeDown: Color.lerp(volumeDown, other.volumeDown, t)!,
      ma: Color.lerp(ma, other.ma, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      level: Color.lerp(level, other.level, t)!,
      crosshair: Color.lerp(crosshair, other.crosshair, t)!,
      entryLine: Color.lerp(entryLine, other.entryLine, t)!,
      stopLine: Color.lerp(stopLine, other.stopLine, t)!,
      targetLine: Color.lerp(targetLine, other.targetLine, t)!,
      oiCall: Color.lerp(oiCall, other.oiCall, t)!,
      oiPut: Color.lerp(oiPut, other.oiPut, t)!,
      selection: Color.lerp(selection, other.selection, t)!,
    );
  }
}

abstract final class RLChartDims {
  static const double candleBodyWidthRatio = 0.62;
  static const double candleMinBodyHeight = 1.5;
  static const double wickWidth = 1.5;
  static const double gridStroke = 1;
  static const double axisLabelSize = 10;
  static const double priceAxisWidth = 48;
  static const double timeAxisHeight = 20;
  static const double volumePaneRatio = 0.22;
  static const double oiBarMaxOpacity = 0.55;
  static const double chartMinHeight = 220;
  static const double chartAspect = 1.6;
  static const double hitTargetMin = 48;

  /// Prototype CandleChart geometry. Visual match wins over the generic tokens
  /// above where the approved chart drill differs.
  static const double prototypeMinBodyHeight = 1.4;
  static const double prototypeWickWidth = 1.2;
  static const double prototypeBodyMinWidth = 2.5;
  static const double prototypeVolumePaneHeight = 44;
  static const double prototypePadRight = 46;
  static const double prototypeTopPad = 10;
  static const double prototypeBottomGap = 6;
  static const double prototypePricePadRatio = 0.08;
  static const double prototypeChartHeight = 280;
  static const double prototypePredictHeight = 290;
  static const double prototypeVolumeInset = 8;
  static const double prototypeGridDash = 2;
  static const double prototypeGridGap = 4;
  static const double prototypeLevelDash = 5;
  static const double prototypeLevelGap = 4;
  static const double prototypeLastDash = 2;
  static const double prototypeLastGap = 3;
  static const double prototypeBadgeHeight = 16;
  static const double prototypeHandleRadius = 11;
  static const double prototypeHandleHit = 40;
  static const double indicatorPaneHeight = 56;
  // Half of the initial price window in multiples of the observed range.
  static const double singleBarReplayRadius = 2.2;
  static const double replayRadius = 0.9;
  static const int revealLead = 6;
  static const int stripLead = 5;
  static const double referenceWidth = 350;
  static const double drillHeightFraction = 0.4;
  static const List<double> prototypeGridFractions = <double>[0.2, 0.5, 0.8];
}
