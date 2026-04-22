import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/app/router/app_constants.dart';
import 'package:secure_wealth_guardian/features/markets/markets_screens.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:secure_wealth_guardian/app/navigation/main_shell.dart';
import 'package:secure_wealth_guardian/features/main_functionality/cards/cards_screen.dart';
import 'package:secure_wealth_guardian/features/main_interface/dashboard/dashboard_screen_new.dart';
import 'package:secure_wealth_guardian/features/stocks/screens/stocks_screen_new.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/habits_dashboard_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/spending_trends_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/savings_trends_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/portfolio_trends_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/wealth_actions_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/activities_list_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/presentation/screens/app_tour_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/onboarding/presentation/screens/feature_tutorial_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/presentation/screens/alerts_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/presentation/screens/alert_settings_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/presentation/screens/alert_thresholds_screen.dart';
import 'package:secure_wealth_guardian/features/auth/screens/auth_screens.dart'
    as auth;
import 'package:secure_wealth_guardian/features/main_functionality/accounts/screens/accounts_screen.dart';
import 'package:secure_wealth_guardian/features/main_functionality/transactions/screens/transfer_money_screen.dart';
import 'package:secure_wealth_guardian/features/main_functionality/deposits/deposits_screens.dart';
import 'package:secure_wealth_guardian/features/main_interface/insights/insights_screens.dart';
import 'package:secure_wealth_guardian/features/assistant/assistant_screens.dart';
import 'package:secure_wealth_guardian/features/profile_settings/profile/profile_screens.dart';
import 'package:secure_wealth_guardian/features/profile_settings/security/security_center_screen.dart';
import 'package:secure_wealth_guardian/features/portfolio/portfolio_screens.dart';
import 'package:secure_wealth_guardian/features/goals/goals_screens.dart';
import 'package:secure_wealth_guardian/features/profile_settings/support/support_screen.dart';
import 'package:secure_wealth_guardian/features/profile_settings/settings/settings_screen.dart';
import 'package:secure_wealth_guardian/features/user_engagement/notifications/notifications_screen.dart';

// ============== NAVIGATOR KEYS ==============
/// Root navigator key for top-level navigation (when needed outside shell)
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Shell navigator key for shell-level navigation (bottom nav tabs)
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>();

// ============== ROUTER CONFIGURATION ==============
/// GoRouter instance for the entire app
/// Uses ShellRoute to maintain persistent bottom navigation + drawer
final goRouterProvider = Provider<GoRouter>((ref) {
  final sessionManager = ref.watch(sessionManagerProvider);
  final onboardingRepo = ref.watch(onboardingRepositoryProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: MainRoutes.home,
    redirect: (context, state) async {
      final isValid = await sessionManager.isSessionValid();
      final isAuthRoute =
          state.matchedLocation.startsWith('/login') ||
          state.matchedLocation.startsWith('/otp') ||
          state.matchedLocation.startsWith('/mpin') ||
          state.matchedLocation.startsWith('/biometric') ||
          state.matchedLocation.startsWith('/splash');
      final isOnboardingRoute =
          state.matchedLocation == OnboardingRoutes.onboarding;

      // Not authenticated, redirect to login
      if (!isValid && !isAuthRoute && !isOnboardingRoute) {
        return AuthRoutes.login;
      }

      // Authenticated, check onboarding status
      if (isValid && !isOnboardingRoute) {
        final isOnboardingCompleted = await onboardingRepo
            .isOnboardingCompleted();

        // Show onboarding if not completed
        if (!isOnboardingCompleted) {
          return OnboardingRoutes.onboarding;
        }

        // Restore last route if on home
        if (state.matchedLocation == MainRoutes.home) {
          final lastRoute = sessionManager.getLastRoute();
          if (lastRoute != null && lastRoute != MainRoutes.home) {
            return lastRoute;
          }
        }
      }

      return null;
    },

    // Error page
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        appBar: AppBar(title: const Text('Page Not Found')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('404 - Route not found'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go(MainRoutes.home),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    ),

    // Route definitions
    routes: [
      // ==================== AUTH ROUTES (Outside Shell) ====================
      // These routes do NOT show the navigation shell
      GoRoute(
        path: AuthRoutes.splash,
        builder: (context, state) => const auth.SplashScreen(),
      ),
      GoRoute(
        path: AuthRoutes.login,
        builder: (context, state) => const auth.LoginScreen(),
      ),
      GoRoute(
        path: AuthRoutes.otpVerification,
        builder: (context, state) => const auth.OtpVerificationScreen(),
      ),
      GoRoute(
        path: AuthRoutes.mpinSetup,
        builder: (context, state) => const auth.MpinSetupScreen(),
      ),
      GoRoute(
        path: AuthRoutes.biometricSetup,
        builder: (context, state) => const auth.BiometricSetupScreen(),
      ),
      GoRoute(
        path: AuthRoutes.deviceVerification,
        builder: (context, state) => const auth.DeviceVerificationScreen(),
      ),
      GoRoute(
        path: AuthRoutes.forgotPassword,
        builder: (context, state) => const auth.ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AuthRoutes.forgotUsername,
        builder: (context, state) => const auth.ForgotUsernameScreen(),
      ),
      GoRoute(
        path: AuthRoutes.captchaVerification,
        builder: (context, state) => const auth.CaptchaVerificationScreen(),
      ),

      // ==================== ONBOARDING ROUTES (Outside Shell) ====================
      // These routes do NOT show the navigation shell
      GoRoute(
        path: OnboardingRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: OnboardingRoutes.appTour,
        builder: (context, state) => const AppTourScreen(),
      ),
      GoRoute(
        path: OnboardingRoutes.featureTutorial,
        builder: (context, state) {
          final featureName = state.uri.queryParameters['feature'] ?? 'unknown';
          return FeatureTutorialScreen(featureName: featureName);
        },
      ),

      // ==================== MAIN APP (Inside Shell with Navigation) ====================
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) {
          // Save current route on navigation
          final sessionManager = ref.read(sessionManagerProvider);
          sessionManager.saveLastRoute(state.uri.toString());

          return MainShell(currentLocation: state.uri.toString(), child: child);
        },
        routes: [
          // ============== HOME TAB ==============
          GoRoute(
            path: MainRoutes.home,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: DashboardScreenNew(),
            ),
          ),

          // ============== ACCOUNTS TAB ==============
          GoRoute(
            path: MainRoutes.accounts,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AccountsScreen(),
            ),
            routes: [
              GoRoute(
                path: 'transactions',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const TransferMoneyScreen(),
                ),
              ),
              GoRoute(
                path: 'cards',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const CardsScreen(),
                ),
              ),
              GoRoute(
                path: 'deposits',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const DepositsScreen(),
                ),
              ),
            ],
          ),

          // ============== MARKETS TAB ==============
          GoRoute(
            path: MainRoutes.markets,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const MarketOverviewScreen(),
            ),
            routes: [
              GoRoute(
                path: 'stocks',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: StocksScreenNew(),
                ),
              ),
            ],
          ),

          // ============== INSIGHTS TAB ==============
          GoRoute(
            path: MainRoutes.insights,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const InsightsScreen(),
            ),
            routes: [
              GoRoute(
                path: 'assistant',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const ChatScreen(),
                ),
              ),
            ],
          ),

          // ============== PROFILE TAB ==============
          GoRoute(
            path: MainRoutes.profile,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfileScreen(),
            ),
          ),

          // ============== SECURITY ROUTES ==============
          GoRoute(
            path: SecurityRoutes.securityCenter,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SecurityCenterScreen(),
            ),
          ),

          // ============== HABITS & TRENDS ROUTES ==============
          GoRoute(
            path: HabitsTrendsRoutes.habits,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const HabitsDashboardScreen(),
            ),
            routes: [
              GoRoute(
                path: 'spending',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const SpendingTrendsScreen(),
                ),
              ),
              GoRoute(
                path: 'savings',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const SavingsTrendsScreen(),
                ),
              ),
              GoRoute(
                path: 'portfolio',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const PortfolioTrendsScreen(),
                ),
              ),
            ],
          ),

          // ============== WEALTH ACTIONS ROUTES ==============
          GoRoute(
            path: WealthActionsRoutes.wealthActions,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const WealthActionsScreen(),
            ),
          ),
          GoRoute(
            path: WealthActionsRoutes.activities,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ActivitiesListScreen(),
            ),
          ),

          // ============== ALERTS ROUTES ==============
          GoRoute(
            path: AlertsRoutes.alerts,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AlertsScreen(title: 'Alerts & Notifications'),
            ),
          ),
          GoRoute(
            path: AlertsRoutes.settings,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AlertSettingsScreen(),
            ),
          ),
          GoRoute(
            path: AlertsRoutes.thresholds,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AlertThresholdsScreen(),
            ),
          ),

          // ============== PORTFOLIO ROUTES ==============
          GoRoute(
            path: PortfolioRoutes.portfolio,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PortfolioScreen(),
            ),
          ),

          // ============== GOALS ROUTES ==============
          GoRoute(
            path: GoalsRoutes.goals,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const GoalsListScreen(),
            ),
          ),

          // ============== SUPPORT ROUTES ==============
          GoRoute(
            path: SupportRoutes.support,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SupportScreen(),
            ),
          ),

          // ============== SETTINGS ROUTES ==============
          GoRoute(
            path: SettingsRoutes.settings,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SettingsScreen(),
            ),
          ),

          // ============== NOTIFICATIONS ROUTES ==============
          GoRoute(
            path: NotificationsRoutes.notifications,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const NotificationsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
});
