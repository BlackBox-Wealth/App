import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/navigation/app_navigation_shell.dart';
import 'package:secure_wealth_guardian/app/router/app_routes.dart';
import 'package:secure_wealth_guardian/features/auth/screens/index.dart';
import 'package:secure_wealth_guardian/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:secure_wealth_guardian/features/accounts/screens/accounts_screens.dart';
import 'package:secure_wealth_guardian/features/transactions/screens/transfer_screens.dart';
import 'package:secure_wealth_guardian/features/cards/screens/cards_screens.dart';
import 'package:secure_wealth_guardian/features/deposits/screens/deposits_screens.dart';
import 'package:secure_wealth_guardian/features/insights/screens/insights_screens.dart';
import 'package:secure_wealth_guardian/features/goals/screens/goals_screens.dart';
import 'package:secure_wealth_guardian/features/portfolio/screens/portfolio_screens.dart';
import 'package:secure_wealth_guardian/features/markets/screens/markets_screens.dart';
import 'package:secure_wealth_guardian/features/stocks/screens/stocks_screens.dart';
import 'package:secure_wealth_guardian/features/security/screens/security_center_screens.dart';
import 'package:secure_wealth_guardian/features/assistant/presentation/screens/assistant_screens.dart';
import 'package:secure_wealth_guardian/features/profile/screens/profile_screens.dart';

// ============== SCREEN IMPORTS ==============
// Auth Screens - IMPORTED
// import '../../features/auth/presentation/screens/auth_screens.dart';

// Main Navigation Screens
// import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
// ✅ import '../../features/accounts/presentation/screens/accounts_screens.dart';

// Banking Feature Screens
// ✅ import '../../features/transactions/presentation/screens/transfer_screens.dart';
// import '../../features/cards/presentation/screens/cards_screen.dart';
// import '../../features/deposits/presentation/screens/deposits_screen.dart';

// Wealth & Investment Screens
// import '../../features/portfolio/presentation/screens/portfolio_screen.dart';
// import '../../features/goals/presentation/screens/goals_screen.dart';
// import '../../features/stocks/presentation/screens/stocks_screen.dart';

// Security & Settings Screens
// import '../../features/security/presentation/screens/security_center_screen.dart';
// import '../../features/profile/presentation/screens/profile_screen.dart';

// Support & AI Screens
// import '../../features/support/presentation/screens/support_screen.dart';
// import '../../features/assistant/presentation/screens/assistant_screen.dart';

/// Placeholder widget for screens during development
class _PlaceholderScreen extends StatelessWidget {
  final String screenName;
  const _PlaceholderScreen(this.screenName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$screenName')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(screenName, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            const Text('Screen implementation in progress'),
          ],
        ),
      ),
    );
  }
}

/// GoRouter configuration - Complete routing system with all features
final appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,
  redirect: (context, state) {
    // TODO: Implement authentication state management with Riverpod
    // 1. Read auth state from AuthStateProvider
    // 2. If not authenticated and not on auth route, redirect to login
    // 3. If authenticated but not verified, redirect to verification
    // 4. If first time user, redirect to onboarding
    return null;
  },
  routes: [
    // ==================== AUTHENTICATION FLOW ====================
    // These routes do NOT use the navigation shell

    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),

    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: AppRoutes.otpVerification,
      builder: (context, state) {
        final phone = state.extra as String?;
        return OtpVerificationScreen(phoneNumber: phone);
      },
    ),

    GoRoute(
      path: AppRoutes.mpinSetup,
      builder: (context, state) => const MpinSetupScreen(),
    ),

    GoRoute(
      path: '/mpin-login',
      builder: (context, state) => const MpinLoginScreen(),
    ),

    GoRoute(
      path: AppRoutes.biometricSetup,
      builder: (context, state) => const BiometricSetupScreen(),
    ),

    GoRoute(
      path: AppRoutes.deviceVerification,
      builder: (context, state) =>
          const _PlaceholderScreen('Device Verification'),
    ),

    GoRoute(
      path: AppRoutes.newDeviceVerification,
      builder: (context, state) =>
          const _PlaceholderScreen('New Device Verification'),
    ),

    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, state) => const _PlaceholderScreen('Forgot Password'),
    ),

    GoRoute(
      path: AppRoutes.forgotUsername,
      builder: (context, state) => const _PlaceholderScreen('Forgot Username'),
    ),

    GoRoute(
      path: AppRoutes.captchaVerification,
      builder: (context, state) =>
          const _PlaceholderScreen('CAPTCHA Verification'),
    ),

    // ==================== MAIN NAVIGATION WITH SHELL ====================
    // All main app routes wrapped in a shell with bottom nav and drawer

    ShellRoute(
      builder: (context, state, child) {
        // Extract the current route from the state
        final currentRoute = state.matchedLocation;

        return AppNavigationShell(
          currentRoute: currentRoute,
          child: child,
        );
      },
      routes: [
        // ==================== MAIN NAVIGATION ROUTES ====================

        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardScreen(),
        ),

        GoRoute(
          path: AppRoutes.accounts,
          builder: (context, state) => const AccountsListScreen(),
        ),

        GoRoute(
          path: AppRoutes.accountDetails,
          builder: (context, state) {
            final accountId = state.pathParameters['id'] ?? 'N/A';
            return AccountDetailsScreen(accountId: accountId);
          },
        ),

        GoRoute(
          path: AppRoutes.transactions,
          builder: (context, state) => const _PlaceholderScreen('Transactions'),
        ),

        GoRoute(
          path: AppRoutes.transactionDetails,
          builder: (context, state) {
            final txnId = state.pathParameters['id'] ?? 'N/A';
            return _PlaceholderScreen('Transaction Details - $txnId');
          },
        ),

        // ==================== TRANSFER & PAYMENTS ====================

        GoRoute(
          path: AppRoutes.transferMoney,
          builder: (context, state) => const BeneficiaryListScreen(),
        ),

        GoRoute(
          path: AppRoutes.transferConfirmation,
          builder: (context, state) {
            final transferData = state.extra as Map<String, dynamic>?;
            return TransferConfirmationScreen(
              beneficiary: transferData?['beneficiary'],
              amount: transferData?['amount'],
              remarks: transferData?['remarks'],
            );
          },
        ),

        GoRoute(
          path: AppRoutes.beneficiaryManagement,
          builder: (context, state) => const BeneficiaryListScreen(),
        ),

        GoRoute(
          path: AppRoutes.addBeneficiary,
          builder: (context, state) => const AddBeneficiaryScreen(),
        ),

        GoRoute(
          path: AppRoutes.transferSuccess,
          builder: (context, state) {
            final transferData = state.extra as Map<String, dynamic>?;
            return TransferSuccessScreen(
              beneficiaryName: transferData?['beneficiaryName'],
              amount: transferData?['amount'],
              refNo: transferData?['refNo'],
            );
          },
        ),

        GoRoute(
          path: AppRoutes.transferFailure,
          builder: (context, state) {
            final failureData = state.extra as Map<String, dynamic>?;
            return TransferFailureScreen(
              reason: failureData?['reason'],
              beneficiaryName: failureData?['beneficiaryName'],
            );
          },
        ),

        // ==================== CARDS ====================

        GoRoute(
          path: AppRoutes.cards,
          builder: (context, state) => const CardsListScreen(),
        ),

        GoRoute(
          path: AppRoutes.cardDetails,
          builder: (context, state) {
            final cardId = state.pathParameters['id'] ?? 'N/A';
            final card = state.extra as CardModel?;
            return CardDetailsScreen(cardId: cardId, card: card);
          },
        ),

        GoRoute(
          path: AppRoutes.deposits,
          builder: (context, state) => const DepositsScreen(),
        ),

        GoRoute(
          path: AppRoutes.openFd,
          builder: (context, state) {
            final product = state.extra as FDProductModel?;
            return OpenFDScreen(product: product);
          },
        ),

        GoRoute(
          path: AppRoutes.openRd,
          builder: (context, state) =>
              const _PlaceholderScreen('Open Recurring Deposit'),
        ),

        // ==================== WEALTH & PORTFOLIO ====================

        GoRoute(
          path: AppRoutes.portfolio,
          builder: (context, state) => const PortfolioScreen(),
        ),

        GoRoute(
          path: AppRoutes.goals,
          builder: (context, state) => const GoalsListScreen(),
        ),

        GoRoute(
          path: AppRoutes.createGoal,
          builder: (context, state) => const CreateGoalScreen(),
        ),

        GoRoute(
          path: AppRoutes.goalDetails,
          builder: (context, state) {
            final goalId = state.pathParameters['id'] ?? 'N/A';
            final goal = state.extra as GoalModel?;
            return GoalDetailsScreen(goalId: goalId, goal: goal);
          },
        ),

        GoRoute(
          path: AppRoutes.insights,
          builder: (context, state) => const InsightsScreen(),
        ),

        GoRoute(
          path: AppRoutes.wealthTwin,
          builder: (context, state) => const _PlaceholderScreen('Wealth Twin'),
        ),

        GoRoute(
          path: AppRoutes.scenarioSimulation,
          builder: (context, state) =>
              const _PlaceholderScreen('Scenario Simulation'),
        ),

        // ==================== MARKETS & STOCKS ====================

        GoRoute(
          path: AppRoutes.markets,
          builder: (context, state) => const MarketOverviewScreen(),
        ),

        GoRoute(
          path: AppRoutes.stocks,
          builder: (context, state) => const StockSearchScreen(),
        ),

        GoRoute(
          path: AppRoutes.stockDetails,
          builder: (context, state) {
            final symbol = state.pathParameters['symbol'] ?? 'XXX';
            final stock = state.extra as StockModel?;
            return StockDetailsScreen(symbol: symbol, stock: stock);
          },
        ),

        GoRoute(
          path: AppRoutes.stockAnalysis,
          builder: (context, state) {
            final symbol = state.pathParameters['symbol'] ?? 'XXX';
            return _PlaceholderScreen('Stock Analysis - $symbol');
          },
        ),

        GoRoute(
          path: AppRoutes.watchlist,
          builder: (context, state) => const _PlaceholderScreen('Watchlist'),
        ),

        GoRoute(
          path: AppRoutes.marketTrends,
          builder: (context, state) =>
              const _PlaceholderScreen('Market Trends'),
        ),

        // ==================== ASSETS & TAX ====================

        GoRoute(
          path: AppRoutes.assets,
          builder: (context, state) => const _PlaceholderScreen('Assets'),
        ),

        GoRoute(
          path: AppRoutes.assetDetails,
          builder: (context, state) {
            final assetId = state.pathParameters['id'] ?? 'N/A';
            return _PlaceholderScreen('Asset Details - $assetId');
          },
        ),

        GoRoute(
          path: AppRoutes.addAsset,
          builder: (context, state) => const _PlaceholderScreen('Add Asset'),
        ),

        GoRoute(
          path: AppRoutes.liabilities,
          builder: (context, state) => const _PlaceholderScreen('Liabilities'),
        ),

        GoRoute(
          path: AppRoutes.tax,
          builder: (context, state) => const _PlaceholderScreen('Tax Planning'),
        ),

        GoRoute(
          path: AppRoutes.taxSuggestions,
          builder: (context, state) =>
              const _PlaceholderScreen('Tax Suggestions'),
        ),

        // ==================== SECURITY ====================

        GoRoute(
          path: AppRoutes.securityCenter,
          builder: (context, state) => const SecurityCenterScreen(),
        ),

        GoRoute(
          path: AppRoutes.trustedDevices,
          builder: (context, state) =>
              const _PlaceholderScreen('Trusted Devices'),
        ),

        GoRoute(
          path: AppRoutes.securityEvents,
          builder: (context, state) =>
              const _PlaceholderScreen('Security Events'),
        ),

        GoRoute(
          path: AppRoutes.transactionLimits,
          builder: (context, state) =>
              const _PlaceholderScreen('Transaction Limits'),
        ),

        GoRoute(
          path: AppRoutes.accessManagement,
          builder: (context, state) =>
              const _PlaceholderScreen('Access Management'),
        ),

        // ==================== AI & SUPPORT ====================

        GoRoute(
          path: AppRoutes.assistant,
          builder: (context, state) => const ChatScreen(),
        ),

        GoRoute(
          path: AppRoutes.chat,
          builder: (context, state) {
            final sessionId = state.pathParameters['sessionId'] ?? 'N/A';
            return _PlaceholderScreen('Chat - $sessionId');
          },
        ),

        GoRoute(
          path: AppRoutes.notifications,
          builder: (context, state) => const NotificationsScreen(),
        ),

        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ProfileScreen(),
        ),

        GoRoute(
          path: AppRoutes.settings,
          builder: (context, state) => const SettingsScreen(),
        ),

        GoRoute(
          path: AppRoutes.support,
          builder: (context, state) => const SupportScreen(),
        ),

        GoRoute(
          path: AppRoutes.dispute,
          builder: (context, state) =>
              const _PlaceholderScreen('Dispute Resolution'),
        ),

        GoRoute(
          path: AppRoutes.createTicket,
          builder: (context, state) =>
              const _PlaceholderScreen('Create Support Ticket'),
        ),

        // ==================== CORPORATE & BUSINESS ====================

        GoRoute(
          path: AppRoutes.corporate,
          builder: (context, state) => const _PlaceholderScreen('Corporate'),
        ),

        GoRoute(
          path: AppRoutes.businessDashboard,
          builder: (context, state) =>
              const _PlaceholderScreen('Business Dashboard'),
        ),

        GoRoute(
          path: AppRoutes.cashFlow,
          builder: (context, state) => const _PlaceholderScreen('Cash Flow'),
        ),

        GoRoute(
          path: AppRoutes.teamManagement,
          builder: (context, state) =>
              const _PlaceholderScreen('Team Management'),
        ),

        // ==================== SUCCESS & CONFIRMATIONS ====================

        GoRoute(
          path: AppRoutes.success,
          builder: (context, state) => const _PlaceholderScreen('Success'),
        ),

        GoRoute(
          path: AppRoutes.pending,
          builder: (context, state) => const _PlaceholderScreen('Pending'),
        ),
      ], // Close ShellRoute routes
    ), // Close ShellRoute
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Page Not Found')),
    body: Center(child: Text('Route not found: ${state.uri}')),
  ),
);
