/// Result wrapper for consistent error handling across the application
/// Inspired by Rust's Result<T, E> pattern

/// Represents the result of an operation that can either succeed or fail
sealed class Result<T> {
  const Result();

  /// Create a success result
  factory Result.success(T data) => Success(data);

  /// Create a failure result
  factory Result.failure(Exception error) => Failure(error);

  /// Check if result is success
  bool get isSuccess => this is Success;

  /// Check if result is failure
  bool get isFailure => this is Failure;

  /// Get data if success, otherwise throw
  T getOrThrow() {
    if (this is Success) {
      return (this as Success<T>).data;
    }
    throw (this as Failure<T>).error;
  }

  /// Get data if success, otherwise return null
  T? getOrNull() {
    if (this is Success) {
      return (this as Success<T>).data;
    }
    return null;
  }

  /// Get error if failure, otherwise return null
  Exception? getErrorOrNull() {
    if (this is Failure) {
      return (this as Failure<T>).error;
    }
    return null;
  }

  /// Map success value
  Result<U> map<U>(U Function(T data) transform) {
    if (this is Success) {
      return Result.success(transform((this as Success<T>).data));
    }
    return Result.failure((this as Failure<T>).error);
  }

  /// Flat map (bind)
  Result<U> flatMap<U>(Result<U> Function(T data) transform) {
    if (this is Success) {
      return transform((this as Success<T>).data);
    }
    return Result.failure((this as Failure<T>).error);
  }

  /// Fold result - handle both success and failure
  U fold<U>(
    U Function(T data) onSuccess,
    U Function(Exception error) onFailure,
  ) {
    if (this is Success) {
      return onSuccess((this as Success<T>).data);
    }
    return onFailure((this as Failure<T>).error);
  }

  /// Execute callback on success
  Result<T> onSuccess(void Function(T data) callback) {
    if (this is Success) {
      callback((this as Success<T>).data);
    }
    return this;
  }

  /// Execute callback on failure
  Result<T> onFailure(void Function(Exception error) callback) {
    if (this is Failure) {
      callback((this as Failure<T>).error);
    }
    return this;
  }

  /// Recover from failure with a default value
  T recover(T Function(Exception error) recovery) {
    if (this is Success) {
      return (this as Success<T>).data;
    }
    return recovery((this as Failure<T>).error);
  }
}

/// Success case of Result
class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  String toString() => 'Success(data: $data)';
}

/// Failure case of Result
class Failure<T> extends Result<T> {
  final Exception error;

  const Failure(this.error);

  @override
  String toString() => 'Failure(error: $error)';
}

/// Custom exceptions for different error scenarios

class NetworkException implements Exception {
  final String message;
  final dynamic originalError;

  NetworkException(this.message, [this.originalError]);

  @override
  String toString() => 'NetworkException: $message';
}

class ValidationException implements Exception {
  final String message;
  final Map<String, String>? fieldErrors;

  ValidationException(this.message, [this.fieldErrors]);

  @override
  String toString() => 'ValidationException: $message';
}

class AuthenticationException implements Exception {
  final String message;

  AuthenticationException(this.message);

  @override
  String toString() => 'AuthenticationException: $message';
}

class AuthorizationException implements Exception {
  final String message;

  AuthorizationException(this.message);

  @override
  String toString() => 'AuthorizationException: $message';
}

class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException(this.message, [this.statusCode]);

  @override
  String toString() => 'ServerException: $message (Status: $statusCode)';
}

class CacheException implements Exception {
  final String message;

  CacheException(this.message);

  @override
  String toString() => 'CacheException: $message';
}

class UnknownException implements Exception {
  final String message;
  final dynamic originalError;

  UnknownException(this.message, [this.originalError]);

  @override
  String toString() => 'UnknownException: $message';
}
