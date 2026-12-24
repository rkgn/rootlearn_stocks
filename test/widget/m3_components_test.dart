import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_groups.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';

void main() {
  testWidgets('wrong answer shows explanation and marks', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: RLTheme.dark(),
        home: const Scaffold(body: GalleryFeedback()),
      ),
    );
    await tester.tap(find.text('Show a wrong answer'));
    await tester.pump();
    expect(find.text('✕'), findsOneWidget);
    expect(find.text('✓'), findsWidgets);
    expect(find.text('Not quite'), findsOneWidget);
    expect(find.textContaining('Correct answer:'), findsOneWidget);
  });

  testWidgets('reduced motion skips option shake offset', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          theme: RLTheme.dark(),
          home: const Scaffold(
            body: RlOptionTile(
              label: 'A loan to the company',
              state: RlOptionState.wrong,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final transform = tester.widget<Transform>(find.byType(Transform).first);
    expect(transform.transform.getTranslation().x, 0);
  });

  testWidgets('200 percent text keeps buttons readable', (tester) async {
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(390, 1600),
          textScaler: TextScaler.linear(2),
        ),
        child: MaterialApp(
          theme: RLTheme.dark(),
          home: const Scaffold(
            body: SingleChildScrollView(child: GalleryButtons()),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Continue'), findsWidgets);
  });
}
