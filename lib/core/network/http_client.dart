import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';

/// Custom interceptor for logging and token management
class AppInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Log request details
    if (kDebugMode) {
      print('==> REQUEST: ${options.method} ${options.path}');
      print('Headers: ${options.headers}');
      if (options.data != null) print('Data: ${options.data}');
    }

    // Add authorization token if available
    // In production, retrieve from secure storage
    // final token = await secureStorage.read(key: 'auth_token');
    // if (token != null) {
    //   options.headers['Authorization'] = 'Bearer $token';
    // }

    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      print('<== RESPONSE: ${response.statusCode}');
      print('Data: ${response.data}');
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      print('!!! ERROR: ${err.message}');
      print('Error Type: ${err.type}');
    }
    handler.next(err);
  }
}

/// HTTP client wrapper for API calls
class HttpClient {
  final Dio _dio;

  HttpClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConstants.baseUrl,
              connectTimeout: AppConstants.apiTimeout,
              receiveTimeout: AppConstants.apiTimeout,
              contentType: 'application/json',
            ),
          ) {
    _dio.interceptors.add(AppInterceptor());
  }

  /// GET request
  Future<T> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return fromJson(response.data);
      } else {
        throw ServerFailure(
          message: response.statusMessage ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// POST request
  Future<T> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return fromJson(response.data);
      } else {
        throw ServerFailure(
          message: response.statusMessage ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// PUT request
  Future<T> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return fromJson(response.data);
      } else {
        throw ServerFailure(
          message: response.statusMessage ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// PATCH request
  Future<T> patch<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.patch(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return fromJson(response.data);
      } else {
        throw ServerFailure(
          message: response.statusMessage ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// DELETE request
  Future<T> delete<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return fromJson(response.data ?? {});
      } else {
        throw ServerFailure(
          message: response.statusMessage ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Handle DIO errors
  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkFailure(
          message: 'Connection timeout. Please try again.',
          code: 'TIMEOUT',
          originalError: error,
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data['message'] ?? 'Server error';

        if (statusCode == 401) {
          return AuthenticationFailure(message: message, originalError: error);
        } else if (statusCode == 403) {
          return AuthorizationFailure(message: message, originalError: error);
        } else {
          return ServerFailure(
            message: message,
            statusCode: statusCode,
            originalError: error,
          );
        }

      case DioExceptionType.cancel:
        return NetworkFailure(
          message: 'Request cancelled',
          code: 'CANCELLED',
          originalError: error,
        );

      case DioExceptionType.unknown:
      default:
        return NetworkFailure(
          message: error.message ?? 'Network error occurred',
          originalError: error,
        );
    }
  }
}
