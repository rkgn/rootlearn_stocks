import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

class RlDisclaimer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: RLComponents.disclaimerPadV,
      ),
      child: Text(
        'Simulated educational data only. Not SEBI-registered investment advice.',
        textAlign: TextAlign.center,
        style: context.rlText.caption.copyWith(
          color: context.rlColors.textMuted,
        ),
      ),
    );
  }
}
