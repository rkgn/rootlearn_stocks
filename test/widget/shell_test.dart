import 'package:content_schema/content_schema.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rootlearn_stocks/app/app.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_controller.dart';
import 'package:rootlearn_stocks/core/connectivity/connectivity_service.dart';
import 'package:rootlearn_stocks/core/persistence/app_database.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_tab_bar.dart';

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

class _OnlineController extends ConnectivityController {
  @override
  ConnectivityGateState build() {
    return const ConnectivityGateState(
      status: ConnectivityStatus.online,
      blocked: false,
      checking: false,
    );
  }
}

class _OfflineController extends ConnectivityController {
  @override
  ConnectivityGateState build() {
    return const ConnectivityGateState(
      status: ConnectivityStatus.offline,
      blocked: true,
      checking: false,
    );
  }
}

Future<Widget> _app({required ConnectivityController Function() gate}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  await db.completeOnboarding(dailyGoalMin: 10);
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(
        AppConfig.defaults().copyWith(
          environment: EnvironmentConfig.fromDefines(
            name: 'dev',
            logLevel: 'debug',
            debugGallery: true,
            firebaseEnabled: false,
          ),
        ),
      ),
      firebaseReadyProvider.overrideWithValue(false),
      databaseProvider.overrideWithValue(db),
      connectivityControllerProvider.overrideWith(gate),
    ],
    child: const RootLearnApp(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(_loadFonts);

  testWidgets('tab shell shows the four approved tabs', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(await _app(gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Learn'), findsWidgets);
    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Replay'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.byType(RlTabBar), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('../golden/goldens/app_shell.png'),
    );
  });

  testWidgets('offline overlay uses the approved copy', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(await _app(gate: _OfflineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Connect to the internet to continue'), findsOneWidget);
    expect(
      find.text(
        'RootLearn – Stocks needs an internet connection to continue. Your progress is saved.',
      ),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('../golden/goldens/offline_overlay_shell.png'),
    );
  });

  testWidgets('debug gallery shows shared components', (tester) async {
    tester.view.physicalSize = const Size(390, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(await _app(gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    final context = tester.element(find.byType(RlTabBar));
    GoRouter.of(context).go('/dev/gallery');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('Component gallery'), findsOneWidget);
    expect(find.text('Continue'), findsWidgets);
    expect(find.text('Buttons'), findsOneWidget);
    await expectLater(
      find.byType(RootLearnApp),
      matchesGoldenFile('../golden/goldens/gallery.png'),
    );
  });

  testWidgets('tablet shell uses the navigation rail', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(await _app(gate: _OnlineController.new));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(RlTabBar), findsNothing);
    expect(find.text('Learn'), findsWidgets);
    expect(find.text('Daily'), findsOneWidget);
  });

  testWidgets('theme is dark', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: RLTheme.dark(), home: const SizedBox()),
    );
    final theme = tester.widget<MaterialApp>(find.byType(MaterialApp)).theme!;
    expect(theme.brightness, Brightness.dark);
  });
}
