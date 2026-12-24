import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:market_engine/market_engine.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/chart_drill/presentation/chart_drill_screen.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_groups.dart';

Widget _app(Widget home) {
  return ProviderScope(
    overrides: [appConfigProvider.overrideWithValue(AppConfig.defaults())],
    child: MaterialApp(
      theme: RLTheme.dark(),
      home: MediaQuery(
        data: const MediaQueryData(
          size: Size(390, 844),
          disableAnimations: true,
        ),
        child: home,
      ),
    ),
  );
}

void main() {
  testWidgets('chart drill switches timeframe and uses the spec lesson count', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_app(const ChartDrillScreen()));
    await tester.pump();

    expect(find.text('M5 · Multi-Timeframe'), findsOneWidget);
    expect(find.text('Drill 2 of 4'), findsOneWidget);
    expect(find.text('Drill 2 of 5'), findsNothing);
    expect(
      find.text('5-minute · last 1 session · one candle = 5 minutes'),
      findsOneWidget,
    );

    await tester.tap(find.text('W'));
    await tester.pump();
    expect(
      find.text('Weekly · last 16 weeks · one candle = 1 week'),
      findsOneWidget,
    );
    expect(find.text('NIFTY-SIM · W'), findsOneWidget);
  });

  testWidgets('predict replay offers bullish, bearish and wait', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_app(const ChartDrillScreen()));
    await tester.pump();
    await tester.tap(find.text('Predict'));
    await tester.pump();

    expect(find.text('Drill 3 of 4'), findsOneWidget);
    expect(find.text('Bullish'), findsOneWidget);
    expect(find.text('Bearish'), findsOneWidget);
    expect(find.text('Wait'), findsOneWidget);

    await tester.tap(find.text('Bullish'));
    await tester.pump();
    expect(find.text('Replaying the next 8 sessions…'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 320 * 8 + 40));
    expect(find.text('Good read.'), findsOneWidget);
  });

  testWidgets('stop-loss handle reports a drag across the price range', (
    tester,
  ) async {
    final series = ChartDrillSeries(MarketSimParams.defaults());
    var stop = series.replay[10].close;
    await tester.pumpWidget(
      MaterialApp(
        theme: RLTheme.dark(),
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return RlCandleChart(
                candles: series.replay.take(28).toList(),
                handlePrice: stop,
                onHandleChanged: (price) => setState(() => stop = price),
                priceDecimals: 2,
              );
            },
          ),
        ),
      ),
    );
    await tester.pump();
    final before = stop;
    await tester.drag(find.byType(RlCandleChart), const Offset(0, 80));
    await tester.pump();
    expect(stop, isNot(before));
  });

  testWidgets('gallery sample keeps M4 at 4 lessons', (tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: RLTheme.dark(),
        home: const Scaffold(
          body: SingleChildScrollView(child: GalleryModules()),
        ),
      ),
    );
    expect(find.textContaining('4 lessons'), findsWidgets);
    expect(find.textContaining('5 lessons'), findsNothing);
  });

  testWidgets('chart morph and pan stay inside a frame budget', (tester) async {
    final series = ChartDrillSeries(MarketSimParams.defaults());
    await tester.pumpWidget(
      MaterialApp(
        theme: RLTheme.dark(),
        home: Scaffold(
          body: RlCandleChart(
            candles: series.candlesFor(ChartDrillTimeframe.m5),
            previousCandles: series.candlesFor(ChartDrillTimeframe.weekly),
            morphToken: 'perf',
            panZoom: true,
            showEma: true,
            showRsi: true,
            showMacd: true,
            height: 420,
          ),
        ),
      ),
    );
    final watch = Stopwatch()..start();
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    watch.stop();
    final averageMs = watch.elapsedMicroseconds / 30 / 1000;
    // Widget-test timings include framework overhead and are not device GPU
    // frames. The product target is under 12 ms of chart work on a budget phone.
    // ignore: avoid_print
    print('chart widget-test average pump: ${averageMs.toStringAsFixed(2)} ms');
    expect(averageMs, lessThan(80));
  });
}
