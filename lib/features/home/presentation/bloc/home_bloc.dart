import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking/features/home/domain/home_repository.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_event.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this.repository) : super(HomeState.initial()) {
    on<MovieDetailsEvent>(_onMovieDetailsEvent);
  }

  /// Repository used to fetch movie data.
  final HomeRepository repository;

  Future<void> _onMovieDetailsEvent(
    MovieDetailsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));

    final result = await repository.fetchMovieDetails();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: failure.errorMessage,
        ),
      ),
      (success) {
        final movies = success.data ?? [];
        emit(
          state.copyWith(
            status: HomeStatus.success,
            data: movies, // <-- List<MovieItemModel>
          ),
        );
      },
    );
  }
}
