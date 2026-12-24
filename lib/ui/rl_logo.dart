import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_logo_painter.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

/// Brand mark drawn from the approved SVG paths so small sizes stay crisp.
class RlLogoMark extends StatelessWidget {
  const new({this.size = 40, this.tile = true, super.key});

  final double size;
  final bool tile;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final snapped = (size * dpr).round() / dpr;
    final colors = context.rlColors;
    return Semantics(
      label: 'RootLearn mark',
      image: true,
      child: CustomPaint(
        size: Size.square(snapped),
        painter: RlLogoPainter(
          tile: tile,
          tileFill: colors.surface,
          tileStroke: colors.borderStrong,
          root: RlLogoPalette.root,
          deep: colors.brandDeep,
          brand: colors.brand,
          soft: colors.brandSoft,
          highlight: RlLogoPalette.highlight,
        ),
      ),
    );
  }
}

class RlWordmark extends StatelessWidget {
  const new({this.size = RLComponents.wordmarkSize, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final text = context.rlText;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RlLogoMark(size: size * RLComponents.wordmarkMarkScale),
        SizedBox(width: size * RLComponents.wordmarkGapScale),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Root',
                    style: text.titleSm.copyWith(
                      fontSize: size,
                      letterSpacing: -0.4,
                      color: colors.textPrimary,
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: 'Learn',
                    style: text.titleSm.copyWith(
                      fontSize: size,
                      letterSpacing: -0.4,
                      color: colors.brandBright,
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.rlSpacing.xs),
            Row(
              children: [
                Container(
                  width: context.rlSpacing.md,
                  height: RLHairline.wordmark,
                  color: colors.brand,
                ),
                SizedBox(width: context.rlSpacing.sm - context.rlSpacing.xxs),
                Text(
                  'STOCKS',
                  style: text.label.copyWith(
                    fontSize: size * RLComponents.wordmarkSubScale,
                    letterSpacing: RLComponents.wordmarkTracking,
                    color: colors.brandSoft,
                    height: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

abstract final class RLHairline {
  static const double wordmark = 1.5;
}
