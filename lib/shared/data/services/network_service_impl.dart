import 'package:dio/dio.dart';
import 'package:movie_booking/core/helper/network_service.dart';

/// Implementation of [NetworkService] using [Dio] for HTTP requests.
final class NetworkServiceImpl implements NetworkService {
  /// Creates a [NetworkServiceImpl] with the given [Dio] client.
  NetworkServiceImpl(this._dio);

  /// The internal [Dio] instance used for making HTTP requests.
  final Dio _dio;

  /// Exposes the underlying [Dio] client for internal use, e.g., interceptors.
  Dio get client => _dio;

  @override
  Future<Response> delete({required String url}) => _dio.delete(url);

  @override
  Future<Response> get({
    required String url,
    Map<String, dynamic>? queryParams,
    Options? options,
  }) =>
      _dio.get(url, queryParameters: queryParams, options: options);

  @override
  Future<Response> post({
    required String url,
    required Map<String, dynamic> data,
    Options? options,
  }) async {
    try {
      return await _dio.post(url, data: data, options: options);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Response> put({
    required String url,
    required Map<String, dynamic> data,
  }) =>
      _dio.put(url, data: data);

  @override
  Future<Response> request({
    required String url,
    required Map<String, dynamic> data,
    Options? options,
    Map<String, dynamic>? queryParams,
  }) =>
      _dio.request(
        url,
        data: data,
        options: options,
        queryParameters: queryParams,
      );

  @override
  Future<Response> fileUpload({
    required String url,
    required FormData formData,
    Options? options,
  }) =>
      _dio.put(url, data: formData, options: options);
}
