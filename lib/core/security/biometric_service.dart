import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BiometricService {
  static const _keyBiometricEnabled = 'biometric_enabled';

  final LocalAuthentication _auth;
  final SharedPreferences _prefs;

  BiometricService(this._prefs) : _auth = LocalAuthentication();

  Future<bool> isAvailable() async {
    try {
      return await _auth.canCheckBiometrics || await _auth.isDeviceSupported();
    } catch (_) {
      return false;
    }
  }

  bool isEnabled() => _prefs.getBool(_keyBiometricEnabled) ?? false;

  Future<void> setEnabled(bool value) =>
      _prefs.setBool(_keyBiometricEnabled, value);

  Future<bool> authenticate({
    String reason = 'Authenticate to access WealthVault',
  }) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );
    } catch (_) {
      return false;
    }
  }
}
