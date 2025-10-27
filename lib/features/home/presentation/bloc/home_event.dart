import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  /// Creates a [HomeEvent].
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class MovieDetailsEvent extends HomeEvent {
  const MovieDetailsEvent();

  @override
  List<Object> get props => [];
}
