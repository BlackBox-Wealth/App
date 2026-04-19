/// Core application constants
class AppConstants {
  /// API Configuration
  static const String baseUrl = 'https://api.securewealthbank.com/v1';
  static const bool mockMode = true; // Set to false for real API
  static const Duration apiTimeout = Duration(seconds: 30);

  /// Security & Authentication
  static const int minPinLength = 4;
  static const int maxPinLength = 6;
  static const int otpLength = 6;
  static const int maxOtpRetries = 3;
  static const int otpResendTimerSeconds = 60;
  static const Duration sessionTimeoutDuration = Duration(minutes: 15);
  static const Duration smartPauseDuration = Duration(seconds: 30);

  /// Transaction Limits
  static const double highValueTransferLimit = 100000;
  static const double dailyTransactionLimit = 500000;
  static const double monthlyTransactionLimit = 2000000;

  /// Risk Scoring
  static const double riskScoreLowThreshold = 0.3;
  static const double riskScoreMediumThreshold = 0.6;
  static const double riskScoreHighThreshold = 0.8;

  /// UI Configuration
  static const double dialogRadius = 16.0;
  static const double cardRadius = 12.0;
  static const double buttonRadius = 8.0;
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 8.0;

  /// Market Data
  static const Duration marketDataRefreshInterval = Duration(minutes: 5);
  static const Duration newsRefreshInterval = Duration(minutes: 30);

  /// FCM / Push Notifications
  static const String fcmTopicTransactions = 'transactions';
  static const String fcmTopicSecurity = 'security_alerts';
  static const String fcmTopicMarkets = 'market_updates';
  static const String fcmTopicGoals = 'goal_reminders';

  /// Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userProfileKey = 'user_profile';
  static const String appSettingsKey = 'app_settings';
  static const String trustedDevicesKey = 'trusted_devices';
  static const String userConsentKey = 'user_consent';
  static const String aiAssistantMemoryKey = 'ai_memory';

  /// Feature Flags
  static const bool enableBiometrics = true;
  static const bool enableSimBinding = true;
  static const bool enableCorporateMode = true;
  static const bool enableAiAssistant = true;
  static const bool enableAdvancedAnalytics = true;
  static const bool enableRealTimeUpdates = true;

  /// Pagination
  static const int defaultPageSize = 20;
  static const int largePageSize = 50;

  /// Cache Duration
  static const Duration accountsCacheDuration = Duration(minutes: 5);
  static const Duration transactionsCacheDuration = Duration(minutes: 2);
  static const Duration marketDataCacheDuration = Duration(minutes: 5);
  static const Duration insightsCacheDuration = Duration(minutes: 30);
}
