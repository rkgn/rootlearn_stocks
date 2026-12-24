import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_tab_bar.dart';

class RlNavRail extends StatelessWidget {
  const new({required this.activeId, required this.onTab, super.key});

  final String activeId;
  final ValueChanged<String> onTab;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return SizedBox(
      width: RLComponents.navRailWidth,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.rlSpacing.md),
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
                  child: Column(
                    children: [
                      for (final item in RlTabBar.items)
                        Expanded(
                          child: _RailButton(
                            item: item,
                            selected: item.id == activeId,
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
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const new({required this.item, required this.selected, required this.onTap});

  final RlTabItem item;
  final bool selected;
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
          duration: context.rlMotion.standard,
          curve: context.rlMotion.spring,
          margin: EdgeInsets.symmetric(vertical: context.rlSpacing.xxs),
          decoration: BoxDecoration(
            color: selected
                ? colors.brandOverlaySoft
                : colors.bg.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(
              RLComponents.bottomNavItemRadius,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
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
