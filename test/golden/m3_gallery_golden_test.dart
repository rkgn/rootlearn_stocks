import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_groups.dart';
import 'package:rootlearn_stocks/ui/rl_nav_rail.dart';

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

Widget _wrap(
  Widget child, {
  Size size = const Size(390, 844),
  double textScale = 1,
  bool reduceMotion = true,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: size,
      devicePixelRatio: 1,
      textScaler: TextScaler.linear(textScale),
      disableAnimations: reduceMotion,
    ),
    child: MaterialApp(
      theme: RLTheme.dark(),
      home: Scaffold(
        backgroundColor: RLTheme.dark().scaffoldBackgroundColor,
        body: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ColoredBox(
              key: const Key('m3-golden'),
              color: RLTheme.dark().scaffoldBackgroundColor,
              child: SizedBox(width: size.width - 32, child: child),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _pumpGroup(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(390, 1200),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_wrap(child, size: size, textScale: textScale));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_loadFonts);

  testWidgets('buttons golden', (tester) async {
    await _pumpGroup(tester, const GalleryButtons());
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_buttons.png'),
    );
  });

  testWidgets('chrome golden', (tester) async {
    await _pumpGroup(tester, GalleryChrome(tab: 'learn', onTab: (_) {}));
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_chrome.png'),
    );
  });

  testWidgets('modules golden', (tester) async {
    await _pumpGroup(tester, const GalleryModules());
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_modules.png'),
    );
  });

  testWidgets('progress golden', (tester) async {
    await _pumpGroup(
      tester,
      GalleryProgress(chipSelected: true, onChip: (_) {}),
    );
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_progress.png'),
    );
  });

  testWidgets('overlays golden', (tester) async {
    await _pumpGroup(tester, const GalleryOverlays());
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_overlays.png'),
    );
  });

  testWidgets('feedback golden', (tester) async {
    await _pumpGroup(tester, const GalleryFeedback());
    await tester.tap(find.text('Show a wrong answer'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_feedback.png'),
    );
  });

  testWidgets('badge golden', (tester) async {
    await _pumpGroup(tester, const GalleryBadge());
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_badge.png'),
    );
  });

  testWidgets('states golden', (tester) async {
    await _pumpGroup(
      tester,
      const GalleryStates(),
      size: const Size(390, 1400),
    );
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_states.png'),
    );
  });

  testWidgets('tablet modules golden', (tester) async {
    await _pumpGroup(
      tester,
      const GalleryModules(),
      size: const Size(1024, 900),
    );
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_modules_tablet.png'),
    );
  });

  testWidgets('tablet chrome with rail golden', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _wrap(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 640,
              child: RlNavRail(activeId: 'learn', onTab: (_) {}),
            ),
            const SizedBox(width: 24),
            const Expanded(child: GalleryModules()),
          ],
        ),
        size: const Size(1024, 768),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_tablet.png'),
    );
  });

  testWidgets('200 percent text golden', (tester) async {
    await _pumpGroup(
      tester,
      const GalleryButtons(),
      size: const Size(390, 1400),
      textScale: 2,
    );
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_buttons_text200.png'),
    );
  });

  testWidgets('200 percent modules golden', (tester) async {
    await _pumpGroup(
      tester,
      const GalleryModules(),
      size: const Size(390, 1800),
      textScale: 2,
    );
    await expectLater(
      find.byKey(const Key('m3-golden')),
      matchesGoldenFile('goldens/m3_modules_text200.png'),
    );
  });
}
