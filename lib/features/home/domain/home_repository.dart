import 'package:fpdart/fpdart.dart';
import 'package:movie_booking/core/network/exceptions/network_exceptions.dart';
import 'package:movie_booking/core/resources/api_response.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';

abstract class HomeRepository {
  Future<Either<NetworkException, ApiResponse<List<HomeModel>>>>
      fetchMovieDetails();
}
