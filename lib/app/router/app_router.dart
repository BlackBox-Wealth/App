import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/features/navigation/main_shell.dart';
import 'package:secure_wealth_guardian/features/cards/screens/cards_screen.dart';
import 'package:secure_wealth_guardian/features/dashboard/presentation/screens/dashboard_screen_new.dart';
import 'package:secure_wealth_guardian/features/stocks/screens/stocks_screen_new.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/habits_dashboard_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/spending_trends_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/savings_trends_screen.dart';
import 'package:secure_wealth_guardian/features/habits_trends/presentation/screens/portfolio_trends_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/wealth_actions_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/wealth_action_detail_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/activities_list_screen.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/screens/activity_wizard_screen.dart';
import 'package:secure_wealth_guardian/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:secure_wealth_guardian/features/onboarding/presentation/screens/app_tour_screen.dart';
import 'package:secure_wealth_guardian/features/onboarding/presentation/screens/feature_tutorial_screen.dart';
import 'package:secure_wealth_guardian/features/alerts/presentation/screens/alerts_screen.dart';
import 'package:secure_wealth_guardian/features/alerts/presentation/screens/alert_settings_screen.dart';
import 'package:secure_wealth_guardian/features/alerts/presentation/screens/alert_thresholds_screen.dart';

// ============== NAVIGATOR KEYS ==============
/// Root navigator key for top-level navigation (when needed outside shell)
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Shell navigator key for shell-level navigation (bottom nav tabs)
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>();

// ============== ROUTE CONSTANTS ==============
/// Top-level routes (bypassing shell/navigation)
abstract class AuthRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String otpVerification = '/otp-verification';
  static const String mpinSetup = '/mpin-setup';
  static const String biometricSetup = '/biometric-setup';
  static const String deviceVerification = '/device-verification';
  static const String forgotPassword = '/forgot-password';
  static const String forgotUsername = '/forgot-username';
  static const String captchaVerification = '/captcha-verification';
}

/// Onboarding routes (outside shell)
abstract class OnboardingRoutes {
  static const String onboarding = '/onboarding';
  static const String appTour = '/app-tour';
  static const String featureTutorial = '/feature-tutorial';
}

/// Main app routes (inside shell)
abstract class MainRoutes {
  static const String home = '/home';
  static const String accounts = '/accounts';
  static const String markets = '/markets';
  static const String insights = '/insights';
  static const String profile = '/profile';
}

/// Banking module routes
abstract class BankingRoutes {
  static const String transactions = '/transactions';
  static const String cards = '/cards';
  static const String deposits = '/deposits';
}

/// Markets module routes
abstract class MarketsRoutes {
  static const String stocks = '/stocks';
}

/// AI & Insights module routes
abstract class InsightsRoutes {
  static const String assistant = '/assistant';
}

/// Security module routes
abstract class SecurityRoutes {
  static const String securityCenter = '/security';
}

/// Habits & Trends module routes
abstract class HabitsTrendsRoutes {
  static const String habits = '/habits';
  static const String spendingTrends = '/spending-trends';
  static const String savingsTrends = '/savings-trends';
  static const String portfolioTrends = '/portfolio-trends';
}

/// Wealth Actions module routes
abstract class WealthActionsRoutes {
  static const String wealthActions = '/wealth-actions';
  static const String actionDetail = '/wealth-actions/detail';
  static const String activities = '/wealth-actions/activities';
  static const String activityWizard = '/wealth-actions/wizard';
}

/// Alerts module routes
abstract class AlertsRoutes {
  static const String alerts = '/alerts';
  static const String settings = '/alerts/settings';
  static const String thresholds = '/alerts/thresholds';
}

// ============== PLACEHOLDER WIDGETS ==============
/// Placeholder widget for screens during development
class _PlaceholderScreen extends StatelessWidget {
  final String screenName;
  const _PlaceholderScreen(this.screenName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(screenName)),
      body: Center(
        child: Text('$screenName\n(Placeholder)',
            textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

// ============== ROUTER CONFIGURATION ==============
/// GoRouter instance for the entire app
/// Uses ShellRoute to maintain persistent bottom navigation + drawer
final goRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: MainRoutes.home,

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
      builder: (context, state) => const _PlaceholderScreen('Splash Screen'),
    ),
    GoRoute(
      path: AuthRoutes.login,
      builder: (context, state) => const _PlaceholderScreen('Login Screen'),
    ),
    GoRoute(
      path: AuthRoutes.otpVerification,
      builder: (context, state) => const _PlaceholderScreen('OTP Verification'),
    ),
    GoRoute(
      path: AuthRoutes.mpinSetup,
      builder: (context, state) => const _PlaceholderScreen('MPIN Setup'),
    ),
    GoRoute(
      path: AuthRoutes.biometricSetup,
      builder: (context, state) => const _PlaceholderScreen('Biometric Setup'),
    ),
    GoRoute(
      path: AuthRoutes.deviceVerification,
      builder: (context, state) =>
          const _PlaceholderScreen('Device Verification'),
    ),
    GoRoute(
      path: AuthRoutes.forgotPassword,
      builder: (context, state) => const _PlaceholderScreen('Forgot Password'),
    ),
    GoRoute(
      path: AuthRoutes.forgotUsername,
      builder: (context, state) => const _PlaceholderScreen('Forgot Username'),
    ),
    GoRoute(
      path: AuthRoutes.captchaVerification,
      builder: (context, state) =>
          const _PlaceholderScreen('CAPTCHA Verification'),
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
        return MainShell(
          currentLocation: state.uri.toString(),
          child: child,
        );
      },
      routes: [
        // ============== HOME TAB ==============
        GoRoute(
          path: MainRoutes.home,
          pageBuilder: (context, state) => NoTransitionPage(
            child: DashboardScreenNew(),
          ),
        ),

        // ============== ACCOUNTS TAB ==============
        GoRoute(
          path: MainRoutes.accounts,
          pageBuilder: (context, state) => NoTransitionPage(
            child: _PlaceholderScreen('Accounts Screen'),
          ),
          routes: [
            // Accounts sub-routes
            GoRoute(
              path: 'transactions',
              pageBuilder: (context, state) => NoTransitionPage(
                child: _PlaceholderScreen('Transactions Screen'),
              ),
            ),
            GoRoute(
              path: 'cards',
              pageBuilder: (context, state) => NoTransitionPage(
                child: const CardsScreen(),
              ),
            ),
            GoRoute(
              path: 'deposits',
              pageBuilder: (context, state) => NoTransitionPage(
                child: _PlaceholderScreen('Deposits Screen'),
              ),
            ),
          ],
        ),

        // ============== MARKETS TAB ==============
        GoRoute(
          path: MainRoutes.markets,
          pageBuilder: (context, state) => NoTransitionPage(
            child: _PlaceholderScreen('Markets Overview'),
          ),
          routes: [
            GoRoute(
              path: 'stocks',
              pageBuilder: (context, state) => NoTransitionPage(
                child: StocksScreenNew(),
              ),
            ),
          ],
        ),

        // ============== INSIGHTS TAB ==============
        GoRoute(
          path: MainRoutes.insights,
          pageBuilder: (context, state) => NoTransitionPage(
            child: _PlaceholderScreen('Insights Dashboard'),
          ),
          routes: [
            GoRoute(
              path: 'assistant',
              pageBuilder: (context, state) => NoTransitionPage(
                child: _PlaceholderScreen('AI Assistant'),
              ),
            ),
          ],
        ),

        // ============== PROFILE TAB ==============
        GoRoute(
          path: MainRoutes.profile,
          pageBuilder: (context, state) => NoTransitionPage(
            child: _PlaceholderScreen('Profile Screen'),
          ),
        ),

        // ============== SECURITY ROUTES (Grouped but under shell) ==============
        GoRoute(
          path: SecurityRoutes.securityCenter,
          pageBuilder: (context, state) => NoTransitionPage(
            child: _PlaceholderScreen('Security Center'),
          ),
        ),

        // ============== HABITS & TRENDS ROUTES ==============
        GoRoute(
          path: HabitsTrendsRoutes.habits,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const HabitsDashboardScreen(),
          ),
          routes: [
            GoRoute(
              path: 'spending',
              pageBuilder: (context, state) => NoTransitionPage(
                child: const SpendingTrendsScreen(),
              ),
            ),
            GoRoute(
              path: 'savings',
              pageBuilder: (context, state) => NoTransitionPage(
                child: const SavingsTrendsScreen(),
              ),
            ),
            GoRoute(
              path: 'portfolio',
              pageBuilder: (context, state) => NoTransitionPage(
                child: const PortfolioTrendsScreen(),
              ),
            ),
          ],
        ),

        // ============== WEALTH ACTIONS ROUTES ==============
        GoRoute(
          path: WealthActionsRoutes.wealthActions,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const WealthActionsScreen(),
          ),
        ),
        GoRoute(
          path: WealthActionsRoutes.activities,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const ActivitiesListScreen(),
          ),
        ),

        // ============== ALERTS ROUTES ==============
        GoRoute(
          path: AlertsRoutes.alerts,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const AlertsScreen(
              title: 'Alerts & Notifications',
            ),
          ),
        ),
        GoRoute(
          path: AlertsRoutes.settings,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const AlertSettingsScreen(),
          ),
        ),
        GoRoute(
          path: AlertsRoutes.thresholds,
          pageBuilder: (context, state) => NoTransitionPage(
            child: const AlertThresholdsScreen(),
          ),
        ),
      ],
    ),
  ],
);
