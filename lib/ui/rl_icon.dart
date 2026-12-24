import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlIcon extends StatelessWidget {
  const new({
    required this.asset,
    this.size = RLIconSize.md,
    this.color,
    this.semanticLabel,
    super.key,
  });

  final String asset;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final resolved = color ?? context.rlColors.textPrimary;
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(resolved, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}

abstract final class RlIcons {
  static const learn = 'assets/icons/tabs/learn.svg';
  static const daily = 'assets/icons/tabs/daily.svg';
  static const replay = 'assets/icons/tabs/replay.svg';
  static const profile = 'assets/icons/tabs/profile.svg';
  static const back = 'assets/icons/tabs/back.svg';
  static const wifiOff = 'assets/icons/tabs/wifi-off-proto.svg';
  static const check = 'assets/icons/lucide/check.svg';
  static const arrow = 'assets/icons/lucide/arrow-right.svg';
  static const flame = 'assets/icons/lucide/flame.svg';
  static const settings = 'assets/icons/lucide/settings.svg';
  static const close = 'assets/icons/lucide/x.svg';
  static const minus = 'assets/icons/lucide/minus.svg';
  static const plus = 'assets/icons/lucide/plus.svg';
  static const info = 'assets/icons/lucide/info.svg';
  static const warning = 'assets/icons/lucide/circle-question-mark.svg';
}
