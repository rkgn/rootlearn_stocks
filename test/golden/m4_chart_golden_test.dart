import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/chart_drill/presentation/chart_drill_screen.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_groups.dart';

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

Widget _wrap(Widget child, {Size size = const Size(390, 844)}) {
  return ProviderScope(
    overrides: [appConfigProvider.overrideWithValue(AppConfig.defaults())],
    child: MediaQuery(
      data: MediaQueryData(
        size: size,
        devicePixelRatio: 1,
        disableAnimations: true,
      ),
      child: MaterialApp(theme: RLTheme.dark(), home: child),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_loadFonts);

  testWidgets('chart drill timeframes golden', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(_wrap(const ChartDrillScreen()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byType(ChartDrillScreen),
      matchesGoldenFile('goldens/m4_chart_drill.png'),
    );
  });

  testWidgets('chart drill predict golden', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(_wrap(const ChartDrillScreen()));
    await tester.pump();
    await tester.tap(find.text('Predict'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byType(ChartDrillScreen),
      matchesGoldenFile('goldens/m4_chart_drill_predict.png'),
    );
  });

  testWidgets('chart panes golden', (tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _wrap(
        Scaffold(
          backgroundColor: RLTheme.dark().scaffoldBackgroundColor,
          body: ColoredBox(
            key: const Key('m4-chart-panes'),
            color: RLTheme.dark().scaffoldBackgroundColor,
            child: const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: GalleryCharts(),
            ),
          ),
        ),
        size: const Size(390, 1400),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await expectLater(
      find.byKey(const Key('m4-chart-panes')),
      matchesGoldenFile('goldens/m4_chart_panes.png'),
    );
  });

  testWidgets('chart drill tablet golden', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _wrap(const ChartDrillScreen(), size: const Size(1024, 768)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byType(ChartDrillScreen),
      matchesGoldenFile('goldens/m4_chart_drill_tablet.png'),
    );
  });
}
