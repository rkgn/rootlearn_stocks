import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/analytics/analytics_events.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/profile/application/settings_controller.dart';
import 'package:rootlearn_stocks/ui/rl_card.dart';

class SettingsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final config = ref.watch(appConfigProvider);
    final debugEvents = config.environment.debugGallery
        ? ref.watch(analyticsPipelineProvider).debugLog
        : const <AnalyticsEvent>[];
    return ListView(
      padding: EdgeInsets.all(context.rlSpacing.xl),
      children: [
        Text('Profile & Settings', style: context.rlText.titleLg),
        SizedBox(height: context.rlSpacing.sm),
        Text(
          'Anonymous usage data helps improve the lessons. No name, email or location is collected.',
          style: context.rlText.bodySm.copyWith(
            color: context.rlColors.textSecondary,
          ),
        ),
        SizedBox(height: context.rlSpacing.lg),
        settings.when(
          loading: () => const RlCard(child: Text('Loading settings…')),
          error: (error, _) => RlCard(
            child: Text(
              'Settings could not be loaded. Your progress is saved.',
              style: context.rlText.body,
            ),
          ),
          data: (value) => RlCard(
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Share anonymous usage data',
                    style: context.rlText.body,
                  ),
                  subtitle: Text(
                    'On by default. Turn off to stop analytics immediately.',
                    style: context.rlText.caption.copyWith(
                      color: context.rlColors.textSecondary,
                    ),
                  ),
                  value: !value.analyticsOptOut,
                  activeThumbColor: context.rlColors.textOnBrand,
                  activeTrackColor: context.rlColors.brand,
                  onChanged: (share) {
                    unawaited(
                      ref
                          .read(settingsControllerProvider.notifier)
                          .setAnalyticsOptOut(!share),
                    );
                  },
                ),
                Divider(color: context.rlColors.borderSubtle),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Send crash reports', style: context.rlText.body),
                  subtitle: Text(
                    'Helps fix crashes. Reports never include personal details.',
                    style: context.rlText.caption.copyWith(
                      color: context.rlColors.textSecondary,
                    ),
                  ),
                  value: !value.crashReportsOptOut,
                  activeThumbColor: context.rlColors.textOnBrand,
                  activeTrackColor: context.rlColors.brand,
                  onChanged: (send) {
                    unawaited(
                      ref
                          .read(settingsControllerProvider.notifier)
                          .setCrashOptOut(!send),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        if (config.environment.debugGallery) ...[
          SizedBox(height: context.rlSpacing.lg),
          RlCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Debug events', style: context.rlText.titleSm),
                SizedBox(height: context.rlSpacing.sm),
                if (debugEvents.isEmpty)
                  Text(
                    'No analytics events recorded in this session yet.',
                    style: context.rlText.bodySm.copyWith(
                      color: context.rlColors.textSecondary,
                    ),
                  )
                else
                  for (final event in debugEvents.reversed.take(12))
                    Padding(
                      padding: EdgeInsets.only(bottom: context.rlSpacing.xs),
                      child: Text(
                        event.name,
                        style: context.rlText.caption.copyWith(
                          color: context.rlColors.textSecondary,
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ],
        SizedBox(height: context.rlSpacing.lg),
        RlCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Legal', style: context.rlText.titleSm),
              TextButton(
                onPressed: () =>
                    context.push('${AppRoutes.placement}?source=profile'),
                child: Text(
                  'Retake placement',
                  style: context.rlText.label.copyWith(
                    color: context.rlColors.brandSoft,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.legal('disclaimer')),
                child: Text(
                  'Disclaimer',
                  style: context.rlText.label.copyWith(
                    color: context.rlColors.brandSoft,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.legal('privacy')),
                child: Text(
                  'Privacy',
                  style: context.rlText.label.copyWith(
                    color: context.rlColors.brandSoft,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.legal('licences')),
                child: Text(
                  'Open-source licences',
                  style: context.rlText.label.copyWith(
                    color: context.rlColors.brandSoft,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
