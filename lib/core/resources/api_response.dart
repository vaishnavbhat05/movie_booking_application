/// Represents a generic API response.
///
/// The [ApiResponse] class is used to encapsulate the response returned from an API call.
/// It is a generic class, allowing you to specify the type of data expected in the response.
///
/// The [fromJson] factory constructor creates an instance of [ApiResponse] from a JSON object.
///
/// Type parameter [T] specifies the type of the data contained in the response.
class ApiResponse<T> {
  /// Factory constructor to create an [ApiResponse] from a JSON object.
  ///
  /// [json] is the JSON map received from the API.
  /// [jsonToData] is an optional function to convert the 'data' field from JSON to type [T].
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json)? jsonToData,
  ) => ApiResponse<T>(
    status: json['status'] as String? ?? 'error',
    message: json['message'] as String?,
    responseCode: json['responseCode']?.toString(),
    data:
        jsonToData != null && json['data'] != null
            ? jsonToData(json['data'])
            : null,
  );

  /// Creates an [ApiResponse] instance.
  const ApiResponse({
    required this.status,
    this.message,
    this.responseCode,
    this.data,
  });

  /// The status of the API response (e.g., 'success', 'error').
  final String status;

  /// The message returned from the API, if any.
  final String? message;

  /// The response code from the API, if any.
  final String? responseCode;

  /// The data returned from the API, if any.
  final T? data;

  /// Returns true if the response is successful and contains data.
  bool get isSuccess => status == 'success' && data != null;

  /// Returns true if the response is an error and contains a message.
  bool get isError => status == 'error' && message != null;

  /// Helper for safe access
  T requireDataOrThrow() {
    if (isSuccess && data != null) return data!;
    throw Exception(message ?? 'Unknown error occurred');
  }
}
