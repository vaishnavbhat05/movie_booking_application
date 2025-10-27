import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:movie_booking/core/helper/logger_helper.dart';
import 'package:movie_booking/core/network/exceptions/network_exceptions.dart';
import 'package:movie_booking/core/resources/api_response.dart';
import 'package:movie_booking/features/home/data/datasources/home_datasource.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';
import 'package:movie_booking/features/home/domain/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this.homeDataSource);

  /// The data source used for movie operations.
  final HomeDataSource homeDataSource;

  @override
  Future<Either<NetworkException, ApiResponse<List<HomeModel>>>>
      fetchMovieDetails() async {
    try {
      final response = await homeDataSource.fetchMovies();
      return Right(response);
    } catch (e) {
      Log.d('Error in checkIn repository: $e');
      return Left(handleDioOrGenericError(e));
    }
  }
}
