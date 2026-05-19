import 'package:shared_preferences/shared_preferences.dart';

// ==================== Abstract Interface ====================

abstract class SimService {
  Future<String?> getPhoneNumber();
  Future<String?> getCarrierName();
  Future<bool> isSimPresent();
}

// ==================== Real Implementation ====================
// Uses platform channel — swap in a plugin like `telephony` for production.
// On modern Android, READ_PHONE_STATE is restricted; iOS returns null always.
// The recommended production approach is SMS Retriever API on the backend.

class RealSimService implements SimService {
  @override
  Future<String?> getPhoneNumber() async {
    // TODO: integrate `telephony` plugin or SMS Retriever API
    return null;
  }

  @override
  Future<String?> getCarrierName() async {
    // TODO: integrate `telephony` plugin
    return null;
  }

  @override
  Future<bool> isSimPresent() async => false;
}

// ==================== Mock Implementation ====================

class MockSimService implements SimService {
  final String? phoneNumber;
  final String? carrierName;
  final bool simPresent;

  const MockSimService({
    this.phoneNumber = '+919876543210',
    this.carrierName = 'MockCarrier',
    this.simPresent = true,
  });

  @override
  Future<String?> getPhoneNumber() async => phoneNumber;

  @override
  Future<String?> getCarrierName() async => carrierName;

  @override
  Future<bool> isSimPresent() async => simPresent;
}

// ==================== SIM Binding Service ====================
// Handles storing and verifying the bound SIM phone number.

class SimBindingService {
  static const _keyBoundPhone = 'sim_bound_phone';
  static const _keySimBindingEnabled = 'sim_binding_enabled';

  final SimService _simService;
  final SharedPreferences _prefs;

  SimBindingService(this._simService, this._prefs);

  bool isEnabled() => _prefs.getBool(_keySimBindingEnabled) ?? false;

  String? getBoundPhone() => _prefs.getString(_keyBoundPhone);

  /// Binds the current SIM's phone number to this account.
  Future<SimBindingResult> bindSim() async {
    final phone = await _simService.getPhoneNumber();
    final carrier = await _simService.getCarrierName();
    final present = await _simService.isSimPresent();

    if (!present || phone == null) {
      return SimBindingResult(
        success: false,
        message: 'No SIM detected. SIM binding skipped.',
        phoneNumber: null,
        carrierName: null,
      );
    }

    await _prefs.setString(_keyBoundPhone, phone);
    await _prefs.setBool(_keySimBindingEnabled, true);

    return SimBindingResult(
      success: true,
      message: 'SIM bound successfully.',
      phoneNumber: phone,
      carrierName: carrier,
    );
  }

  /// Verifies the current SIM matches the bound phone number.
  Future<SimVerificationResult> verifySim() async {
    if (!isEnabled()) {
      return SimVerificationResult(verified: true, reason: 'SIM binding not enabled');
    }

    final boundPhone = getBoundPhone();
    if (boundPhone == null) {
      return SimVerificationResult(verified: false, reason: 'No SIM bound to this account');
    }

    final currentPhone = await _simService.getPhoneNumber();
    final present = await _simService.isSimPresent();

    if (!present) {
      return SimVerificationResult(verified: false, reason: 'SIM not detected in device');
    }

    // If real SIM returns null (restricted permission), allow through
    if (currentPhone == null) {
      return SimVerificationResult(verified: true, reason: 'SIM present but number unreadable — allowed');
    }

    final matches = currentPhone == boundPhone;
    return SimVerificationResult(
      verified: matches,
      reason: matches ? 'SIM verified' : 'SIM mismatch — possible SIM swap detected',
    );
  }

  Future<void> clearBinding() async {
    await _prefs.remove(_keyBoundPhone);
    await _prefs.setBool(_keySimBindingEnabled, false);
  }
}

// ==================== Result Types ====================

class SimBindingResult {
  final bool success;
  final String message;
  final String? phoneNumber;
  final String? carrierName;

  const SimBindingResult({
    required this.success,
    required this.message,
    required this.phoneNumber,
    required this.carrierName,
  });
}

class SimVerificationResult {
  final bool verified;
  final String reason;

  const SimVerificationResult({required this.verified, required this.reason});
}
