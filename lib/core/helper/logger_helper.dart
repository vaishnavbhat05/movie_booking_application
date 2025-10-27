import 'package:movie_booking/core/di/injections.dart';
import 'package:movie_booking/core/helper/logger_service.dart';

/// A helper class for logging messages at different levels.
/// Uses [LoggerService] from dependency injection.
class Log {
  /// Gets the [LoggerService] instance from the service locator.
  static LoggerService get _logger => getIt<LoggerService>();

  /// Logs a debug message.
  static void d(dynamic message) => _logger.debug(message);

  /// Logs an info message.
  static void i(dynamic message) => _logger.info(message);

  /// Logs a warning message.
  static void w(dynamic message) => _logger.warning(message);

  /// Logs an error message, with optional [error] and [stackTrace].
  static void e(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logger.error(message, error: error, stackTrace: stackTrace);
}
