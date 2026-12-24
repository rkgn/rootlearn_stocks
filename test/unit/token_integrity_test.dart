import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_colors.dart';
import 'package:rootlearn_stocks/core/theme/rl_spacing.dart';

void main() {
  test('dark tokens match design_tokens.json', () {
    final json = jsonDecode(
      File('assets/tokens/design_tokens.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final dark = json['color'] as Map<String, dynamic>;
    final tokens = dark['dark'] as Map<String, dynamic>;
    expect(tokens['bg'], '#070B14');
    expect(tokens['brand'], '#F5B820');
    expect(tokens['marketUp'], '#1FBF7A');
    expect(tokens['marketDown'], '#E5484D');
    expect(RLColors.dark.bg.toARGB32(), 0xFF070B14);
    expect(RLColors.dark.brand.toARGB32(), 0xFFF5B820);
    expect(RLColors.dark.marketUp.toARGB32(), 0xFF1FBF7A);
    expect(RLColors.dark.marketDown.toARGB32(), 0xFFE5484D);
    expect(RLColors.dark.feedbackCorrect.toARGB32(), 0xFFFFC53D);
    expect(RLChartTheme.dark.volumeUp.toARGB32(), 0x611FBF7A);
    expect(RLChartTheme.dark.volumeDown.toARGB32(), 0x61E5484D);
    expect(RLSpacing.screenPaddingCompactToken, 20);
    expect(RLBreakpoints.medium, 600);
  });

  test('light tokens are defined but unused by the launch theme mode', () {
    expect(RLColors.light.bg.toARGB32(), 0xFFF7F4EC);
    expect(RLColors.light.brandEmphasis.toARGB32(), 0xFF7A5204);
  });
}
