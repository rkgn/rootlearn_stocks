import 'dart:async';
import 'dart:convert';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/onboarding/application/onboarding_controller.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_option_tile.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class PlacementScreen extends ConsumerStatefulWidget {
  const new({required this.source, super.key});

  final String source;

  @override
  ConsumerState<PlacementScreen> createState() => _PlacementScreenState();
}

class _PlacementScreenState extends ConsumerState<PlacementScreen> {
  PlacementPack? _pack;
  var _index = 0;
  int? _pick;
  final Map<String, int> _scoreByArea = <String, int>{
    'basics': 0,
    'charts': 0,
    'structure': 0,
    'fno': 0,
  };
  var _score = 0;
  String? _suggested;
  var _logged = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  static PlacementPack? _cached;
  static Future<PlacementPack?>? _loadPack;

  Future<void> _load() async {
    final pack = _cached ?? await (_loadPack ??= _readPack());
    if (!mounted) return;
    setState(() => _pack = pack);
    if (_logged) return;
    _logged = true;
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.placementStarted, <String, Object?>{
            'source': widget.source,
          }),
        );
  }

  static Future<PlacementPack?> _readPack() async {
    final raw = await rootBundle.loadString('assets/content/placement.json');
    final parsed = parsePlacementPack(contentMap(jsonDecode(raw)));
    _cached = parsed.pack;
    return parsed.pack;
  }

  String _suggest() {
    if ((_scoreByArea['basics'] ?? 0) < 2) return 'M1';
    if ((_scoreByArea['charts'] ?? 0) < 2) return 'M3';
    if ((_scoreByArea['structure'] ?? 0) < 2) return 'M6';
    return 'M12';
  }

  Future<void> _answer(int index) async {
    final pack = _pack;
    if (pack == null || _pick != null) return;
    final question = pack.questions[_index];
    final correct = index == question.correctIndex;
    setState(() {
      _pick = index;
      if (correct) {
        _score += 1;
        _scoreByArea[question.area] = (_scoreByArea[question.area] ?? 0) + 1;
      }
    });
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.drillAnswered, <String, Object?>{
            'drill_type': 'CHOICE',
            'module_id': 'PLACEMENT',
            'source': 'placement',
            'correct': correct,
            'attempt_no': 1,
            'duration_ms': 0,
          }),
        );
  }

  Future<void> _next() async {
    final pack = _pack;
    if (pack == null || _pick == null) return;
    if (_index + 1 < pack.questions.length) {
      setState(() {
        _index += 1;
        _pick = null;
      });
      return;
    }
    final suggested = _suggest();
    await ref
        .read(databaseProvider)
        .savePlacement(
          scoreByAreaJson: jsonEncode(_scoreByArea),
          suggestedModuleId: suggested,
          takenAt: ref.read(clockProvider).now(),
        );
    await ref
        .read(onboardingControllerProvider.notifier)
        .saveSuggestion(suggested);
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.placementFinished, <String, Object?>{
            'score_12': _score,
            'suggested_module': suggested,
            'source': widget.source,
          }),
        );
    if (widget.source == 'onboarding') {
      await ref
          .read(onboardingControllerProvider.notifier)
          .complete(placementTaken: true);
    }
    if (!mounted) return;
    setState(() => _suggested = suggested);
  }

  Future<void> _skip() async {
    await ref
        .read(analyticsPipelineProvider)
        .log(
          AnalyticsEvent(AnalyticsEvents.placementSkipped, <String, Object?>{
            'source': widget.source,
          }),
        );
    if (widget.source == 'onboarding') {
      await ref
          .read(onboardingControllerProvider.notifier)
          .complete(placementTaken: false);
    }
    if (!mounted) return;
    context.go(AppRoutes.learn);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final pack = _pack;
    if (pack == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final suggested = _suggested;
    if (suggested != null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(context.rlSpacing.xxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                Text(
                  'Suggested start: $suggested',
                  textAlign: TextAlign.center,
                  style: context.rlText.titleLg,
                ),
                SizedBox(height: context.rlSpacing.sm),
                Text(
                  'You scored $_score of 12. This is only a suggestion. Every chapter stays open. Risk (M11) and scam awareness (M15) are recommended for everyone.',
                  textAlign: TextAlign.center,
                  style: context.rlText.bodySm.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                const Spacer(),
                RlPrimaryButton(
                  label: 'Open suggested',
                  glow: true,
                  icon: true,
                  onPressed: () => context.go(AppRoutes.module(suggested)),
                ),
                SizedBox(height: context.rlSpacing.sm),
                RlSecondaryButton(
                  label: 'Browse all modules',
                  onPressed: () => context.go(AppRoutes.learn),
                ),
              ],
            ),
          ),
        ),
      );
    }
    final question = pack.questions[_index];
    final answered = _pick != null;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: 'Optional placement',
              subtitle: 'Drill ${_index + 1} of 12 · nothing gets locked',
              onBack: _skip,
              progress: (_index + 1) / pack.questions.length,
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(context.rlSpacing.xl),
                children: [
                  Text(
                    'OPTIONAL PLACEMENT · ${_index + 1}/12',
                    style: context.rlText.overline.copyWith(
                      color: colors.brandSoft,
                    ),
                  ),
                  SizedBox(height: context.rlSpacing.sm),
                  Text(question.prompt, style: context.rlText.title),
                  SizedBox(height: context.rlSpacing.md),
                  RlOptionList(
                    options: question.options,
                    correctIndex: question.correctIndex,
                    pickedIndex: _pick,
                    onPick: (index) {
                      if (!answered) unawaited(_answer(index));
                    },
                  ),
                  SizedBox(height: context.rlSpacing.md),
                  Text(
                    'Only suggests a starting chapter. Nothing gets locked.',
                    style: context.rlText.caption.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.rlSpacing.xl,
                context.rlSpacing.sm,
                context.rlSpacing.xl,
                context.rlSpacing.md,
              ),
              child: RlPrimaryButton(
                label: _index + 1 >= pack.questions.length
                    ? 'See suggestion'
                    : 'Next',
                enabled: answered,
                icon: true,
                onPressed: answered ? () => unawaited(_next()) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
