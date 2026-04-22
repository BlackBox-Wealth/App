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

/// Portfolio module routes
abstract class PortfolioRoutes {
  static const String portfolio = '/portfolio';
  static const String holdings = '/portfolio/holdings';
  static const String sips = '/portfolio/sips';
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

/// AI Features routes
abstract class AIRoutes {
  static const String agentic = '/agentic';
  static const String rag = '/rag';
}
