import 'package:dio/dio.dart';
import 'package:movie_booking/core/di/injections.dart';
import 'package:movie_booking/core/helper/logger_helper.dart';
import 'package:movie_booking/core/network/exceptions/network_exceptions.dart';
import 'package:movie_booking/shared/domain/service/response_message_service.dart';

/// Handles API errors and maps them to a [NetworkException].
/// Uses [fallbackMessage] if no specific message is found.
NetworkException handleApiError(
  Object error, {
  String fallbackMessage = 'Something went wrong',
}) {
  if (error is DioException) {
    final responseData = error.response?.data;
    final responseCode = (responseData is Map<String, dynamic>)
        ? responseData['responseCode']?.toString()
        : null;
    final serverMessage = (responseData is Map<String, dynamic>)
        ? responseData['message']?.toString()
        : null;

    Log.d(
      'API Error: ${error.message}, '
      'Response Code: $responseCode, '
      'HTTP Status: ${error.response?.statusCode}',
    );

    final responseMessageService = getIt<IResponseMessageService>();

    final mappedMessage = responseCode != null
        ? responseMessageService.getMessage(responseCode)
        : null;

    final message = mappedMessage?.isNotEmpty == true
        ? mappedMessage!
        : responseMessageService.getMessage('default') ??
            (serverMessage?.isNotEmpty == true
                ? serverMessage!
                : fallbackMessage);

    return NetworkException(
      requestOptions: error.requestOptions,
      errorMessage: message,
      statusCode: error.response?.statusCode,
      responseCode: responseCode,
    );
  }

  return NetworkException(
    requestOptions: RequestOptions(path: ''),
    errorMessage: fallbackMessage,
    statusCode: null,
    responseCode: null,
  );
}
