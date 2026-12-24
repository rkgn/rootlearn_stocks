import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class LegalScreen extends StatelessWidget {
  const new({required this.doc, super.key});

  final String doc;

  @override
  Widget build(BuildContext context) {
    final copy = switch (doc) {
      'privacy' => 'RootLearn – Stocks collects anonymous usage events and crash reports so the lessons can be improved. No name, email, phone number, location or free text is collected. You can turn both off in Settings.',
      'licences' => 'Fonts: Outfit, Inter and JetBrains Mono, SIL Open Font License 1.1. Icons: Lucide, ISC licence. Full licence texts ship with the app.',
      _ => 'Simulated educational data only. Not SEBI-registered investment advice. This app is for learning. It does not provide tips, signals or recommendations.',
    };
    return Scaffold(
      backgroundColor: context.rlColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: doc == 'privacy'
                  ? 'Privacy'
                  : doc == 'licences'
                  ? 'Licences'
                  : 'Disclaimer',
              onBack: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(context.rlSpacing.xl),
                child: Text(copy, style: context.rlText.body),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
