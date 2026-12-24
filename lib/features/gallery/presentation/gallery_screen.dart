import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:rootlearn_stocks/core/responsive/adaptive_layout.dart';
import 'package:rootlearn_stocks/core/responsive/window_class.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/connectivity_gate/presentation/offline_overlay.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_groups.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_nav_rail.dart';
import 'package:rootlearn_stocks/ui/rl_sheet.dart';
import 'package:rootlearn_stocks/ui/rl_top_bar.dart';

class GalleryScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _tab = 'learn';
  bool _chip = true;
  bool _showOffline = false;

  @override
  Widget build(BuildContext context) {
    if (_showOffline) {
      return OfflineOverlay(
        checking: false,
        onRetry: () => setState(() => _showOffline = false),
      );
    }
    final rail = useNavigationRail(context);
    final body = ListView(
      padding: EdgeInsets.symmetric(vertical: context.rlSpacing.lg),
      children: [
        const GallerySection(title: 'Buttons', child: GalleryButtons()),
        GallerySection(
          title: 'Top bar, tab bar and streak',
          child: GalleryChrome(
            tab: _tab,
            onTab: (id) => setState(() => _tab = id),
          ),
        ),
        const GallerySection(
          title: 'Modules and lessons',
          child: GalleryModules(),
        ),
        GallerySection(
          title: 'Chart panes',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GalleryCharts(),
              SizedBox(height: context.rlSpacing.md),
              RlPrimaryButton(
                label: 'Open chart drill',
                onPressed: () => context.go(AppRoutes.chartDrill),
              ),
            ],
          ),
        ),
        GallerySection(
          title: 'Cards, chips and progress',
          child: GalleryProgress(
            chipSelected: _chip,
            onChip: (value) => setState(() => _chip = value),
          ),
        ),
        const GallerySection(
          title: 'Sheets, dialogs and toasts',
          child: GalleryOverlays(),
        ),
        GallerySection(
          title: 'Open overlays',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RlSecondaryButton(
                label: 'Open bottom sheet',
                onPressed: () {
                  unawaited(
                    showRlBottomSheet<void>(
                      context: context,
                      title: 'Optional placement',
                      child: const Text(
                        'Only suggests a starting chapter. Nothing gets locked.',
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: context.rlSpacing.sm),
              RlSecondaryButton(
                label: 'Open dialog',
                onPressed: () {
                  unawaited(
                    showRlDialog<void>(
                      context: context,
                      title: 'Leave this lesson?',
                      body: 'Your answers on this card stay saved.',
                      primaryLabel: 'Stay',
                      secondaryLabel: 'Leave',
                    ),
                  );
                },
              ),
              SizedBox(height: context.rlSpacing.sm),
              RlSecondaryButton(
                label: 'Show toast',
                onPressed: () =>
                    showRlToast(context, 'Stop-loss hit · −₹1,240'),
              ),
            ],
          ),
        ),
        const GallerySection(
          title: 'Answer feedback',
          child: GalleryFeedback(),
        ),
        const GallerySection(title: 'Completion badge', child: GalleryBadge()),
        const GallerySection(
          title: 'Loading, empty, error, disabled and success',
          child: GalleryStates(),
        ),
        RlPrimaryButton(
          label: 'Show offline overlay',
          onPressed: () => setState(() => _showOffline = true),
        ),
        SizedBox(height: context.rlSpacing.xxl),
      ],
    );

    return Scaffold(
      backgroundColor: context.rlColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            RlTopBar(
              title: 'Component gallery',
              subtitle: 'Debug only',
              onBack: () => context.go(AppRoutes.learn),
              progress: 0.42,
            ),
            Expanded(
              child: rail
                  ? Row(
                      children: [
                        RlNavRail(
                          activeId: _tab,
                          onTab: (id) => setState(() => _tab = id),
                        ),
                        Expanded(child: RlAdaptiveBody(child: body)),
                      ],
                    )
                  : RlAdaptiveBody(child: body),
            ),
          ],
        ),
      ),
    );
  }
}
