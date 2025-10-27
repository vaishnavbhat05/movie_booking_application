import 'package:flutter/material.dart';
import 'package:movie_booking/core/api_url.dart';
import 'package:movie_booking/core/helper/logger_helper.dart';
import 'package:movie_booking/core/helper/network_service.dart';
import 'package:movie_booking/core/network/exceptions/api_error_handler.dart';
import 'package:movie_booking/core/resources/api_response.dart';
import 'package:movie_booking/features/home/data/datasources/home_datasource.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';

class HomeDataSourceImpl implements HomeDataSource {
  HomeDataSourceImpl(this.networkService);

  final NetworkService networkService;

  @override
  Future<ApiResponse<List<HomeModel>>> fetchMovies() async {
    try {
      final response = await networkService.get(
        url: ApiUrl.getMovieDetails,
      );

      Log.d(response.data.toString());

      final List<dynamic> data = response.data as List<dynamic>;

      final movies = data
          .map((e) => HomeModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return ApiResponse(
        status: 'success',
        data: movies,
      );
    } catch (e) {
      Log.d(e.toString());

      throw handleApiError(e, fallbackMessage: 'Something Went Wrong');
    }
  }
}
