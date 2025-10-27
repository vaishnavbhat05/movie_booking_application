import 'package:equatable/equatable.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    required this.status,
    this.data,
    this.errorMessage,
  });

  /// Returns the initial state for movies.
  factory HomeState.initial() =>
      const HomeState(data: [], status: HomeStatus.initial);

  /// The current status of the movie fetch process.
  final HomeStatus status;

  /// The list of movies fetched successfully.
  final List<HomeModel>? data;

  /// The error message if the API call fails.
  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<HomeModel>? data,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, data, errorMessage];
}
