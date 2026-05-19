import 'package:WealthVault/features/wealth_management/loans/presentation/screens/loans_list_screen.dart';
import 'package:WealthVault/features/wealth_management/loans/presentation/screens/loan_application_screen.dart';
import 'package:WealthVault/features/wealth_management/loans/presentation/screens/loan_detail_screen.dart';
import 'package:WealthVault/features/wealth_management/stocks/stocks_screen_new.dart';
import 'package:WealthVault/features/wealth_management/portfolio/sips_screen.dart';
import 'package:WealthVault/features/wealth_management/portfolio/domain/entities/investment_goal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/features/wealth_management/assets/presentation/screens/assets_list_screen.dart';
import 'package:WealthVault/features/wealth_management/assets/presentation/screens/add_asset_screen.dart';
import 'package:WealthVault/features/wealth_management/assets/presentation/screens/asset_detail_screen.dart';
import 'package:WealthVault/features/wealth_management/assets/domain/entities/asset.dart';
import 'package:WealthVault/features/wealth_management/budgets/presentation/screens/budgets_list_screen.dart';
import 'package:WealthVault/features/wealth_management/budgets/presentation/screens/set_budget_screen.dart';
import 'package:WealthVault/features/wealth_management/markets/markets_screens.dart';
import 'package:WealthVault/features/user_engagement/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:WealthVault/app/navigation/main_shell.dart';
import 'package:WealthVault/features/main_functionality/cards/cards_screen.dart';
import 'package:WealthVault/features/main_interface/dashboard/dashboard_screen.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/presentation/screens/habits_dashboard_screen.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/presentation/screens/spending_trends_screen.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/presentation/screens/savings_trends_screen.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/presentation/screens/portfolio_trends_screen.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/presentation/screens/wealth_actions_screen.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/presentation/screens/activities_list_screen.dart';
import 'package:WealthVault/features/user_engagement/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:WealthVault/features/user_engagement/onboarding/presentation/screens/app_tour_screen.dart';
import 'package:WealthVault/features/user_engagement/onboarding/presentation/screens/feature_tutorial_screen.dart';
import 'package:WealthVault/features/auth/screens/auth_screens.dart' as auth;
import 'package:WealthVault/features/main_functionality/accounts/screens/accounts_screen.dart';
import 'package:WealthVault/features/main_functionality/transactions/screens/transfer_money_screen.dart';
import 'package:WealthVault/features/main_functionality/transactions/screens/transactions_screen.dart';
import 'package:WealthVault/features/main_functionality/deposits/deposits_screens.dart';
import 'package:WealthVault/features/main_interface/insights/insights_screens.dart';
import 'package:WealthVault/features/assistant/assistant_screens.dart';
import 'package:WealthVault/features/profile_settings/profile/profile_screens.dart';
import 'package:WealthVault/features/profile_settings/security/security_center_screen.dart';
import 'package:WealthVault/features/wealth_management/portfolio/portfolio_screens.dart';
import 'package:WealthVault/features/wealth_management/goals/goals_screens.dart';
import 'package:WealthVault/features/profile_settings/support/support_screen.dart';
import 'package:WealthVault/features/profile_settings/settings/settings_screen.dart';
import 'package:WealthVault/features/user_engagement/notifications/notifications_screen.dart';
import 'package:WealthVault/features/kyc_aa/presentation/screens/kyc_screens.dart';
import 'package:WealthVault/features/family/presentation/screens/family_screen.dart';
import 'package:WealthVault/features/wealth_management/credit/presentation/screens/credit_score_screen.dart';
import 'package:WealthVault/features/wealth_management/tax/presentation/screens/tax_summary_screen.dart';
import 'package:WealthVault/features/risk/presentation/screens/risk_summary_screen.dart';
import 'package:WealthVault/features/agents/presentation/screens/agent_chat_screen.dart';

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
      print('🔄 Redirect called for: ${state.matchedLocation}');

      final isValid = await sessionManager.isSessionValid();
      print('✅ Session valid: $isValid');

      final isAuthRoute =
          state.matchedLocation.startsWith('/login') ||
          state.matchedLocation.startsWith('/otp') ||
          state.matchedLocation.startsWith('/mpin') ||
          state.matchedLocation.startsWith('/biometric') ||
          state.matchedLocation.startsWith('/splash') ||
          state.matchedLocation.startsWith('/register') ||
          state.matchedLocation.startsWith('/forgot') ||
          state.matchedLocation.startsWith('/phone-verification') ||
          state.matchedLocation.startsWith('/step-up-otp') ||
          state.matchedLocation.startsWith('/recovery-info');
      final isOnboardingRoute =
          state.matchedLocation == OnboardingRoutes.onboarding;

      // Not authenticated, redirect to login
      if (!isValid && !isAuthRoute && !isOnboardingRoute) {
        print('❌ Not authenticated, redirecting to login');
        return AuthRoutes.login;
      }

      // Authenticated, check onboarding status
      if (isValid && !isOnboardingRoute) {
        try {
          final isOnboardingCompleted = await onboardingRepo
              .isOnboardingCompleted();
          print('📋 Onboarding completed: $isOnboardingCompleted');

          // Show onboarding if not completed
          if (!isOnboardingCompleted) {
            print('➡️ Redirecting to onboarding');
            return OnboardingRoutes.onboarding;
          }
        } catch (e) {
          // If onboarding check fails, allow navigation to continue
          print('⚠️ Onboarding check failed: $e');
        }
      }

      print('✓ No redirect needed');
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
        path: AuthRoutes.register,
        builder: (context, state) => const auth.RegisterScreen(),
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
        path: AuthRoutes.biometricLogin,
        builder: (context, state) => const auth.BiometricLoginScreen(),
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
      GoRoute(
        path: AuthRoutes.phoneVerification,
        builder: (context, state) => const auth.PhoneVerificationScreen(),
      ),
      GoRoute(
        path: AuthRoutes.stepUpOtp,
        builder: (context, state) {
          final onVerified = state.extra as void Function(bool)?;
          return auth.StepUpOtpScreen(onVerified: onVerified);
        },
      ),
      GoRoute(
        path: AuthRoutes.recoveryInfo,
        builder: (context, state) => const auth.RecoveryInfoScreen(),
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
            pageBuilder: (context, state) => const NoTransitionPage(
              key: ValueKey('home'),
              child: DashboardScreen(),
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
                path: 'history',
                pageBuilder: (context, state) {
                  final accountId = state.uri.queryParameters['account_id'];
                  return NoTransitionPage(
                    key: state.pageKey,
                    child: TransactionsScreen(accountId: accountId),
                  );
                },
                routes: [
                  GoRoute(
                    path: ':id',
                    pageBuilder: (context, state) => NoTransitionPage(
                      key: state.pageKey,
                      child: TransactionDetailScreen(
                        transactionId: state.pathParameters['id']!,
                      ),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'spending',
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: const SpendingAnalysisScreen(),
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

          // ============== PORTFOLIO ROUTES ==============
          GoRoute(
            path: PortfolioRoutes.portfolio,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PortfolioScreen(),
            ),
          ),
          GoRoute(
            path: PortfolioRoutes.sips,
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const SipsScreen()),
          ),

          // ============== BUDGETS ROUTES ==============
          GoRoute(
            path: BudgetsRoutes.budgets,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const BudgetsListScreen(),
            ),
          ),
          GoRoute(
            path: BudgetsRoutes.setBudget,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SetBudgetScreen(),
            ),
          ),

          // ============== ASSETS ROUTES ==============
          GoRoute(
            path: AssetsRoutes.assets,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AssetsListScreen(),
            ),
          ),
          GoRoute(
            path: AssetsRoutes.addAsset,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AddAssetScreen(),
            ),
          ),
          GoRoute(
            path: '/assets/:id',
            pageBuilder: (context, state) {
              final assetId = state.pathParameters['id']!;
              final asset = state.extra;
              return NoTransitionPage(
                key: state.pageKey,
                child: AssetDetailScreen(
                  assetId: assetId,
                  asset: asset is Asset ? asset : null,
                ),
              );
            },
          ),

          // ============== GOALS ROUTES ==============
          GoRoute(
            path: GoalsRoutes.goals,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const GoalsListScreen(),
            ),
          ),
          GoRoute(
            path: GoalsRoutes.createGoal,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CreateGoalScreen(),
            ),
          ),
          GoRoute(
            path: '/goals/:id',
            pageBuilder: (context, state) {
              final goalId = state.pathParameters['id']!;
              final goal = state.extra;
              return NoTransitionPage(
                key: state.pageKey,
                child: GoalDetailsScreen(
                  goalId: goalId,
                  goal: goal is InvestmentGoal ? goal : null,
                ),
              );
            },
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

          // ============== KYC ROUTES ==============
          GoRoute(
            path: KycRoutes.kycStatus,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const KycStatusScreen(),
            ),
          ),
          GoRoute(
            path: KycRoutes.kycUpload,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const KycUploadScreen(),
            ),
          ),
          GoRoute(
            path: KycRoutes.aaConsent,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AaConsentScreen(),
            ),
          ),
          GoRoute(
            path: KycRoutes.aaAccounts,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AaAccountsScreen(),
            ),
            routes: [
              GoRoute(
                path: ':accountId/transactions',
                pageBuilder: (context, state) {
                  final accountId = state.pathParameters['accountId']!;
                  final extra = state.extra as Map<String, String>?;
                  return NoTransitionPage(
                    key: state.pageKey,
                    child: AaTransactionsScreen(
                      accountId: accountId,
                      bankName: extra?['bankName'] ?? 'Bank',
                      maskedNumber: extra?['maskedNumber'] ?? '',
                    ),
                  );
                },
              ),
            ],
          ),

          // ============== LOANS ROUTES ==============
          GoRoute(
            path: LoansRoutes.loans,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const LoansListScreen(),
            ),
          ),
          GoRoute(
            path: LoansRoutes.applyLoan,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const LoanApplicationScreen(),
            ),
          ),
          GoRoute(
            path: '/loans/:id',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: LoanDetailScreen(loanId: state.pathParameters['id']!),
            ),
          ),

          // ============== FAMILY ROUTES ==============
          GoRoute(
            path: FamilyRoutes.family,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const FamilyScreen(),
            ),
          ),

          // ============== AI FEATURE ROUTES ==============
          GoRoute(
            path: AIRoutes.agentic,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AgenticScreen(),
            ),
          ),
          GoRoute(
            path: AIRoutes.rag,
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const RagScreen()),
          ),

          // ============== CREDIT ROUTES ==============
          GoRoute(
            path: CreditRoutes.creditScore,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CreditScoreScreen(),
            ),
          ),

          // ============== TAX ROUTES ==============
          GoRoute(
            path: TaxRoutes.taxSummary,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TaxSummaryScreen(),
            ),
          ),

          // ============== RISK ROUTES ==============
          GoRoute(
            path: RiskRoutes.riskSummary,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const RiskSummaryScreen(),
            ),
          ),

          // ============== AGENTS ROUTES ==============
          GoRoute(
            path: AgentsRoutes.advisor,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AgentChatScreen(agentType: 'advisor'),
            ),
          ),
          GoRoute(
            path: AgentsRoutes.teacher,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AgentChatScreen(agentType: 'teacher'),
            ),
          ),
        ],
      ),
    ],
  );
});
