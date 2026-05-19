import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'biometric_service.dart';

class AppLockService {
  static const _keyMpin = 'app_lock_mpin';

  final FlutterSecureStorage _storage;
  final BiometricService _biometric;
  bool _hasMpinCache = false;

  AppLockService(this._storage, this._biometric);

  /// Call once at startup to warm the cache
  Future<void> init() async {
    final val = await _storage.read(key: _keyMpin);
    _hasMpinCache = val != null && val.isNotEmpty;
  }

  /// Synchronous — safe to call from lifecycle callbacks
  bool get hasMpinSync => _hasMpinCache;

  Future<bool> hasMpin() async {
    final val = await _storage.read(key: _keyMpin);
    _hasMpinCache = val != null && val.isNotEmpty;
    return _hasMpinCache;
  }

  Future<void> setMpin(String mpin) async {
    await _storage.write(key: _keyMpin, value: mpin);
    _hasMpinCache = true;
  }

  Future<bool> verifyMpin(String mpin) async {
    final stored = await _storage.read(key: _keyMpin);
    return stored == mpin;
  }

  Future<bool> isBiometricAvailable() => _biometric.isAvailable();
  bool isBiometricEnabled() => _biometric.isEnabled();

  Future<bool> authenticateWithBiometrics() =>
      _biometric.authenticate(reason: 'Unlock WealthVault');
}
