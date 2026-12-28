import 'package:flutter/material.dart';

@immutable
class RLMotion extends ThemeExtension<RLMotion> {
  const new({
    required this.instant,
    required this.fast,
    required this.quick,
    required this.standard,
    required this.medium,
    required this.slow,
    required this.slower,
    required this.chart,
    required this.chartDraw,
    required this.chartMorph,
    required this.chartReveal,
    required this.draw,
    required this.loopGlow,
    required this.loopPulse,
    required this.loopRing,
    required this.loopWave,
    required this.loopFloat,
    required this.loopFlicker,
    required this.ringOnce,
    required this.waveStagger,
    required this.pop,
    required this.spring,
    required this.tapSpring,
    required this.easeOut,
    required this.easeInOut,
    required this.standardCurve,
    required this.pressedScale,
    required this.shakeAmplitude,
    required this.popOffset,
    required this.popReverseOffset,
    required this.floatOffset,
    required this.toast,
    required this.shimmer,
    required this.shake,
  });

  static const Duration instantToken = Duration(milliseconds: 100);
  static const Duration fastToken = Duration(milliseconds: 150);
  static const Duration quickToken = Duration(milliseconds: 180);
  static const Duration standardToken = Duration(milliseconds: 250);
  static const Duration mediumToken = Duration(milliseconds: 400);
  static const Duration slowToken = Duration(milliseconds: 500);
  static const Duration slowerToken = Duration(milliseconds: 600);
  static const Duration chartToken = Duration(milliseconds: 700);

  /// Prototype candle draw-in. The design-system draw token stays 1400 ms.
  static const Duration chartDrawToken = Duration(milliseconds: 900);

  /// Prototype timeframe morph.
  static const Duration chartMorphToken = Duration(milliseconds: 420);

  /// Prototype predict-replay step between revealed candles.
  static const Duration chartRevealToken = Duration(milliseconds: 320);
  static const Duration detailEnter = Duration(milliseconds: 350);
  static const Duration paneEnter = Duration(milliseconds: 450);
  static const Duration replaySheet = Duration(milliseconds: 550);
  static const Duration orderFlowStep = Duration(milliseconds: 900);

  // The sweep is linear. Apply the prototype's cubic ease only to each bar.
  static double easeBar(double t) => 1 - (1 - t) * (1 - t) * (1 - t);

  static double barProgress(double t, int index, int count, int lead) =>
      easeBar((t * (count + lead) - index).clamp(0.0, 1.0));

  static double sheetOffset(double t) => t < 0.7
      ? 1.05 - 1.07 * easeBar(t / 0.7)
      : -0.02 * (1 - easeBar((t - 0.7) / 0.3));

  double shakeOffset(double t) {
    const stops = [0.0, -1.0, 1.0, -0.75, 0.5, 0.0];
    if (t <= 0 || t >= 1) return 0;
    final position = t * (stops.length - 1);
    final i = position.floor();
    return shakeAmplitude *
        (stops[i] + (stops[i + 1] - stops[i]) * (position - i));
  }

  static const Duration drawToken = Duration(milliseconds: 1400);
  static const Duration loopGlowToken = Duration(milliseconds: 2600);
  static const Duration loopPulseToken = Duration(milliseconds: 1600);
  static const Duration loopRingToken = Duration(milliseconds: 1600);
  static const Duration loopWaveToken = Duration(milliseconds: 2800);
  static const Duration loopFloatToken = Duration(milliseconds: 3200);
  static const Duration loopFlickerToken = Duration(milliseconds: 1800);
  static const Duration ringOnceToken = Duration(milliseconds: 900);
  static const Duration waveStaggerToken = Duration(milliseconds: 900);
  static const Duration popToken = Duration(milliseconds: 500);
  static const Duration toastToken = Duration(milliseconds: 3000);
  static const Duration shimmerToken = Duration(milliseconds: 1200);
  static const Duration shakeToken = Duration(milliseconds: 400);

  static const Curve springCurve = Cubic(0.2, 1.3, 0.4, 1);
  static const Curve tapSpringCurve = Cubic(0.2, 1.4, 0.4, 1);
  static const Curve easeOutCurve = Curves.easeOutCubic;
  static const Curve easeInOutCurve = Curves.easeInOut;
  static const Curve standardCurveToken = Curves.easeOut;

  static const SpringDescription handleSpring = SpringDescription(
    mass: 1,
    stiffness: 380,
    damping: 24,
  );

  static const standardTokens = RLMotion(
    instant: instantToken,
    fast: fastToken,
    quick: quickToken,
    standard: standardToken,
    medium: mediumToken,
    slow: slowToken,
    slower: slowerToken,
    chart: chartToken,
    chartDraw: chartDrawToken,
    chartMorph: chartMorphToken,
    chartReveal: chartRevealToken,
    draw: drawToken,
    loopGlow: loopGlowToken,
    loopPulse: loopPulseToken,
    loopRing: loopRingToken,
    loopWave: loopWaveToken,
    loopFloat: loopFloatToken,
    loopFlicker: loopFlickerToken,
    ringOnce: ringOnceToken,
    waveStagger: waveStaggerToken,
    pop: popToken,
    spring: springCurve,
    tapSpring: tapSpringCurve,
    easeOut: easeOutCurve,
    easeInOut: easeInOutCurve,
    standardCurve: standardCurveToken,
    pressedScale: 0.96,
    shakeAmplitude: 4,
    popOffset: 16,
    popReverseOffset: 12,
    floatOffset: 6,
    toast: toastToken,
    shimmer: shimmerToken,
    shake: shakeToken,
  );

  final Duration instant;
  final Duration fast;
  final Duration quick;
  final Duration standard;
  final Duration medium;
  final Duration slow;
  final Duration slower;
  final Duration chart;
  final Duration chartDraw;
  final Duration chartMorph;
  final Duration chartReveal;
  final Duration draw;
  final Duration loopGlow;
  final Duration loopPulse;
  final Duration loopRing;
  final Duration loopWave;
  final Duration loopFloat;
  final Duration loopFlicker;
  final Duration ringOnce;
  final Duration waveStagger;
  final Duration pop;
  final Curve spring;
  final Curve tapSpring;
  final Curve easeOut;
  final Curve easeInOut;
  final Curve standardCurve;
  final double pressedScale;
  final double shakeAmplitude;
  final double popOffset;
  final double popReverseOffset;
  final double floatOffset;
  final Duration toast;
  final Duration shimmer;
  final Duration shake;

  static bool reduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static Duration respectMotion(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;

  @override
  RLMotion copyWith({
    Duration? instant,
    Duration? fast,
    Duration? quick,
    Duration? standard,
    Duration? medium,
    Duration? slow,
    Duration? slower,
    Duration? chart,
    Duration? chartDraw,
    Duration? chartMorph,
    Duration? chartReveal,
    Duration? draw,
    Duration? loopGlow,
    Duration? loopPulse,
    Duration? loopRing,
    Duration? loopWave,
    Duration? loopFloat,
    Duration? loopFlicker,
    Duration? ringOnce,
    Duration? waveStagger,
    Duration? pop,
    Curve? spring,
    Curve? tapSpring,
    Curve? easeOut,
    Curve? easeInOut,
    Curve? standardCurve,
    double? pressedScale,
    double? shakeAmplitude,
    double? popOffset,
    double? popReverseOffset,
    double? floatOffset,
    Duration? toast,
    Duration? shimmer,
    Duration? shake,
  }) {
    return RLMotion(
      instant: instant ?? this.instant,
      fast: fast ?? this.fast,
      quick: quick ?? this.quick,
      standard: standard ?? this.standard,
      medium: medium ?? this.medium,
      slow: slow ?? this.slow,
      slower: slower ?? this.slower,
      chart: chart ?? this.chart,
      chartDraw: chartDraw ?? this.chartDraw,
      chartMorph: chartMorph ?? this.chartMorph,
      chartReveal: chartReveal ?? this.chartReveal,
      draw: draw ?? this.draw,
      loopGlow: loopGlow ?? this.loopGlow,
      loopPulse: loopPulse ?? this.loopPulse,
      loopRing: loopRing ?? this.loopRing,
      loopWave: loopWave ?? this.loopWave,
      loopFloat: loopFloat ?? this.loopFloat,
      loopFlicker: loopFlicker ?? this.loopFlicker,
      ringOnce: ringOnce ?? this.ringOnce,
      waveStagger: waveStagger ?? this.waveStagger,
      pop: pop ?? this.pop,
      spring: spring ?? this.spring,
      tapSpring: tapSpring ?? this.tapSpring,
      easeOut: easeOut ?? this.easeOut,
      easeInOut: easeInOut ?? this.easeInOut,
      standardCurve: standardCurve ?? this.standardCurve,
      pressedScale: pressedScale ?? this.pressedScale,
      shakeAmplitude: shakeAmplitude ?? this.shakeAmplitude,
      popOffset: popOffset ?? this.popOffset,
      popReverseOffset: popReverseOffset ?? this.popReverseOffset,
      floatOffset: floatOffset ?? this.floatOffset,
      toast: toast ?? this.toast,
      shimmer: shimmer ?? this.shimmer,
      shake: shake ?? this.shake,
    );
  }

  @override
  RLMotion lerp(ThemeExtension<RLMotion>? other, double t) {
    if (other is! RLMotion) return this;
    return t < 0.5 ? this : other;
  }
}
