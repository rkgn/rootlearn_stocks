import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/connectivity_gate/presentation/offline_overlay.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';
import 'package:rootlearn_stocks/ui/rl_chip.dart';
import 'package:rootlearn_stocks/ui/rl_feedback_banner.dart';
import 'package:rootlearn_stocks/ui/rl_progress.dart';
import 'package:rootlearn_stocks/ui/rl_tab_bar.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

Future<void> _loadFonts() async {
  Future<void> load(String family, List<String> assets) async {
    final loader = FontLoader(family);
    for (final asset in assets) {
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }

  await load('Outfit', const [
    'assets/fonts/static/Outfit-Medium.ttf',
    'assets/fonts/static/Outfit-SemiBold.ttf',
    'assets/fonts/static/Outfit-Bold.ttf',
    'assets/fonts/static/Outfit-ExtraBold.ttf',
  ]);
  await load('Inter', const [
    'assets/fonts/static/Inter-Regular.ttf',
    'assets/fonts/static/Inter-Medium.ttf',
    'assets/fonts/static/Inter-SemiBold.ttf',
    'assets/fonts/static/Inter-Bold.ttf',
  ]);
  await load('JetBrains Mono', const [
    'assets/fonts/static/JetBrainsMono-Regular.ttf',
    'assets/fonts/static/JetBrainsMono-Medium.ttf',
    'assets/fonts/static/JetBrainsMono-SemiBold.ttf',
    'assets/fonts/static/JetBrainsMono-Bold.ttf',
  ]);
}

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: RLTheme.dark(),
    home: Scaffold(
      backgroundColor: RLTheme.dark().scaffoldBackgroundColor,
      body: Center(child: child),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(_loadFonts);

  testWidgets('primary button golden', (tester) async {
    await tester.pumpWidget(
      _wrap(
        SizedBox(
          width: 320,
          child: RlPrimaryButton(
            label: 'Continue',
            icon: true,
            onPressed: () {},
          ),
        ),
      ),
    );
    await tester.pump();
    await expectLater(
      find.byType(RlPrimaryButton),
      matchesGoldenFile('goldens/primary_button.png'),
    );
  });

  testWidgets('tab bar golden', (tester) async {
    await tester.pumpWidget(
      _wrap(
        SizedBox(
          width: 360,
          child: RlTabBar(activeId: 'learn', onTab: (_) {}),
        ),
      ),
    );
    await tester.pump();
    await expectLater(
      find.byType(RlTabBar),
      matchesGoldenFile('goldens/tab_bar.png'),
    );
  });

  testWidgets('top bar golden', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const SizedBox(
          width: 360,
          child: RlTopBar(
            title: 'Reading candles',
            subtitle: 'Lesson 2 of 4',
            progress: 0.5,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byType(RlTopBar),
      matchesGoldenFile('goldens/top_bar.png'),
    );
  });

  testWidgets('feedback and chips golden', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const SizedBox(
          key: Key('gallery-components'),
          width: 340,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RlChip(label: 'Basics', selected: true),
              SizedBox(height: 8),
              RlCard(child: Text('Card')),
              SizedBox(height: 8),
              RlProgressBar(value: 0.4),
              SizedBox(height: 8),
              RlFeedbackBanner(
                correct: true,
                why: 'A share is part-ownership.',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byKey(const Key('gallery-components')),
      matchesGoldenFile('goldens/gallery_components.png'),
    );
  });

  testWidgets('offline overlay golden', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: RLTheme.dark(),
        home: OfflineOverlay(checking: false, onRetry: () {}),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await expectLater(
      find.byType(OfflineOverlay),
      matchesGoldenFile('goldens/offline_overlay.png'),
    );
  });
}
