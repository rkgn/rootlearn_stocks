import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';

class RlTopBar extends StatelessWidget {
  const new({
    required this.title,
    this.subtitle,
    this.onBack,
    this.trailing,
    this.progress,
    super.key,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        RLComponents.topBarPadH,
        RLComponents.topBarPadTop,
        RLComponents.topBarPadH,
        RLComponents.topBarPadBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (onBack != null) ...[
                RlIconButton(
                  asset: RlIcons.back,
                  onPressed: onBack,
                  semanticLabel: 'Back',
                ),
                SizedBox(width: context.rlSpacing.sm + context.rlSpacing.xxs),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.rlText.appBarTitle),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: context.rlText.caption.copyWith(
                          color: context.rlColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
          if (progress != null) ...[
            SizedBox(height: context.rlSpacing.sm + context.rlSpacing.xxs),
            RlProgressBar(value: progress!),
          ],
        ],
      ),
    );
  }
}
