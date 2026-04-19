/// Application route constants
class AppRoutes {
  // Splash & Auth
  static const String splash = '/';
  static const String login = '/login';
  static const String otpVerification = '/otp-verification';
  static const String mpinSetup = '/mpin-setup';
  static const String biometricSetup = '/biometric-setup';
  static const String deviceVerification = '/device-verification';
  static const String newDeviceVerification = '/new-device-verification';
  static const String forgotPassword = '/forgot-password';
  static const String forgotUsername = '/forgot-username';
  static const String captchaVerification = '/captcha-verification';

  // Main Navigation
  static const String dashboard = '/dashboard';
  static const String accounts = '/accounts';
  static const String accountDetails = '/accounts/:id';
  static const String transactions = '/transactions';
  static const String transactionDetails = '/transactions/:id';
  static const String transferMoney = '/transfer';
  static const String transferConfirmation = '/transfer-confirmation';
  static const String transferSuccess = '/transfer-success';
  static const String transferFailure = '/transfer-failure';
  static const String beneficiaryManagement = '/beneficiaries';
  static const String addBeneficiary = '/add-beneficiary';

  // Cards
  static const String cards = '/cards';
  static const String cardDetails = '/cards/:id';
  static const String cardControls = '/card-controls/:id';
  static const String applyCard = '/apply-card';
  static const String replaceCard = '/replace-card/:id';

  // Deposits
  static const String deposits = '/deposits';
  static const String depositDetails = '/deposits/:id';
  static const String openFd = '/open-fd';
  static const String openRd = '/open-rd';
  static const String closeDeposit = '/close-deposit/:id';
  static const String depositCalculator = '/deposit-calculator';

  // Wealth & Portfolio
  static const String portfolio = '/portfolio';
  static const String goals = '/goals';
  static const String createGoal = '/create-goal';
  static const String goalDetails = '/goals/:id';
  static const String insights = '/insights';
  static const String wealthTwin = '/wealth-twin';
  static const String scenarioSimulation = '/scenario-sim';

  // Markets & Stocks
  static const String markets = '/markets';
  static const String stocks = '/stocks';
  static const String stockDetails = '/stocks/:symbol';
  static const String stockAnalysis = '/stock-analysis/:symbol';
  static const String watchlist = '/watchlist';
  static const String marketTrends = '/market-trends';

  // Assets & Tax
  static const String assets = '/assets';
  static const String assetDetails = '/assets/:id';
  static const String addAsset = '/add-asset';
  static const String liabilities = '/liabilities';
  static const String tax = '/tax';
  static const String taxSuggestions = '/tax-suggestions';

  // Security & Protection
  static const String securityCenter = '/security-center';
  static const String trustedDevices = '/trusted-devices';
  static const String securityEvents = '/security-events';
  static const String transactionLimits = '/transaction-limits';
  static const String accessManagement = '/access-management';

  // AI & Support
  static const String assistant = '/assistant';
  static const String chat = '/chat/:sessionId';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String support = '/support';
  static const String dispute = '/dispute';
  static const String createTicket = '/support/ticket/new';

  // Corporate & Business
  static const String corporate = '/corporate';
  static const String businessDashboard = '/business-dashboard';
  static const String cashFlow = '/cash-flow';
  static const String teamManagement = '/team-management';

  // Success & Confirmations
  static const String success = '/success';
  static const String pending = '/pending';
}
