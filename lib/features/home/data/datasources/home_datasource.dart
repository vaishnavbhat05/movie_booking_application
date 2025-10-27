import 'package:movie_booking/core/resources/api_response.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';

abstract class HomeDataSource {
  Future<ApiResponse<List<HomeModel>>> fetchMovies();
}
