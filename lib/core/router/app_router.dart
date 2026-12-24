import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/core/responsive/window_class.dart';
import 'package:rootlearn_stocks/core/router/app_routes.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/features/chart_drill/presentation/chart_drill_screen.dart';
import 'package:rootlearn_stocks/features/coming_later/presentation/coming_later_screen.dart';
import 'package:rootlearn_stocks/features/gallery/presentation/gallery_screen.dart';
import 'package:rootlearn_stocks/features/learn_map/presentation/learn_screen.dart';
import 'package:rootlearn_stocks/features/legal/presentation/legal_screen.dart';
import 'package:rootlearn_stocks/features/lesson/presentation/lesson_screen.dart';
import 'package:rootlearn_stocks/features/mastery/presentation/mastery_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_complete_screen.dart';
import 'package:rootlearn_stocks/features/module/presentation/module_screen.dart';
import 'package:rootlearn_stocks/features/onboarding/application/onboarding_controller.dart';
import 'package:rootlearn_stocks/features/onboarding/presentation/onboarding_screens.dart';
import 'package:rootlearn_stocks/features/placement/presentation/placement_screen.dart';
import 'package:rootlearn_stocks/features/profile/presentation/settings_screen.dart';
import 'package:rootlearn_stocks/ui/rl_disclaimer.dart';
import 'package:rootlearn_stocks/ui/rl_nav_rail.dart';
import 'package:rootlearn_stocks/ui/rl_tab_bar.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final config = ref.watch(appConfigProvider);
  final refresh = ValueNotifier<int>(0);
  ref
    ..onDispose(refresh.dispose)
    ..listen(onboardingControllerProvider, (_, _) {
      refresh.value += 1;
    });
  return GoRouter(
    initialLocation: AppRoutes.learn,
    refreshListenable: refresh,
    redirect: (context, state) {
      final onboarding = ref.read(onboardingControllerProvider);
      final snapshot = onboarding.asData?.value;
      if (snapshot == null) return null;
      final path = state.uri.path;
      final onboardingPath =
          path == AppRoutes.disclaimer ||
          path == AppRoutes.onboarding ||
          path == AppRoutes.welcome ||
          path == AppRoutes.placement;
      if (!snapshot.done && !onboardingPath) return AppRoutes.disclaimer;
      if (snapshot.done &&
          (path == AppRoutes.disclaimer ||
              path == AppRoutes.onboarding ||
              path == AppRoutes.welcome)) {
        return AppRoutes.learn;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.disclaimer,
        builder: (context, state) => const DisclaimerScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const DailyGoalScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.placement,
        builder: (context, state) => PlacementScreen(
          source: state.uri.queryParameters['source'] ?? 'profile',
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.learn,
                builder: (context, state) => const LearnScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.daily,
                builder: (context, state) => const ComingLaterScreen(
                  title: 'Daily Challenge',
                  milestone: 'M10',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.replay,
                builder: (context, state) => const ComingLaterScreen(
                  title: 'Market Replay',
                  milestone: 'M11',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/learn/module/:moduleId',
        builder: (context, state) {
          final moduleId = state.pathParameters['moduleId'] ?? '';
          return ModuleScreen(moduleId: moduleId);
        },
      ),
      GoRoute(
        path: '/learn/module/:moduleId/mastery',
        builder: (context, state) =>
            MasteryScreen(moduleId: state.pathParameters['moduleId'] ?? ''),
      ),
      GoRoute(
        path: '/learn/module/:moduleId/complete',
        builder: (context, state) => ModuleCompleteScreen(
          moduleId: state.pathParameters['moduleId'] ?? '',
        ),
      ),
      GoRoute(
        path: '/lesson/:lessonId',
        builder: (context, state) =>
            LessonScreen(lessonId: state.pathParameters['lessonId'] ?? ''),
      ),
      GoRoute(
        path: AppRoutes.review,
        builder: (context, state) =>
            const ComingLaterScreen(title: 'Review Vault', milestone: 'M10'),
      ),
      GoRoute(
        path: AppRoutes.reviewSession,
        builder: (context, state) =>
            const ComingLaterScreen(title: 'Review session', milestone: 'M10'),
      ),
      GoRoute(
        path: AppRoutes.dailyRun,
        builder: (context, state) =>
            const ComingLaterScreen(title: 'Daily drills', milestone: 'M10'),
      ),
      GoRoute(
        path: '/replay/session/:seed',
        builder: (context, state) => ComingLaterScreen(
          title: 'Replay ${state.pathParameters['seed']}',
          milestone: 'M11',
        ),
      ),
      GoRoute(
        path: '/capstone/tips/:index',
        builder: (context, state) => ComingLaterScreen(
          title: 'Decode the Tip ${state.pathParameters['index']}',
          milestone: 'M11',
        ),
      ),
      GoRoute(
        path: '/profile/legal/:doc',
        builder: (context, state) =>
            LegalScreen(doc: state.pathParameters['doc'] ?? 'disclaimer'),
      ),
      if (config.environment.debugGallery || config.flags.debugGallery)
        GoRoute(
          path: AppRoutes.gallery,
          builder: (context, state) => const GalleryScreen(),
        ),
      if (config.environment.debugGallery || config.flags.debugGallery)
        GoRoute(
          path: AppRoutes.chartDrill,
          builder: (context, state) => const ChartDrillScreen(),
        ),
    ],
    errorBuilder: (context, state) => const ComingLaterScreen(
      title: 'Screen not found',
      milestone: 'navigation',
    ),
  );
});

class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final tabs = ['learn', 'daily', 'replay', 'profile'];
    final activeId = tabs[navigationShell.currentIndex];
    void onTab(String id) {
      navigationShell.goBranch(tabs.indexOf(id));
    }

    final rail = useNavigationRail(context);
    return Scaffold(
      backgroundColor: context.rlColors.bg,
      body: SafeArea(
        bottom: false,
        child: rail
            ? Row(
                children: [
                  RlNavRail(activeId: activeId, onTab: onTab),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(child: navigationShell),
                        const RlDisclaimer(),
                        SizedBox(height: MediaQuery.paddingOf(context).bottom),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  Expanded(child: navigationShell),
                  RlTabBar(activeId: activeId, onTab: onTab),
                  const RlDisclaimer(),
                  SizedBox(height: MediaQuery.paddingOf(context).bottom),
                ],
              ),
      ),
    );
  }
}
