import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_logo.dart';

class OfflineOverlay extends StatefulWidget {
  const new({required this.checking, required this.onRetry, super.key});

  final bool checking;
  final VoidCallback onRetry;

  @override
  State<OfflineOverlay> createState() => _OfflineOverlayState();
}

class _OfflineOverlayState extends State<OfflineOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _wave;
  late final AnimationController _float;
  late final AnimationController _enter;

  @override
  void initState() {
    super.initState();
    _wave = AnimationController(vsync: this);
    _float = AnimationController(vsync: this);
    _enter = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motion = context.rlMotion;
    _wave.duration = motion.loopWave;
    _float.duration = motion.loopFloat;
    _enter.duration = motion.slow;
    if (MediaQuery.disableAnimationsOf(context)) {
      _wave.value = 1;
      _float.value = 0;
      _enter.value = 1;
    } else {
      if (!_wave.isAnimating) _wave.repeat();
      if (!_float.isAnimating) _float.repeat(reverse: true);
      if (!_enter.isAnimating && _enter.value == 0) {
        _enter.forward();
      }
    }
  }

  @override
  void dispose() {
    _wave.dispose();
    _float.dispose();
    _enter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final motion = context.rlMotion;
    return FadeTransition(
      opacity: _enter,
      child: Material(
        color: colors.bg,
        child: SafeArea(
          child: AnimatedBuilder(
            animation: Listenable.merge([_wave, _float]),
            builder: (context, _) {
              return Column(
                children: [
                  const Spacer(),
                  SizedBox(
                    width: RLComponents.offlineWaveBox,
                    height: RLComponents.offlineWaveBox,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        for (var i = 0; i < 3; i++)
                          _WaveRing(
                            progress: (_wave.value + i / 3) % 1,
                            color: colors.brandBorder,
                          ),
                        Transform.translate(
                          offset: Offset(
                            0,
                            -motion.floatOffset *
                                (0.5 - (_float.value - 0.5).abs()) *
                                2,
                          ),
                          child: const RlLogoMark(
                            size: RLComponents.offlineMark,
                          ),
                        ),
                        Positioned(
                          right: context.rlSpacing.xl,
                          bottom: context.rlSpacing.xl,
                          child: Container(
                            width: RLComponents.offlineWifiBadge,
                            height: RLComponents.offlineWifiBadge,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: colors.surfaceElevated,
                              borderRadius: BorderRadius.circular(
                                RLComponents.offlineWifiBadgeRadius,
                              ),
                              border: Border.all(color: colors.borderStrong),
                            ),
                            child: SvgPicture.asset(
                              RlIcons.wifiOff,
                              width: RLComponents.offlineWifiIcon,
                              height: RLComponents.offlineWifiIcon,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.xl),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.rlSpacing.xxxl,
                    ),
                    child: Text(
                      'Connect to the internet to continue',
                      textAlign: TextAlign.center,
                      style: context.rlText.headline,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.md),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.rlSpacing.huge,
                    ),
                    child: Text(
                      'RootLearn – Stocks needs an internet connection to continue. Your progress is saved.',
                      textAlign: TextAlign.center,
                      style: context.rlText.bodySm.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      context.rlSpacing.xxl,
                      0,
                      context.rlSpacing.xxl,
                      context.rlSpacing.md,
                    ),
                    child: Opacity(
                      opacity: widget.checking
                          ? RLComponents.checkingOpacity
                          : 1,
                      child: RlPrimaryButton(
                        label: widget.checking
                            ? 'Checking connection…'
                            : 'Retry',
                        glow: !widget.checking,
                        onPressed: widget.checking ? null : widget.onRetry,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WaveRing extends StatelessWidget {
  const new({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scale = 0.6 + 0.9 * progress;
    return Opacity(
      opacity: (0.7 * (1 - progress)).clamp(0.0, 1.0),
      child: Transform.scale(
        scale: scale,
        child: Container(
          width: RLComponents.offlineWave,
          height: RLComponents.offlineWave,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: RLBorders.emphasis),
          ),
        ),
      ),
    );
  }
}
