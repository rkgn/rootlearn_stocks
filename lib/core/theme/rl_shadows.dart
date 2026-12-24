// Design tokens from assets/tokens/design_tokens.json.
// Review before adding to lib/core/theme/. Do not hardcode colours, sizes or durations in widgets; read them from these extensions.

import 'package:flutter/material.dart';

@immutable
class RLShadows extends ThemeExtension<RLShadows> {
  const new({
    required this.card,
    required this.floating,
    required this.sheet,
    required this.brandGlow,
    required this.brandGlowStrong,
    required this.correctGlow,
    required this.badgeGlow,
  });

  final List<BoxShadow> card;
  final List<BoxShadow> floating;
  final List<BoxShadow> sheet;
  final List<BoxShadow> brandGlow;
  final List<BoxShadow> brandGlowStrong;
  final List<BoxShadow> correctGlow;
  final List<BoxShadow> badgeGlow;

  static const dark = RLShadows(
    card: <BoxShadow>[
      BoxShadow(
        color: Color(0x59000000),
        offset: Offset(0, 10),
        blurRadius: 30,
      ),
    ],
    floating: <BoxShadow>[
      BoxShadow(
        color: Color(0x80000000),
        offset: Offset(0, 12),
        blurRadius: 30,
      ),
      BoxShadow(
        color: Color(0x14FFFFFF),
        offset: Offset(0, 1),
        blurStyle: BlurStyle.inner,
      ),
    ],
    sheet: <BoxShadow>[
      BoxShadow(
        color: Color(0x80000000),
        offset: Offset(0, -16),
        blurRadius: 40,
        spreadRadius: 0,
      ),
    ],
    brandGlow: <BoxShadow>[
      BoxShadow(color: Color(0x4CF5B820), offset: Offset(0, 8), blurRadius: 26),
    ],
    brandGlowStrong: <BoxShadow>[
      BoxShadow(color: Color(0x66F5B820), offset: Offset(0, 6), blurRadius: 18),
    ],
    correctGlow: <BoxShadow>[
      BoxShadow(color: Color(0x38F5B820), blurRadius: 16),
    ],
    badgeGlow: <BoxShadow>[BoxShadow(color: Color(0x59F5B820), blurRadius: 40)],
  );

  static const light = RLShadows(
    card: <BoxShadow>[
      BoxShadow(color: Color(0x140B1220), offset: Offset(0, 8), blurRadius: 24),
    ],
    floating: <BoxShadow>[
      BoxShadow(
        color: Color(0x1F0B1220),
        offset: Offset(0, 10),
        blurRadius: 28,
      ),
    ],
    sheet: <BoxShadow>[
      BoxShadow(
        color: Color(0x240B1220),
        offset: Offset(0, -12),
        blurRadius: 32,
      ),
    ],
    brandGlow: <BoxShadow>[
      BoxShadow(
        color: Color(0x47D99A0E),
        offset: Offset(0, 6),
        blurRadius: 20,
        spreadRadius: 0,
      ),
    ],
    brandGlowStrong: <BoxShadow>[
      BoxShadow(color: Color(0x57D99A0E), offset: Offset(0, 6), blurRadius: 18),
    ],
    correctGlow: <BoxShadow>[
      BoxShadow(color: Color(0x3DD99A0E), blurRadius: 14),
    ],
    badgeGlow: <BoxShadow>[BoxShadow(color: Color(0x4CD99A0E), blurRadius: 36)],
  );

  @override
  RLShadows copyWith({
    List<BoxShadow>? card,
    List<BoxShadow>? floating,
    List<BoxShadow>? sheet,
    List<BoxShadow>? brandGlow,
    List<BoxShadow>? brandGlowStrong,
    List<BoxShadow>? correctGlow,
    List<BoxShadow>? badgeGlow,
  }) => RLShadows(
    card: card ?? this.card,
    floating: floating ?? this.floating,
    sheet: sheet ?? this.sheet,
    brandGlow: brandGlow ?? this.brandGlow,
    brandGlowStrong: brandGlowStrong ?? this.brandGlowStrong,
    correctGlow: correctGlow ?? this.correctGlow,
    badgeGlow: badgeGlow ?? this.badgeGlow,
  );

  @override
  RLShadows lerp(ThemeExtension<RLShadows>? other, double t) {
    if (other is! RLShadows) return this;
    return RLShadows(
      card: BoxShadow.lerpList(card, other.card, t)!,
      floating: BoxShadow.lerpList(floating, other.floating, t)!,
      sheet: BoxShadow.lerpList(sheet, other.sheet, t)!,
      brandGlow: BoxShadow.lerpList(brandGlow, other.brandGlow, t)!,
      brandGlowStrong: BoxShadow.lerpList(
        brandGlowStrong,
        other.brandGlowStrong,
        t,
      )!,
      correctGlow: BoxShadow.lerpList(correctGlow, other.correctGlow, t)!,
      badgeGlow: BoxShadow.lerpList(badgeGlow, other.badgeGlow, t)!,
    );
  }
}
