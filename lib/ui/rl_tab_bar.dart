import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlTabItem {
  const new({required this.id, required this.label, required this.icon});

  final String id;
  final String label;
  final String icon;
}

class RlTabBar extends StatelessWidget {
  const new({required this.activeId, required this.onTab, super.key});

  final String activeId;
  final ValueChanged<String> onTab;

  static const items = <RlTabItem>[
    RlTabItem(id: 'learn', label: 'Learn', icon: RlIcons.learn),
    RlTabItem(id: 'daily', label: 'Daily', icon: RlIcons.daily),
    RlTabItem(id: 'replay', label: 'Replay', icon: RlIcons.replay),
    RlTabItem(id: 'profile', label: 'Profile', icon: RlIcons.profile),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final motion = context.rlMotion;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: RLComponents.bottomNavMarginH,
      ),
      child: RepaintBoundary(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(RLComponents.bottomNavRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: RLComponents.glassBlurNav,
              sigmaY: RLComponents.glassBlurNav,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.glass,
                borderRadius: BorderRadius.circular(
                  RLComponents.bottomNavRadius,
                ),
                border: Border.all(color: colors.borderSubtle),
                boxShadow: context.rlShadows.card,
              ),
              child: Padding(
                padding: const EdgeInsets.all(RLComponents.bottomNavPadding),
                child: Row(
                  children: [
                    for (final item in items)
                      Expanded(
                        child: _TabButton(
                          item: item,
                          selected: item.id == activeId,
                          duration: motion.standard,
                          curve: motion.spring,
                          onTap: () {
                            unawaited(HapticFeedback.selectionClick());
                            onTab(item.id);
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const new({
    required this.item,
    required this.selected,
    required this.duration,
    required this.curve,
    required this.onTap,
  });

  final RlTabItem item;
  final bool selected;
  final Duration duration;
  final Curve curve;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final color = selected ? colors.brandBright : colors.textMuted;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: duration,
          curve: curve,
          padding: const EdgeInsets.only(
            top: RLComponents.bottomNavItemPadTop,
            bottom: RLComponents.bottomNavItemPadBottom,
          ),
          decoration: BoxDecoration(
            color: selected
                ? colors.brandOverlaySoft
                : colors.bg.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(
              RLComponents.bottomNavItemRadius,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RlIcon(
                asset: item.icon,
                size: RLComponents.bottomNavIcon,
                color: color,
              ),
              const SizedBox(height: RLComponents.bottomNavItemGap),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: context.rlText.navLabel.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
