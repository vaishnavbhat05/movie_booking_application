/// Abstract service for logging messages at various severity levels.
abstract class LoggerService {
  /// Logs a debug message.
  ///
  /// [message] is the content to log.
  /// [time] optionally specifies the log timestamp.
  /// [error] optionally provides an associated error object.
  /// [stackTrace] optionally provides the stack trace.
  void debug(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });

  /// Logs an informational message.
  void info(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });

  /// Logs an error message.
  void error(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });

  /// Logs a warning message.
  void warning(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });

  /// Logs a fatal message, typically for unrecoverable errors.
  void fatal(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });

  /// Logs a trace message, useful for debugging program flow.
  void trace(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  });
}
