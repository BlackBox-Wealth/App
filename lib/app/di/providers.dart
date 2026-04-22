import 'package:flutter/material.dart' show ThemeMode, Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:WealthVault/shared/models/domain_models.dart';
import '../../core/network/http_client.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/storage/session_manager.dart';
import '../../shared/mock_repositories/mock_repositories.dart';
import '../../shared/repositories/repository_interfaces.dart';

// ==================== Core Services ====================

final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  // In production, return real implementation
  // return FlutterSecureStorageService();
  return MockSecureStorageService();
});

final flutterSecureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in main.dart');
});

final sessionManagerProvider = Provider<SessionManager>((ref) {
  return SessionManager(
    ref.watch(flutterSecureStorageProvider),
    ref.watch(sharedPreferencesProvider),
  );
});

// ==================== Mock Repository Providers ====================

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository(
    ref.watch(secureStorageProvider),
    ref.watch(sessionManagerProvider),
  );
});

final accountsRepositoryProvider = Provider<AccountsRepository>((ref) {
  return MockAccountsRepository();
});

final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  return MockTransactionsRepository();
});

final cardsRepositoryProvider = Provider<CardsRepository>((ref) {
  return MockCardsRepository();
});

final depositsRepositoryProvider = Provider<DepositsRepository>((ref) {
  return MockDepositsRepository();
});

final portfolioRepositoryProvider = Provider<PortfolioRepository>((ref) {
  return MockPortfolioRepository();
});

final goalsRepositoryProvider = Provider<GoalsRepository>((ref) {
  return MockGoalsRepository();
});

final insightsRepositoryProvider = Provider<InsightsRepository>((ref) {
  return MockInsightsRepository();
});

final marketsRepositoryProvider = Provider<MarketsRepository>((ref) {
  return MockMarketsRepository();
});

final stockRepositoryProvider = Provider<StockRepository>((ref) {
  return MockStockRepository();
});

final assetsRepositoryProvider = Provider<AssetsRepository>((ref) {
  return MockAssetsRepository();
});

final taxRepositoryProvider = Provider<TaxRepository>((ref) {
  return MockTaxRepository();
});

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return MockSecurityRepository();
});

final notificationsRepositoryProvider = Provider<NotificationsRepository>((
  ref,
) {
  return MockNotificationsRepository();
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return MockProfileRepository();
});

final supportRepositoryProvider = Provider<SupportRepository>((ref) {
  return MockSupportRepository();
});

final assistantRepositoryProvider = Provider<AssistantRepository>((ref) {
  return MockAssistantRepository();
});

final corporateRepositoryProvider = Provider<CorporateRepository>((ref) {
  return MockCorporateRepository();
});

// ==================== State Management Providers ====================

// Auth State
final authStateProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  () => AuthNotifier(),
);

// Current user
final currentUserProvider = FutureProvider<User?>((ref) async {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.getCurrentUser().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Accounts
final accountsProvider = FutureProvider<List<BankAccount>>((ref) async {
  final repository = ref.watch(accountsRepositoryProvider);
  return repository.getAllAccounts().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Net Worth
final netWorthProvider = FutureProvider<NetWorthSummary?>((ref) async {
  final repository = ref.watch(accountsRepositoryProvider);
  return repository.getNetWorth().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Transactions
final transactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  final repository = ref.watch(transactionsRepositoryProvider);
  return repository
      .getTransactionHistory(limit: 20)
      .then((either) => either.fold((l) => [], (r) => r));
});

// Cards
final cardsProvider = FutureProvider<List<Card>>((ref) async {
  final repository = ref.watch(cardsRepositoryProvider);
  return repository.getAllCards().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Deposits
final depositsProvider = FutureProvider<List<Deposit>>((ref) async {
  final repository = ref.watch(depositsRepositoryProvider);
  return repository.getAllDeposits().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Portfolio
final portfolioProvider = FutureProvider<Portfolio?>((ref) async {
  final repository = ref.watch(portfolioRepositoryProvider);
  return repository.getPortfolio().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Goals
final goalsProvider = FutureProvider<List<Goal>>((ref) async {
  final repository = ref.watch(goalsRepositoryProvider);
  return repository.getAllGoals().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Insights
final insightsProvider = FutureProvider<List<Insight>>((ref) async {
  final repository = ref.watch(insightsRepositoryProvider);
  return repository.getInsights().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Recommendations
final recommendationsProvider = FutureProvider<List<Recommendation>>((
  ref,
) async {
  final repository = ref.watch(insightsRepositoryProvider);
  return repository.getRecommendations().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Market Snapshot
final marketSnapshotProvider = FutureProvider<MarketSnapshot?>((ref) async {
  final repository = ref.watch(marketsRepositoryProvider);
  return repository.getMarketSnapshot().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Security Score
final securityScoreProvider = FutureProvider<double>((ref) async {
  final repository = ref.watch(securityRepositoryProvider);
  return repository.getSecurityScore().then(
    (either) => either.fold((l) => 0.0, (r) => r),
  );
});

// Beneficiaries
final beneficiariesProvider = FutureProvider<List<Beneficiary>>((ref) async {
  final repository = ref.watch(transactionsRepositoryProvider);
  return repository.getBeneficiaries().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Trusted Devices
final trustedDevicesProvider = FutureProvider<List<TrustedDevice>>((ref) async {
  final repository = ref.watch(securityRepositoryProvider);
  return repository.getTrustedDevices().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Security Events
final securityEventsProvider = FutureProvider<List<SecurityEvent>>((ref) async {
  final repository = ref.watch(securityRepositoryProvider);
  return repository.getSecurityEvents().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// Notifications
final notificationsProvider = FutureProvider<List<Notification>>((ref) async {
  final repository = ref.watch(notificationsRepositoryProvider);
  return repository.getNotifications().then(
    (either) => either.fold((l) => [], (r) => r),
  );
});

// User Profile
final userProfileProvider = FutureProvider<UserProfile?>((ref) async {
  final repository = ref.watch(profileRepositoryProvider);
  return repository.getUserProfile().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Spending Analysis
final spendingAnalysisProvider = FutureProvider<SpendingAnalysis?>((ref) async {
  final repository = ref.watch(insightsRepositoryProvider);
  return repository.getSpendingAnalysis().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Tax Summary
final taxSummaryProvider = FutureProvider<TaxSummary?>((ref) async {
  final repository = ref.watch(taxRepositoryProvider);
  return repository.getTaxSummary().then(
    (either) => either.fold((l) => null, (r) => r),
  );
});

// Theme Mode
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier(ref.watch(sharedPreferencesProvider));
});

// Language/Locale
final languageProvider = StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  return LanguageNotifier(ref.watch(sharedPreferencesProvider));
});

// Watchlist
final watchlistProvider = StateNotifierProvider<WatchlistNotifier, Set<String>>((ref) {
  return WatchlistNotifier(ref.watch(sharedPreferencesProvider));
});

// ==================== AsyncNotifiers ====================

class AuthNotifier extends AsyncNotifier<User?> {
  late final AuthRepository _repository;

  @override
  Future<User?> build() async {
    _repository = ref.watch(authRepositoryProvider);
    final result = await _repository.getCurrentUser();
    return result.fold((failure) => null, (user) => user);
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    final sessionManager = ref.read(sessionManagerProvider);
    final result = await _repository.logout();
    result.fold((failure) => state = const AsyncValue.data(null), (_) {
      sessionManager.clearSession();
      state = const AsyncValue.data(null);
    });
  }
}

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final SharedPreferences _prefs;
  static const _key = 'theme_mode';

  ThemeNotifier(this._prefs) : super(ThemeMode.light) {
    _loadTheme();
  }

  void _loadTheme() {
    final mode = _prefs.getString(_key);
    if (mode == 'dark') {
      state = ThemeMode.dark;
    } else if (mode == 'system') {
      state = ThemeMode.system;
    } else {
      state = ThemeMode.light;
    }
  }

  Future<void> toggleTheme() async {
    if (state == ThemeMode.light) {
      state = ThemeMode.dark;
      await _prefs.setString(_key, 'dark');
    } else {
      state = ThemeMode.light;
      await _prefs.setString(_key, 'light');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _prefs.setString(_key, mode.name);
  }
}

class LanguageNotifier extends StateNotifier<Locale> {
  final SharedPreferences _prefs;
  static const _key = 'app_locale';

  LanguageNotifier(this._prefs) : super(const Locale('en')) {
    _loadLocale();
  }

  void _loadLocale() {
    final code = _prefs.getString(_key);
    if (code != null) {
      state = Locale(code);
    }
  }

  Future<void> setLocale(String languageCode) async {
    state = Locale(languageCode);
    await _prefs.setString(_key, languageCode);
  }
}

class WatchlistNotifier extends StateNotifier<Set<String>> {
  final SharedPreferences _prefs;
  static const _key = 'watchlist_symbols';

  WatchlistNotifier(this._prefs) : super({}) {
    _loadWatchlist();
  }

  void _loadWatchlist() {
    final list = _prefs.getStringList(_key);
    if (list != null) {
      state = list.toSet();
    }
  }

  Future<void> toggle(String symbol) async {
    final newState = Set<String>.from(state);
    if (newState.contains(symbol)) {
      newState.remove(symbol);
    } else {
      newState.add(symbol);
    }
    state = newState;
    await _prefs.setStringList(_key, state.toList());
  }

  bool contains(String symbol) => state.contains(symbol);
}
