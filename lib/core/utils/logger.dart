/// Logging utility for consistent logging across the app
import 'package:logger/logger.dart';

/// Global logger instance
final logger = AppLogger._instance;

class AppLogger {
  static final AppLogger _instance = AppLogger._internal();

  late final Logger _logger;

  AppLogger._internal() {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 3,
        errorMethodCount: 5,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
    );
  }

  /// Log info level message
  void info(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  /// Log debug level message
  void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  /// Log warning level message
  void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// Log error level message
  void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log verbose level message
  void verbose(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.v(message, error: error, stackTrace: stackTrace);
  }

  /// Log what trace (method calls)
  void wtf(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.wtf(message, error: error, stackTrace: stackTrace);
  }

  /// Close logger
  void close() {
    _logger.close();
  }
}

/// Convenience functions for global logger
void logInfo(String message) => logger.info(message);
void logDebug(String message) => logger.debug(message);
void logWarning(String message) => logger.warning(message);
void logError(String message, [dynamic error, StackTrace? stackTrace]) =>
    logger.error(message, error, stackTrace);
void logVerbose(String message) => logger.verbose(message);
