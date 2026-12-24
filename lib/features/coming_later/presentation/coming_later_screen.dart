import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class ComingLaterScreen extends StatelessWidget {
  const new({
    required this.title,
    required this.milestone,
    this.subtitle,
    this.showTopBar = true,
    super.key,
  });

  final String title;
  final String milestone;
  final String? subtitle;
  final bool showTopBar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showTopBar) RlTopBar(title: title, subtitle: subtitle),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(context.rlSpacing.xl),
            child: RlCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: context.rlText.title),
                  SizedBox(height: context.rlSpacing.sm),
                  Text(
                    'This screen is coming in a later milestone ($milestone). '
                    'The tab shell, settings and offline gate are already live.',
                    style: context.rlText.body.copyWith(
                      color: context.rlColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
