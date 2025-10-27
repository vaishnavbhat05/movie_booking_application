import 'package:logger/web.dart';
import 'package:movie_booking/core/helper/logger_service.dart';

/// Implementation of [LoggerService] using the `logger` package.
///
/// Provides an initialized [Logger] instance with a [PrettyPrinter] format.
final class LoggerServiceImpl implements LoggerService {
  /// The logger instance used throughout the app.
  late final Logger logger;

  /// Initializes the [logger] instance with a [PrettyPrinter].
  ///
  /// Must be called before using [logger].
  void initialize() {
    logger = Logger(printer: PrettyPrinter());
  }

  @override
  void debug(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.d(message, time: time, error: error, stackTrace: stackTrace);
  }

  @override
  void error(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.e(message, time: time, error: error, stackTrace: stackTrace);
  }

  @override
  void fatal(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.f(message, time: time, error: error, stackTrace: stackTrace);
  }

  @override
  void info(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.i(message, time: time, error: error, stackTrace: stackTrace);
  }

  @override
  void trace(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.t(message, time: time, error: error, stackTrace: stackTrace);
  }

  @override
  void warning(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.w(message, time: time, error: error, stackTrace: stackTrace);
  }
}
