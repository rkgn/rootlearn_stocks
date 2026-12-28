import 'dart:math' as math;

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/charts/charts.dart';
import 'package:rootlearn_stocks/core/theme/rl_chart_theme.dart';
import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/chart_drill/presentation/chart_drill_screen.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/context_card.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/session_builder_card.dart';

Future<void> _show(
  WidgetTester tester,
  Widget page, {
  double height = 844,
}) async {
  tester.view.physicalSize = Size(360, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [appConfigProvider.overrideWithValue(AppConfig.defaults())],
      child: MaterialApp(theme: RLTheme.dark(), home: page),
    ),
  );
}

void main() {
  test(
    '40 candles sweep at the prototype rate with an eased leading candle',
    () {
      int started(int ms) => List.generate(
        40,
        (i) => RLMotion.barProgress(
          ms / RLMotion.chartDrawToken.inMilliseconds,
          i,
          40,
          RLChartDims.revealLead,
        ),
      ).where((t) => t > 0).length;

      expect(started(0), 0);
      expect(started(300), 16);
      expect(started(450), 23);
      expect(started(900), 40);
      expect(RLMotion.easeBar(0.5), 0.875);
      expect(RLMotion.sheetOffset(0.7), closeTo(-0.02, 0.001));
      expect(RLMotion.sheetOffset(1), 0);
    },
  );

  testWidgets(
    'each timeframe restarts its price counter and settles at the close',
    (tester) async {
      await _show(tester, const ChartDrillScreen());
      final plot = find.byType(RlCandleChart);
      String last() => formatChartPrice(
        tester.widget<RlCandleChart>(plot).candles.last.close,
      );
      for (final label in ['5m', '1h', 'D', 'W']) {
        if (label != '5m') {
          await tester.tap(find.text(label));
          await tester.pump();
        }
        expect(find.text('0'), findsOneWidget);
        await tester.pump(const Duration(milliseconds: 250));
        expect(find.text(last()), findsNothing);
        await tester.pump(const Duration(milliseconds: 250));
        expect(find.text(last()), findsOneWidget);
      }
    },
  );

  testWidgets(
    'replay reveals exactly one close per tick, grades and resets on a short phone',
    (tester) async {
      await _show(tester, const ChartDrillScreen(), height: 640);
      await tester.tap(find.text('Predict'));
      await tester.pumpAndSettle();
      final plot = find.byType(RlCandleChart);
      RlCandleChart chart() => tester.widget<RlCandleChart>(plot);
      final size = tester.getSize(plot);
      final bars = chart().candles;
      final priorHigh = bars.take(27).map((bar) => bar.high).reduce(math.max);
      expect(chart().levels.single.price, priorHigh);
      expect(chart().revealCount, 28);
      expect(find.textContaining('430.55'), findsNothing);
      await tester.ensureVisible(find.text('Wait'));
      await tester.tap(find.text('Wait'));
      await tester.pump();
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 319));
        expect(chart().revealCount, 28 + i);
        expect(find.text('Not quite.'), findsNothing);
        await tester.pump(const Duration(milliseconds: 1));
        expect(chart().revealCount, 29 + i);
        expect(tester.getSize(plot), size);
      }
      await tester.pumpAndSettle();
      expect(find.text('Not quite.'), findsOneWidget);
      expect(
        find.textContaining('Bullish · ₹415.66 → ₹430.55 (+3.58%)'),
        findsOneWidget,
      );
      expect(
        find.textContaining('prior high of ₹${priorHigh.toStringAsFixed(2)}'),
        findsOneWidget,
      );
      expect(tester.getSize(plot), size);
      await tester.ensureVisible(find.text('Try again'));
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(chart().revealCount, 28);
      expect(find.textContaining('430.55'), findsNothing);
      expect(find.text('Bearish'), findsOneWidget);
    },
  );

  testWidgets(
    'changing modes or closing the screen cancels pending replay ticks',
    (tester) async {
      await _show(tester, const ChartDrillScreen());
      for (final leave in [false, true]) {
        await tester.tap(find.text('Predict'));
        await tester.pumpAndSettle();
        expect(
          tester.widget<RlCandleChart>(find.byType(RlCandleChart)).revealCount,
          28,
        );
        await tester.tap(find.text('Bearish'));
        await tester.pump(const Duration(milliseconds: 320));
        if (leave) {
          await tester.pumpWidget(const SizedBox());
        } else {
          await tester.tap(find.text('Timeframes'));
        }
        await tester.pump();
        await tester.pump(const Duration(seconds: 3));
        expect(find.text('Not quite.'), findsNothing);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets(
    'context reveals the outcome on request and hides it on a new example',
    (tester) async {
      await _show(tester, const Scaffold(body: ContextCard()));
      RlStripChart strip() =>
          tester.widget<RlStripChart>(find.byType(RlStripChart));
      final before = strip().candles.length;
      expect(find.textContaining('next candles close higher'), findsNothing);
      await tester.tap(find.text('Show what happened next →'));
      await tester.pump();
      expect(strip().candles.length, greaterThan(before));
      expect(find.textContaining('next candles close higher'), findsOneWidget);
      await tester.tap(find.text('Mid-range'));
      await tester.pumpAndSettle();
      expect(strip().candles.length, strip().markIndex! + 1);
      expect(find.textContaining('next candles keep falling'), findsNothing);
      expect(find.text('Show what happened next →'), findsOneWidget);
    },
  );

  testWidgets('dragging the session forward and back rebuilds the candle', (
    tester,
  ) async {
    final indices = <int>[];
    await _show(
      tester,
      Scaffold(
        body: SessionBuilderCard(
          seed: 5150,
          initialIndex: 0,
          onIndexChanged: indices.add,
        ),
      ),
    );
    final rect = tester.getRect(find.byType(SessionBuilderCard));
    final start = rect.topLeft + const Offset(20, 60);
    final drag = await tester.startGesture(start);
    await drag.moveBy(const Offset(30, 0));
    await drag.moveBy(const Offset(65, 0));
    await tester.pump();
    expect(find.textContaining('So far'), findsOneWidget);
    await drag.moveTo(start + const Offset(270, 0));
    await tester.pump();
    expect(find.textContaining('Session over'), findsOneWidget);
    final end = indices.last;
    await drag.moveTo(start);
    await drag.up();
    await tester.pump();
    expect(indices.last, lessThan(end));
    expect(find.textContaining('Session over'), findsNothing);
  });
}
