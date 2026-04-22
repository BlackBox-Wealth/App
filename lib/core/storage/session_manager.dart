import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const _keyAuthToken = 'auth_token';
  static const _keyUserId = 'user_id';
  static const _keyLastRoute = 'last_route';
  static const _keySessionExpiry = 'session_expiry';
  static const _keyOnboardingCompleted = 'onboarding_completed';
  static const _sessionDurationDays = 30;

  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  SessionManager(this._secureStorage, this._prefs);

  // Save session
  Future<void> saveSession({
    required String userId,
    required String token,
  }) async {
    final expiry = DateTime.now()
        .add(const Duration(days: _sessionDurationDays))
        .millisecondsSinceEpoch;

    await _secureStorage.write(key: _keyAuthToken, value: token);
    await _prefs.setString(_keyUserId, userId);
    await _prefs.setInt(_keySessionExpiry, expiry);
  }

  // Check if session is valid
  Future<bool> isSessionValid() async {
    final token = await _secureStorage.read(key: _keyAuthToken);
    final expiry = _prefs.getInt(_keySessionExpiry);

    if (token == null || expiry == null) return false;

    return DateTime.now().millisecondsSinceEpoch < expiry;
  }

  // Get auth token
  Future<String?> getAuthToken() async {
    if (!await isSessionValid()) return null;
    return await _secureStorage.read(key: _keyAuthToken);
  }

  // Get user ID
  String? getUserId() {
    return _prefs.getString(_keyUserId);
  }

  // Save last route
  Future<void> saveLastRoute(String route) async {
    await _prefs.setString(_keyLastRoute, route);
  }

  // Get last route
  String? getLastRoute() {
    return _prefs.getString(_keyLastRoute);
  }

  // Clear session
  Future<void> clearSession() async {
    await _secureStorage.delete(key: _keyAuthToken);
    await _secureStorage.delete(key: _keyOnboardingCompleted);
    await _prefs.remove(_keyUserId);
    await _prefs.remove(_keySessionExpiry);
    await _prefs.remove(_keyLastRoute);
  }

  // Extend session
  Future<void> extendSession() async {
    if (await isSessionValid()) {
      final expiry = DateTime.now()
          .add(const Duration(days: _sessionDurationDays))
          .millisecondsSinceEpoch;
      await _prefs.setInt(_keySessionExpiry, expiry);
    }
  }
}
