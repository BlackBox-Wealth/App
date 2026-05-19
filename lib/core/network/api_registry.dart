/// Central registry for all API endpoints in the app.
///
/// Organization:
///   - Each nested class groups endpoints for one feature domain.
///   - The datasource that owns each group is noted in its doc comment.
///   - Use these constants everywhere instead of raw strings.
///
/// Base URL: [AppConstants.baseUrl] → https://api.WealthVaultbank.com/v1
///
/// Adding a new feature:
///   1. Add a nested class here with `static const` path strings.
///   2. Create `lib/features/<feature>/data/datasources/<feature>_remote_datasource.dart`.
///   3. Inject [HttpClient] and call these constants as the endpoint argument.
class ApiEndpoints {
  ApiEndpoints._();

  // ─── Auth ────────────────────────────────────────────────────────────────
  // Datasource: lib/features/auth/data/datasources/auth_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String register = '/auth/register';
  static const String sendPhoneOtp = '/auth/send-phone-otp';
  static const String verifyPhone = '/auth/verify-phone';
  static const String registerSendEmailOtp = '/auth/register/send-email-otp';
  static const String registerVerifyEmailOtp =
      '/auth/register/verify-email-otp';
  static const String registerSendPhoneOtp = '/auth/register/send-phone-otp';
  static const String registerComplete = '/auth/register/complete';
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String securityReport = '/auth/security/report';
  static const String recoveryInfo = '/auth/recovery-info';
  static const String recoveryInfoSendOtp = '/auth/recovery-info/send-otp';
  static const String recoveryInfoVerifyAndUpdate =
      '/auth/recovery-info/verify-and-update';
  static const String requestPasswordReset = '/auth/request-password-reset';
  static const String resetPassword = '/auth/reset-password';
  static const String profile = '/auth/profile';

  // ─── Sessions ────────────────────────────────────────────────────────────
  // Datasource: lib/features/auth/data/datasources/auth_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String sessions = '/sessions/';
  static String sessionById(String id) => '/sessions/$id';

  // ─── Accounts ────────────────────────────────────────────────────────────
  // Datasource: lib/features/main_functionality/accounts/data/datasources/accounts_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String accounts = '/accounts/';
  static String accountById(String id) => '/accounts/$id';
  static const String linkExternalAccount = '/accounts/link-external';
  static String freezeAccount(String id) => '/accounts/$id/freeze';
  static String unfreezeAccount(String id) => '/accounts/$id/unfreeze';

  // ─── Transactions ─────────────────────────────────────────────────────────
  // Datasource: lib/features/main_functionality/transactions/data/datasources/transactions_remote_datasource.dart
  // Status: ❌ Data layer missing — UI only
  static const String transactions = '/transactions/';
  static String transactionById(String id) => '/transactions/$id';
  static const String spendingAnalysis = '/transactions/spending-analysis';

  // ─── Payments ─────────────────────────────────────────────────────────────
  // Datasource: lib/features/main_functionality/payments/data/datasources/payments_remote_datasource.dart
  // Status: ❌ Data layer missing — UI only
  static const String initiatePayment = '/payments/initiate';
  static const String verifyPayment = '/payments/verify';
  static const String payments = '/payments/';
  static String paymentById(String id) => '/payments/$id';

  // ─── Investments ──────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/portfolio/data/datasources/investments_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String investments = '/investments/';
  static const String investmentsPortfolio = '/investments/portfolio';
  static const String investmentsStocks = '/investments/stocks';
  static const String investmentsGoals = '/investments/goals';
  static const String investmentsSips = '/investments/sips';
  static String investmentsSipById(String id) => '/investments/sips/$id';
  static const String investmentsFirstTimeTips = '/investments/first-time-tips';
  static const String investmentsMarkInvested = '/investments/mark-invested';

  // ─── Loans ────────────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/loans/data/datasources/loans_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String applyLoan = '/loans/apply';
  static const String loans = '/loans/';
  static String loanById(String id) => '/loans/$id';

  // ─── Notifications / Alerts ───────────────────────────────────────────────
  // Datasource: lib/features/user_engagement/notifications/data/datasources/alert_remote_datasource.dart
  // Status: ✅ Alerts implemented | ❌ General notifications missing
  static const String notificationAlerts = '/notifications/alerts';
  static String markAlertRead(String id) => '/notifications/alerts/$id/read';
  static const String alertsUnreadCount = '/notifications/alerts/unread-count';
  static const String notifications = '/notifications/';
  static String markNotificationRead(String id) => '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';
  static const String notificationsUnreadCount = '/notifications/unread-count';
  static const String notificationsUnified = '/notifications/unified';

  // ─── Wealth Actions ───────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/wealth_actions/data/datasources/wealth_actions_remote_datasource.dart
  // Status: 🟡 Mock only — replace mock methods with HttpClient calls
  static const String wealthActionsRecommended = '/wealth-actions/recommended';
  static const String wealthActionsByCategory = '/wealth-actions/by-category';
  static const String wealthActionsTopPriority = '/wealth-actions/top-priority';
  static String updateWealthActionStatus(String id) =>
      '/wealth-actions/$id/status';
  static String dismissWealthAction(String id) => '/wealth-actions/$id/dismiss';
  static const String wealthActionsCompleted = '/wealth-actions/completed';

  // ─── Habits & Trends ──────────────────────────────────────────────────────
  // Datasource: lib/features/main_functionality/habits_trends/data/datasources/habits_trends_remote_datasource.dart
  // Status: 🟡 Mock only
  static const String spendingHabits = '/habits/spending';
  static const String savingsHabits = '/habits/savings';
  static const String portfolioTrends = '/trends/portfolio';
  static const String financialInsights = '/insights/financial';

  // ─── ML / AI ──────────────────────────────────────────────────────────────
  // Datasource: lib/features/ai_ml/data/datasources/ml_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String mlRecommendations = '/ml/recommendations';
  static const String mlFraudCheck = '/ml/fraud-check';
  static const String mlBehaviorAnomaly = '/ml/behavior-anomaly';
  static const String mlForecastCashflow = '/ml/forecast-cashflow';
  static const String mlSpendingInsights = '/ml/spending-insights';
  static const String mlAccountInsights = '/ml/account-insights';
  static const String mlSipInsights = '/ml/sip-insights';
  static const String mlAssetInsights = '/ml/asset-insights';
  static const String mlLoanInsights = '/ml/loan-insights';
  static const String mlWhatifScenario = '/ml/whatif-scenario';
  static const String mlChatbot = '/ml/chatbot';
  static const String mlClassifyTransaction = '/ml/classify-transaction';
  static const String mlVoiceAgent = '/ml/voice-agent';
  static const String mlM2Predict = '/ml/m2/predict';

  // ─── KYC ──────────────────────────────────────────────────────────────────
  // Datasource: lib/features/kyc_aa/data/datasources/kyc_aa_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String kycUpload = '/kyc/upload';
  static const String kycStatus = '/kyc/status';

  // ─── Account Aggregator (AA) ───────────────────────────────────────────────
  // Datasource: lib/features/kyc_aa/data/datasources/kyc_aa_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String aaConsentRequest = '/aa/consent/request';
  static String aaConsentStatus(String consentId) => '/aa/consent/$consentId';
  static const String aaAccounts = '/aa/accounts';
  static String aaTransactions(String accountId) =>
      '/aa/transactions/$accountId';

  // ─── Family ──────────────────────────────────────────────────────────────
  // Datasource: lib/features/family/data/datasources/family_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String familyInvite = '/family/invite';
  static const String familyRespond = '/family/respond';
  static const String familySetLimit = '/family/set-limit';
  static const String familyMyFamily = '/family/my-family';
  static const String familyInvitations = '/family/invitations';
  static String familyRemoveMember(String memberUserId) =>
      '/family/member/$memberUserId';

  // ─── Assets ───────────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/assets/data/datasources/assets_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String assets = '/assets/';
  static String assetById(String id) => '/assets/$id';
  static const String assetsNetWorthSummary = '/assets/net-worth-summary';

  // ─── Budgets ──────────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/budgets/data/datasources/budgets_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String budgets = '/budgets/';
  static String budgetById(String id) => '/budgets/$id';

  // ─── Credit ───────────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/credit/data/datasources/credit_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String creditScore = '/credit/score';

  // ─── Tax ──────────────────────────────────────────────────────────────────
  // Datasource: lib/features/wealth_management/tax/data/datasources/tax_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String taxSummary = '/tax/summary';

  // ─── Risk ─────────────────────────────────────────────────────────────────
  // Datasource: lib/features/risk/data/datasources/risk_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String riskSummary = '/risk/summary';

  // ─── Agents ───────────────────────────────────────────────────────────────
  // Datasource: lib/features/agents/data/datasources/agents_remote_datasource.dart
  // Status: ✅ Fully implemented
  static const String agentsAdvisor = '/agents/advisor';
  static const String agentsTeacher = '/agents/teacher';
}
