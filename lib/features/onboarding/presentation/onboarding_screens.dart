import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/onboarding/application/onboarding_controller.dart';
import 'package:rootlearn_stocks/features/onboarding/presentation/welcome_hero.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_logo.dart';

class DisclaimerScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<DisclaimerScreen> createState() => _DisclaimerScreenState();
}

class _DisclaimerScreenState extends ConsumerState<DisclaimerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref.read(onboardingControllerProvider.notifier).logStep('disclaimer'),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xxl,
            context.rlSpacing.xl,
            context.rlSpacing.xxl,
            context.rlSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const RlWordmark(),
              const Spacer(),
              Text('Before you start', style: context.rlText.headline),
              SizedBox(height: context.rlSpacing.md),
              Text(
                'Simulated educational data only. Not SEBI-registered investment advice.',
                style: context.rlText.body.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: context.rlSpacing.md),
              Text(
                'RootLearn – Stocks teaches how markets work. It does not recommend buying or selling any security, and it does not use real tickers.',
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: context.rlSpacing.md),
              Text(
                'F&O content is marked 18+. You can confirm that later, the first time you open an F&O chapter. Nothing is locked.',
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const Spacer(),
              RlPrimaryButton(
                label: 'I understand',
                glow: true,
                icon: true,
                onPressed: () async {
                  await ref
                      .read(onboardingControllerProvider.notifier)
                      .acceptDisclaimer();
                  if (!context.mounted) return;
                  context.go(AppRoutes.onboarding);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DailyGoalScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<DailyGoalScreen> createState() => _DailyGoalScreenState();
}

class _DailyGoalScreenState extends ConsumerState<DailyGoalScreen> {
  var _goal = 10;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref.read(onboardingControllerProvider.notifier).logStep('daily_goal'),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.rlSpacing.xxl,
            context.rlSpacing.xl,
            context.rlSpacing.xxl,
            context.rlSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Daily goal', style: context.rlText.headline),
              SizedBox(height: context.rlSpacing.sm),
              Text(
                'How long do you want to practise each day? You can change this later.',
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: context.rlSpacing.xl),
              for (final minutes in const <int>[5, 10, 15]) ...[
                _GoalTile(
                  minutes: minutes,
                  selected: _goal == minutes,
                  onTap: () => setState(() => _goal = minutes),
                ),
                SizedBox(height: context.rlSpacing.sm),
              ],
              const Spacer(),
              RlPrimaryButton(
                label: 'Continue',
                glow: true,
                icon: true,
                onPressed: () async {
                  await ref
                      .read(onboardingControllerProvider.notifier)
                      .setDailyGoal(_goal);
                  if (!context.mounted) return;
                  context.go(AppRoutes.welcome);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalTile extends StatelessWidget {
  const new({
    required this.minutes,
    required this.selected,
    required this.onTap,
  });

  final int minutes;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? colors.brandOverlaySubtle : colors.surface,
          borderRadius: BorderRadius.circular(context.rlRadii.lg),
          border: Border.all(
            color: selected ? colors.brand : colors.borderStrong,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.rlSpacing.lg),
          child: Text(
            '$minutes min',
            style: context.rlText.titleSm.copyWith(
              color: selected ? colors.brandSoft : colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class WelcomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref.read(onboardingControllerProvider.notifier).logStep('start_choice'),
      );
    });
  }

  Future<void> _finish({required String next}) async {
    await ref
        .read(onboardingControllerProvider.notifier)
        .complete(placementTaken: false);
    if (!mounted) return;
    context.go(next);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: <Color>[
                        colors.brandOverlayMedium,
                        colors.brandOverlaySubtle.withValues(alpha: 0),
                      ],
                    ),
                  ),
                  child: const SizedBox(width: 340, height: 340),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.rlSpacing.xxl,
                    context.rlSpacing.md,
                    context.rlSpacing.xxl,
                    0,
                  ),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: RlWordmark(size: 22),
                  ),
                ),
                const WelcomeHero(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.rlSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          style: context.rlText.display.copyWith(height: 1.08),
                          children: [
                            const TextSpan(text: 'Understand the tip '),
                            TextSpan(
                              text: 'before',
                              style: TextStyle(color: colors.brand),
                            ),
                            const TextSpan(text: ' you take it.'),
                          ],
                        ),
                      ),
                      SizedBox(height: context.rlSpacing.md),
                      Text(
                        'From “what is a share?” to charts, financials, option chains and open interest. Learn by touching real-looking charts, all generated for practice.',
                        style: context.rlText.bodySm.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.rlSpacing.xxl,
                    0,
                    context.rlSpacing.xxl,
                    context.rlSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      RlPrimaryButton(
                        label: 'Start from basics',
                        glow: true,
                        icon: true,
                        onPressed: () =>
                            unawaited(_finish(next: AppRoutes.module('M1'))),
                      ),
                      SizedBox(height: context.rlSpacing.sm),
                      RlSecondaryButton(
                        label: 'Jump to any chapter',
                        onPressed: () =>
                            unawaited(_finish(next: AppRoutes.learn)),
                      ),
                      TextButton(
                        onPressed: () => context.go(
                          '${AppRoutes.placement}?source=onboarding',
                        ),
                        child: Text(
                          'Not sure where to start? Take a 3-minute placement →',
                          style: context.rlText.label.copyWith(
                            color: colors.brandSoft,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        'No sign-up · Every chapter is open · 18+ for F&O content',
                        textAlign: TextAlign.center,
                        style: context.rlText.caption.copyWith(
                          color: colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
