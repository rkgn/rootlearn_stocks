// Design tokens from assets/tokens/design_tokens.json.
// Review before adding to lib/core/theme/. Do not hardcode colours, sizes or durations in widgets; read them from these extensions.

import 'package:flutter/material.dart';

/// Semantic colour tokens. Access with: context.rlColors (see BuildContext extension at the bottom).
@immutable
class RLColors extends ThemeExtension<RLColors> {
  const new({
    required this.bg,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceSubtle,
    required this.surfaceMuted,
    required this.surfaceStrong,
    required this.glass,
    required this.sheet,
    required this.scrim,
    required this.borderSubtle,
    required this.borderStrong,
    required this.borderFocus,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textOnBrand,
    required this.brand,
    required this.brandBright,
    required this.brandSoft,
    required this.brandDeep,
    required this.brandEmphasis,
    required this.brandOverlaySubtle,
    required this.brandOverlaySoft,
    required this.brandOverlayMedium,
    required this.brandBorder,
    required this.brandBorderStrong,
    required this.marketUp,
    required this.marketDown,
    required this.marketUpOverlay,
    required this.marketDownOverlay,
    required this.feedbackCorrect,
    required this.feedbackCorrectText,
    required this.feedbackCorrectOverlay,
    required this.feedbackCorrectBorder,
    required this.feedbackWrong,
    required this.feedbackWrongOverlay,
    required this.feedbackWrongBorder,
    required this.info,
    required this.warning,
    required this.disabledFg,
    required this.disabledBg,
    required this.disabledBorder,
    required this.overlayHighlight,
    required this.progressTrack,
  });

  final Color bg;
  final Color surface;
  final Color surfaceElevated;
  final Color surfaceSubtle;
  final Color surfaceMuted;
  final Color surfaceStrong;
  final Color glass;
  final Color sheet;
  final Color scrim;
  final Color borderSubtle;
  final Color borderStrong;
  final Color borderFocus;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textOnBrand;
  final Color brand;
  final Color brandBright;
  final Color brandSoft;
  final Color brandDeep;
  final Color brandEmphasis;
  final Color brandOverlaySubtle;
  final Color brandOverlaySoft;
  final Color brandOverlayMedium;
  final Color brandBorder;
  final Color brandBorderStrong;
  final Color marketUp;
  final Color marketDown;
  final Color marketUpOverlay;
  final Color marketDownOverlay;
  final Color feedbackCorrect;
  final Color feedbackCorrectText;
  final Color feedbackCorrectOverlay;
  final Color feedbackCorrectBorder;
  final Color feedbackWrong;
  final Color feedbackWrongOverlay;
  final Color feedbackWrongBorder;
  final Color info;
  final Color warning;
  final Color disabledFg;
  final Color disabledBg;
  final Color disabledBorder;
  final Color overlayHighlight;
  final Color progressTrack;

  static const dark = RLColors(
    bg: Color(0xFF070B14),
    surface: Color(0xFF0E1524),
    surfaceElevated: Color(0xFF151E30),
    surfaceSubtle: Color(0x08FFFFFF),
    surfaceMuted: Color(0x0DFFFFFF),
    surfaceStrong: Color(0x14FFFFFF),
    glass: Color(0xB8121A2A),
    sheet: Color(0xF5101726),
    scrim: Color(0x8C03060C),
    borderSubtle: Color(0x14FFFFFF),
    borderStrong: Color(0x24FFFFFF),
    borderFocus: Color(0xFFFFC53D),
    textPrimary: Color(0xFFF4F1E8),
    textSecondary: Color(0xFFA8B0C0),
    textMuted: Color(0xFF6E7A90),
    textOnBrand: Color(0xFF1A1404),
    brand: Color(0xFFF5B820),
    brandBright: Color(0xFFFFC53D),
    brandSoft: Color(0xFFFFD15C),
    brandDeep: Color(0xFFD99A0E),
    brandEmphasis: Color(0xFFFFD15C),
    brandOverlaySubtle: Color(0x14F5B820),
    brandOverlaySoft: Color(0x1FF5B820),
    brandOverlayMedium: Color(0x38F5B820),
    brandBorder: Color(0x59F5B820),
    brandBorderStrong: Color(0x73F5B820),
    marketUp: Color(0xFF1FBF7A),
    marketDown: Color(0xFFE5484D),
    marketUpOverlay: Color(0x1A1FBF7A),
    marketDownOverlay: Color(0x1AE5484D),
    feedbackCorrect: Color(0xFFFFC53D),
    feedbackCorrectText: Color(0xFFFFD15C),
    feedbackCorrectOverlay: Color(0x24F5B820),
    feedbackCorrectBorder: Color(0x73F5B820),
    feedbackWrong: Color(0xFFFF8A4C),
    feedbackWrongOverlay: Color(0x1AFF8A4C),
    feedbackWrongBorder: Color(0x73FF8A4C),
    info: Color(0xFF6EA8FF),
    warning: Color(0xFFFF8A4C),
    disabledFg: Color(0x61F4F1E8),
    disabledBg: Color(0x0DFFFFFF),
    disabledBorder: Color(0x14FFFFFF),
    overlayHighlight: Color(0x14FFFFFF),
    progressTrack: Color(0x12FFFFFF),
  );

  static const light = RLColors(
    bg: Color(0xFFF7F4EC),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFFFFDF7),
    surfaceSubtle: Color(0x080B1220),
    surfaceMuted: Color(0x0D0B1220),
    surfaceStrong: Color(0x140B1220),
    glass: Color(0xC2FFFFFF),
    sheet: Color(0xF7FFFFFF),
    scrim: Color(0x660B1220),
    borderSubtle: Color(0x1A0B1220),
    borderStrong: Color(0x2E0B1220),
    borderFocus: Color(0xFF8A5E05),
    textPrimary: Color(0xFF141A26),
    textSecondary: Color(0xFF4E586B),
    textMuted: Color(0xFF667085),
    textOnBrand: Color(0xFF1A1404),
    brand: Color(0xFFF5B820),
    brandBright: Color(0xFFD99A0E),
    brandSoft: Color(0xFFFFD15C),
    brandDeep: Color(0xFFA87408),
    brandEmphasis: Color(0xFF7A5204),
    brandOverlaySubtle: Color(0x1AD99A0E),
    brandOverlaySoft: Color(0x29D99A0E),
    brandOverlayMedium: Color(0x42D99A0E),
    brandBorder: Color(0x73A87408),
    brandBorderStrong: Color(0x998A5E05),
    marketUp: Color(0xFF0B7A4B),
    marketDown: Color(0xFFC62828),
    marketUpOverlay: Color(0x1A0B7A4B),
    marketDownOverlay: Color(0x1AC62828),
    feedbackCorrect: Color(0xFF8A5E05),
    feedbackCorrectText: Color(0xFF7A5204),
    feedbackCorrectOverlay: Color(0x29D99A0E),
    feedbackCorrectBorder: Color(0x998A5E05),
    feedbackWrong: Color(0xFFA8480C),
    feedbackWrongOverlay: Color(0x1AA8480C),
    feedbackWrongBorder: Color(0x80A8480C),
    info: Color(0xFF1F5FBF),
    warning: Color(0xFFA8480C),
    disabledFg: Color(0x61141A26),
    disabledBg: Color(0x0D0B1220),
    disabledBorder: Color(0x1A0B1220),
    overlayHighlight: Color(0x0F0B1220),
    progressTrack: Color(0x140B1220),
  );

  @override
  RLColors copyWith({
    Color? bg,
    Color? surface,
    Color? surfaceElevated,
    Color? surfaceSubtle,
    Color? surfaceMuted,
    Color? surfaceStrong,
    Color? glass,
    Color? sheet,
    Color? scrim,
    Color? borderSubtle,
    Color? borderStrong,
    Color? borderFocus,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textOnBrand,
    Color? brand,
    Color? brandBright,
    Color? brandSoft,
    Color? brandDeep,
    Color? brandEmphasis,
    Color? brandOverlaySubtle,
    Color? brandOverlaySoft,
    Color? brandOverlayMedium,
    Color? brandBorder,
    Color? brandBorderStrong,
    Color? marketUp,
    Color? marketDown,
    Color? marketUpOverlay,
    Color? marketDownOverlay,
    Color? feedbackCorrect,
    Color? feedbackCorrectText,
    Color? feedbackCorrectOverlay,
    Color? feedbackCorrectBorder,
    Color? feedbackWrong,
    Color? feedbackWrongOverlay,
    Color? feedbackWrongBorder,
    Color? info,
    Color? warning,
    Color? disabledFg,
    Color? disabledBg,
    Color? disabledBorder,
    Color? overlayHighlight,
    Color? progressTrack,
  }) => RLColors(
    bg: bg ?? this.bg,
    surface: surface ?? this.surface,
    surfaceElevated: surfaceElevated ?? this.surfaceElevated,
    surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
    surfaceMuted: surfaceMuted ?? this.surfaceMuted,
    surfaceStrong: surfaceStrong ?? this.surfaceStrong,
    glass: glass ?? this.glass,
    sheet: sheet ?? this.sheet,
    scrim: scrim ?? this.scrim,
    borderSubtle: borderSubtle ?? this.borderSubtle,
    borderStrong: borderStrong ?? this.borderStrong,
    borderFocus: borderFocus ?? this.borderFocus,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    textMuted: textMuted ?? this.textMuted,
    textOnBrand: textOnBrand ?? this.textOnBrand,
    brand: brand ?? this.brand,
    brandBright: brandBright ?? this.brandBright,
    brandSoft: brandSoft ?? this.brandSoft,
    brandDeep: brandDeep ?? this.brandDeep,
    brandEmphasis: brandEmphasis ?? this.brandEmphasis,
    brandOverlaySubtle: brandOverlaySubtle ?? this.brandOverlaySubtle,
    brandOverlaySoft: brandOverlaySoft ?? this.brandOverlaySoft,
    brandOverlayMedium: brandOverlayMedium ?? this.brandOverlayMedium,
    brandBorder: brandBorder ?? this.brandBorder,
    brandBorderStrong: brandBorderStrong ?? this.brandBorderStrong,
    marketUp: marketUp ?? this.marketUp,
    marketDown: marketDown ?? this.marketDown,
    marketUpOverlay: marketUpOverlay ?? this.marketUpOverlay,
    marketDownOverlay: marketDownOverlay ?? this.marketDownOverlay,
    feedbackCorrect: feedbackCorrect ?? this.feedbackCorrect,
    feedbackCorrectText: feedbackCorrectText ?? this.feedbackCorrectText,
    feedbackCorrectOverlay:
        feedbackCorrectOverlay ?? this.feedbackCorrectOverlay,
    feedbackCorrectBorder: feedbackCorrectBorder ?? this.feedbackCorrectBorder,
    feedbackWrong: feedbackWrong ?? this.feedbackWrong,
    feedbackWrongOverlay: feedbackWrongOverlay ?? this.feedbackWrongOverlay,
    feedbackWrongBorder: feedbackWrongBorder ?? this.feedbackWrongBorder,
    info: info ?? this.info,
    warning: warning ?? this.warning,
    disabledFg: disabledFg ?? this.disabledFg,
    disabledBg: disabledBg ?? this.disabledBg,
    disabledBorder: disabledBorder ?? this.disabledBorder,
    overlayHighlight: overlayHighlight ?? this.overlayHighlight,
    progressTrack: progressTrack ?? this.progressTrack,
  );

  @override
  RLColors lerp(ThemeExtension<RLColors>? other, double t) {
    if (other is! RLColors) return this;
    return RLColors(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      surfaceStrong: Color.lerp(surfaceStrong, other.surfaceStrong, t)!,
      glass: Color.lerp(glass, other.glass, t)!,
      sheet: Color.lerp(sheet, other.sheet, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      borderFocus: Color.lerp(borderFocus, other.borderFocus, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textOnBrand: Color.lerp(textOnBrand, other.textOnBrand, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandBright: Color.lerp(brandBright, other.brandBright, t)!,
      brandSoft: Color.lerp(brandSoft, other.brandSoft, t)!,
      brandDeep: Color.lerp(brandDeep, other.brandDeep, t)!,
      brandEmphasis: Color.lerp(brandEmphasis, other.brandEmphasis, t)!,
      brandOverlaySubtle: Color.lerp(
        brandOverlaySubtle,
        other.brandOverlaySubtle,
        t,
      )!,
      brandOverlaySoft: Color.lerp(
        brandOverlaySoft,
        other.brandOverlaySoft,
        t,
      )!,
      brandOverlayMedium: Color.lerp(
        brandOverlayMedium,
        other.brandOverlayMedium,
        t,
      )!,
      brandBorder: Color.lerp(brandBorder, other.brandBorder, t)!,
      brandBorderStrong: Color.lerp(
        brandBorderStrong,
        other.brandBorderStrong,
        t,
      )!,
      marketUp: Color.lerp(marketUp, other.marketUp, t)!,
      marketDown: Color.lerp(marketDown, other.marketDown, t)!,
      marketUpOverlay: Color.lerp(marketUpOverlay, other.marketUpOverlay, t)!,
      marketDownOverlay: Color.lerp(
        marketDownOverlay,
        other.marketDownOverlay,
        t,
      )!,
      feedbackCorrect: Color.lerp(feedbackCorrect, other.feedbackCorrect, t)!,
      feedbackCorrectText: Color.lerp(
        feedbackCorrectText,
        other.feedbackCorrectText,
        t,
      )!,
      feedbackCorrectOverlay: Color.lerp(
        feedbackCorrectOverlay,
        other.feedbackCorrectOverlay,
        t,
      )!,
      feedbackCorrectBorder: Color.lerp(
        feedbackCorrectBorder,
        other.feedbackCorrectBorder,
        t,
      )!,
      feedbackWrong: Color.lerp(feedbackWrong, other.feedbackWrong, t)!,
      feedbackWrongOverlay: Color.lerp(
        feedbackWrongOverlay,
        other.feedbackWrongOverlay,
        t,
      )!,
      feedbackWrongBorder: Color.lerp(
        feedbackWrongBorder,
        other.feedbackWrongBorder,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      disabledFg: Color.lerp(disabledFg, other.disabledFg, t)!,
      disabledBg: Color.lerp(disabledBg, other.disabledBg, t)!,
      disabledBorder: Color.lerp(disabledBorder, other.disabledBorder, t)!,
      overlayHighlight: Color.lerp(
        overlayHighlight,
        other.overlayHighlight,
        t,
      )!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
    );
  }
}
