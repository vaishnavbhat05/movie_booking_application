import 'package:dio/dio.dart';

/// Abstract class defining the network service interface.
abstract class NetworkService {
  /// Sends a POST request to the given [url] with the provided [data] and optional [options].
  Future<Response> post({
    required String url,
    required Map<String, dynamic> data,
    Options? options,
  });

  /// Sends a GET request to the given [url] with optional [queryParams] and [options].
  Future<Response> get({
    required String url,
    Map<String, dynamic>? queryParams,
    Options? options,
  });

  /// Sends a DELETE request to the given [url].
  Future<Response> delete({required String url});

  /// Sends a PUT request to the given [url] with the provided [data].
  Future<Response> put({
    required String url,
    required Map<String, dynamic> data,
  });

  /// Uploads a file to the given [url] using the provided [formData] and optional [options].
  Future<Response> fileUpload({
    required String url,
    required FormData formData,
    Options? options,
  });

  /// Sends a generic request to the given [url] with [data], optional [queryParams], and [options].
  Future<Response> request({
    required String url,
    required Map<String, dynamic> data,
    Options? options,
    Map<String, dynamic>? queryParams,
  });
}
