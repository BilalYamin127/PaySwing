import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/enums.dart';
import '../../domain/providers/app_data_providers.dart';
import '../../features/bills/view/bills_screen.dart';
import '../../features/home/view/home_screen.dart';
import '../../features/income/view/income_screen.dart';
import '../../features/insights/view/insights_screen.dart';
import '../../features/onboarding/view/onboarding_screen.dart';
import '../../features/onboarding/view/splash_screen.dart';
import '../../features/quick_add/view/quick_add_screen.dart';
import '../../features/settings/view/categories_screen.dart';
import '../../features/settings/view/settings_screen.dart';
import '../widgets/app_shell.dart';
import 'routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  // null while settings load; then whether onboarding is done.
  final onboarded = ValueNotifier<bool?>(null);
  ref.listen(
    settingsStreamProvider,
    (_, next) => onboarded.value = next.value?.onboardingComplete,
    fireImmediately: true,
  );

  final router = GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: onboarded,
    redirect: (_, state) {
      final done = onboarded.value;
      final at = state.matchedLocation;
      if (done == null) return at == AppRoutes.splash ? null : AppRoutes.splash;
      if (!done) {
        return at == AppRoutes.onboarding ? null : AppRoutes.onboarding;
      }
      if (at == AppRoutes.splash || at == AppRoutes.onboarding) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(navigationShell: shell),
        branches: [
          for (final (path, screen) in const [
            (AppRoutes.home, HomeScreen()),
            (AppRoutes.bills, BillsScreen()),
            (AppRoutes.income, IncomeScreen()),
            (AppRoutes.insights, InsightsScreen()),
          ])
            StatefulShellBranch(
              routes: [GoRoute(path: path, builder: (_, _) => screen)],
            ),
        ],
      ),
      GoRoute(
        path: AppRoutes.add,
        parentNavigatorKey: rootKey,
        pageBuilder: (_, state) {
          final query = state.uri.queryParameters;
          return MaterialPage(
            fullscreenDialog: true,
            child: QuickAddScreen(
              editId: int.tryParse(query['id'] ?? ''),
              initialType: query['type'] == 'income'
                  ? TransactionType.income
                  : TransactionType.expense,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        parentNavigatorKey: rootKey,
        builder: (_, _) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'categories',
            builder: (_, _) => const CategoriesScreen(),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    onboarded.dispose();
  });
  return router;
}
