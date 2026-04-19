import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service for managing user preferences (non-sensitive data)
/// Uses secure storage for consistency with app architecture
abstract class UserPreferencesService {
  /// Check if this is the user's first time in the app
  Future<bool> isFirstTimeUser();

  /// Mark the app as opened before (not first time)
  Future<void> markAppAsOpened();

  /// Check if onboarding has been completed
  Future<bool> isOnboardingCompleted();

  /// Mark onboarding as completed
  Future<void> markOnboardingAsCompleted();

  /// Check if app tour has been viewed
  Future<bool> isAppTourViewed();

  /// Mark app tour as viewed
  Future<void> markAppTourAsViewed();

  /// Get list of features the user has seen tutorials for
  Future<List<String>> getViewedFeatures();

  /// Mark a feature as having been viewed
  Future<void> markFeatureAsViewed(String featureName);

  /// Reset all onboarding preferences (for testing)
  Future<void> resetOnboardingPreferences();
}

/// Implementation using FlutterSecureStorage
class SecureUserPreferencesService implements UserPreferencesService {
  static const String _firstTimeUserKey = 'app_first_time_user';
  static const String _onboardingCompletedKey = 'onboarding_completed';
  static const String _appTourViewedKey = 'app_tour_viewed';
  static const String _viewedFeaturesKey = 'viewed_features';

  late final FlutterSecureStorage _storage;

  SecureUserPreferencesService() {
    _storage = FlutterSecureStorage(
      aOptions: const AndroidOptions(
        keyCipherAlgorithm:
            KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
        storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
        resetOnError: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    );
  }

  @override
  Future<bool> isFirstTimeUser() async {
    try {
      final value = await _storage.read(key: _firstTimeUserKey);
      // If key doesn't exist or is 'true', it's first time
      return value == null || value == 'true';
    } catch (e) {
      print('Error reading first time user preference: $e');
      // On error, assume first time user to show onboarding
      return true;
    }
  }

  @override
  Future<void> markAppAsOpened() async {
    try {
      await _storage.write(key: _firstTimeUserKey, value: 'false');
    } catch (e) {
      print('Error marking app as opened: $e');
      rethrow;
    }
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    try {
      final value = await _storage.read(key: _onboardingCompletedKey);
      return value == 'true';
    } catch (e) {
      print('Error reading onboarding completed preference: $e');
      return false;
    }
  }

  @override
  Future<void> markOnboardingAsCompleted() async {
    try {
      await _storage.write(key: _onboardingCompletedKey, value: 'true');
    } catch (e) {
      print('Error marking onboarding as completed: $e');
      rethrow;
    }
  }

  @override
  Future<bool> isAppTourViewed() async {
    try {
      final value = await _storage.read(key: _appTourViewedKey);
      return value == 'true';
    } catch (e) {
      print('Error reading app tour viewed preference: $e');
      return false;
    }
  }

  @override
  Future<void> markAppTourAsViewed() async {
    try {
      await _storage.write(key: _appTourViewedKey, value: 'true');
    } catch (e) {
      print('Error marking app tour as viewed: $e');
      rethrow;
    }
  }

  @override
  Future<List<String>> getViewedFeatures() async {
    try {
      final value = await _storage.read(key: _viewedFeaturesKey);
      if (value == null) return [];
      return value.split(',');
    } catch (e) {
      print('Error reading viewed features: $e');
      return [];
    }
  }

  @override
  Future<void> markFeatureAsViewed(String featureName) async {
    try {
      final currentFeatures = await getViewedFeatures();
      if (!currentFeatures.contains(featureName)) {
        currentFeatures.add(featureName);
        await _storage.write(
          key: _viewedFeaturesKey,
          value: currentFeatures.join(','),
        );
      }
    } catch (e) {
      print('Error marking feature as viewed: $e');
      rethrow;
    }
  }

  @override
  Future<void> resetOnboardingPreferences() async {
    try {
      await _storage.delete(key: _firstTimeUserKey);
      await _storage.delete(key: _onboardingCompletedKey);
      await _storage.delete(key: _appTourViewedKey);
      await _storage.delete(key: _viewedFeaturesKey);
    } catch (e) {
      print('Error resetting onboarding preferences: $e');
      rethrow;
    }
  }
}
