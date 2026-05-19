// ============== ROUTE CONSTANTS ==============
/// Top-level routes (bypassing shell/navigation)
abstract class AuthRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String otpVerification = '/otp-verification';
  static const String mpinSetup = '/mpin-setup';
  static const String biometricSetup = '/biometric-setup';
  static const String biometricLogin = '/biometric-login';
  static const String deviceVerification = '/device-verification';
  static const String forgotPassword = '/forgot-password';
  static const String forgotUsername = '/forgot-username';
  static const String captchaVerification = '/captcha-verification';
  static const String phoneVerification = '/phone-verification';
  static const String stepUpOtp = '/step-up-otp';
  static const String recoveryInfo = '/recovery-info';
  static const String manageProfile = '/manage-profile';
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
  static const String transactionDetail = '/transactions/detail';
  static const String spendingAnalysis = '/transactions/spending';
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

/// Portfolio module routes
abstract class PortfolioRoutes {
  static const String portfolio = '/portfolio';
  static const String holdings = '/portfolio/holdings';
  static const String sips = '/portfolio/sips';
}

/// Assets module routes
abstract class AssetsRoutes {
  static const String assets = '/assets';
  static const String addAsset = '/assets/add';
}

/// Budgets module routes
abstract class BudgetsRoutes {
  static const String budgets = '/budgets';
  static const String setBudget = '/budgets/set';
}

/// Credit module routes
abstract class CreditRoutes {
  static const String creditScore = '/credit-score';
}

/// Tax module routes
abstract class TaxRoutes {
  static const String taxSummary = '/tax-summary';
}

/// Risk module routes
abstract class RiskRoutes {
  static const String riskSummary = '/risk-summary';
}

/// Agents module routes
abstract class AgentsRoutes {
  static const String advisor = '/agents/advisor';
  static const String teacher = '/agents/teacher';
}

/// Goals module routes
abstract class GoalsRoutes {
  static const String goals = '/goals';
  static const String createGoal = '/goals/create';
}

/// Support module routes
abstract class SupportRoutes {
  static const String support = '/support';
  static const String tickets = '/support/tickets';
}

/// Settings module routes
abstract class SettingsRoutes {
  static const String settings = '/settings';
  static const String preferences = '/settings/preferences';
}

/// Notifications module routes
abstract class NotificationsRoutes {
  static const String notifications = '/notifications';
}

/// KYC / AA module routes
abstract class KycRoutes {
  static const String kycStatus = '/kyc/status';
  static const String kycUpload = '/kyc/upload';
  static const String aaConsent = '/aa/consent';
  static const String aaAccounts = '/aa/accounts';
  static String aaTransactions(String accountId) =>
      '/aa/accounts/$accountId/transactions';
}

/// Loans module routes
abstract class LoansRoutes {
  static const String loans = '/loans';
  static const String applyLoan = '/loans/apply';
  static String loanDetail(String id) => '/loans/$id';
}

/// AI Features routes
abstract class AIRoutes {
  static const String agentic = '/agentic';
  static const String rag = '/rag';
}

/// Family module routes
abstract class FamilyRoutes {
  static const String family = '/family';
}
