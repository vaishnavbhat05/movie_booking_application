import 'package:dio/dio.dart';

/// Custom exception class to represent network errors.
class NetworkException implements Exception {
  /// Creates a [NetworkException] with the given details.
  NetworkException({
    required this.requestOptions,
    required this.errorMessage,
    this.statusCode,
    this.responseCode,
  });

  /// The request options associated with the error.
  final RequestOptions requestOptions;

  /// The error message describing the exception.
  final String errorMessage;

  /// The HTTP status code, if available.
  final int? statusCode;

  /// The custom response code from the server, if available.
  final String? responseCode;

  @override
  String toString() => errorMessage;
}

/// Handles Dio-specific errors or generic errors and returns a [NetworkException].
NetworkException handleDioOrGenericError(Object error) {
  if (error is NetworkException) return error;

  if (error is DioException) {
    final responseData = error.response?.data;
    final responseCode =
        (responseData is Map<String, dynamic>)
            ? responseData['responseCode']?.toString()
            : null;

    return NetworkException(
      requestOptions: error.requestOptions,
      errorMessage: error.message ?? 'Something went wrong',
      statusCode: error.response?.statusCode,
      responseCode: responseCode,
    );
  }

  return NetworkException(
    requestOptions: RequestOptions(path: ''),
    errorMessage: error.toString(),
    statusCode: null,
    responseCode: null,
  );
}
