import 'package:flutter/material.dart' show ThemeMode, Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/security/app_lock_service.dart';
import '../../core/security/biometric_service.dart';
import '../../core/security/sim_service.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/storage/session_manager.dart';
import '../../features/ai_ml/data/datasources/ml_remote_datasource.dart';
import '../../features/kyc_aa/data/datasources/kyc_aa_remote_datasource.dart';
import '../../features/user_engagement/notifications/data/datasources/notifications_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/entities/user.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';

// ==================== Core Services ====================

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return FlutterSecureStorageService();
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

final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService(ref.watch(sharedPreferencesProvider));
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService(
    ref.watch(flutterSecureStorageProvider),
    ref.watch(biometricServiceProvider),
  );
});

/// True when the lock screen should be shown
final appLockedProvider = StateProvider<bool>((ref) => false);

final simServiceProvider = Provider<SimService>((ref) {
  return RealSimService();
});

final simBindingServiceProvider = Provider<SimBindingService>((ref) {
  return SimBindingService(
    ref.watch(simServiceProvider),
    ref.watch(sharedPreferencesProvider),
  );
});

// ==================== Repository Providers ====================

final kycAaRemoteDatasourceProvider = Provider<KycAaRemoteDataSource>((ref) {
  return KycAaRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final kycStatusProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(kycAaRemoteDatasourceProvider).getKycStatus();
});

final aaAccountsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(kycAaRemoteDatasourceProvider).getAaAccounts();
});

final aaTransactionsProvider =
    FutureProvider.autoDispose.family<dynamic, String>((ref, accountId) {
  return ref
      .watch(kycAaRemoteDatasourceProvider)
      .getAaTransactions(accountId: accountId);
});

final aaConsentStatusProvider =
    FutureProvider.autoDispose.family<dynamic, String>((ref, consentId) {
  return ref
      .watch(kycAaRemoteDatasourceProvider)
      .getConsentStatus(consentId: consentId);
});

final mlRemoteDatasourceProvider = Provider<MlRemoteDataSource>((ref) {
  return MlRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

// ==================== Notifications Providers ====================

final notificationsRemoteDatasourceProvider = Provider<NotificationsRemoteDataSource>((ref) {
  return NotificationsRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final notificationsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(notificationsRemoteDatasourceProvider).getNotifications();
});

final notificationsUnreadCountProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(notificationsRemoteDatasourceProvider).getUnreadCount();
});

final notificationAlertsProvider = FutureProvider.autoDispose.family<dynamic, bool?>((ref, isRead) {
  return ref.watch(notificationsRemoteDatasourceProvider).getAlerts(isRead: isRead);
});

final alertsUnreadCountProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(notificationsRemoteDatasourceProvider).getAlertsUnreadCount();
});

final unifiedNotificationsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(notificationsRemoteDatasourceProvider).getUnifiedNotifications();
});

// ==================== ML Providers ====================

final mlRecommendationsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(mlRemoteDatasourceProvider).getRecommendations();
});

final mlSpendingInsightsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(mlRemoteDatasourceProvider).getSpendingInsights();
});

final mlAccountInsightsProvider = FutureProvider.autoDispose<dynamic>((ref) {
  return ref.watch(mlRemoteDatasourceProvider).getAccountInsights();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: AuthRemoteDataSourceImpl(ref.watch(httpClientProvider)),
  );
});

// ==================== State Management Providers ====================

// Auth State — delegates to auth_provider.dart's AuthNotifier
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

// ==================== Theme / Language / Watchlist Providers ====================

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
