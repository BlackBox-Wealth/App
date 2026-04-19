/// Base failure class for error handling
abstract class Failure {
  final String message;
  final String? code;
  final dynamic originalError;

  Failure({required this.message, this.code, this.originalError});

  @override
  String toString() => message;
}

/// Network-related failures
class NetworkFailure extends Failure {
  NetworkFailure({required String message, String? code, dynamic originalError})
    : super(
        message: message,
        code: code ?? 'NETWORK_ERROR',
        originalError: originalError,
      );
}

/// Authentication-related failures
class AuthenticationFailure extends Failure {
  AuthenticationFailure({
    required String message,
    String? code,
    dynamic originalError,
  }) : super(
         message: message,
         code: code ?? 'AUTH_ERROR',
         originalError: originalError,
       );
}

/// Authorization-related failures
class AuthorizationFailure extends Failure {
  AuthorizationFailure({
    required String message,
    String? code,
    dynamic originalError,
  }) : super(
         message: message,
         code: code ?? 'AUTHZ_ERROR',
         originalError: originalError,
       );
}

/// Server/API-related failures
class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure({
    required String message,
    String? code,
    this.statusCode,
    dynamic originalError,
  }) : super(
         message: message,
         code: code ?? 'SERVER_ERROR',
         originalError: originalError,
       );
}

/// Risk-related failures (when action is blocked due to risk)
class RiskBlockedFailure extends Failure {
  final double riskScore;
  final String riskReason;
  final List<String> riskFactors;

  RiskBlockedFailure({
    required String message,
    required this.riskScore,
    required this.riskReason,
    this.riskFactors = const [],
    dynamic originalError,
  }) : super(
         message: message,
         code: 'RISK_BLOCKED',
         originalError: originalError,
       );
}

/// Verification required failure
class VerificationRequiredFailure extends Failure {
  final String verificationType; // 'otp', 'mpin', 'biometric', 'email'
  final String? verificationSessionId;

  VerificationRequiredFailure({
    required String message,
    required this.verificationType,
    this.verificationSessionId,
    dynamic originalError,
  }) : super(
         message: message,
         code: 'VERIFICATION_REQUIRED',
         originalError: originalError,
       );
}

/// Cache-related failures
class CacheFailure extends Failure {
  CacheFailure({required String message, String? code, dynamic originalError})
    : super(
        message: message,
        code: code ?? 'CACHE_ERROR',
        originalError: originalError,
      );
}

/// Validation failures
class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;

  ValidationFailure({
    required String message,
    this.fieldErrors,
    String? code,
    dynamic originalError,
  }) : super(
         message: message,
         code: code ?? 'VALIDATION_ERROR',
         originalError: originalError,
       );
}

/// Generic/Unknown failures
class UnknownFailure extends Failure {
  UnknownFailure({required String message, String? code, dynamic originalError})
    : super(
        message: message,
        code: code ?? 'UNKNOWN_ERROR',
        originalError: originalError,
      );
}

/// Device-related failures
class DeviceFailure extends Failure {
  final String deviceIssue; // 'root', 'emulator', 'jailbreak', 'not_trusted'

  DeviceFailure({
    required String message,
    required this.deviceIssue,
    dynamic originalError,
  }) : super(
         message: message,
         code: 'DEVICE_ERROR',
         originalError: originalError,
       );
}

/// Custom exception that wraps failures
class AppException implements Exception {
  final Failure failure;

  AppException(this.failure);

  @override
  String toString() => failure.toString();
}
