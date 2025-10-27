import 'package:movie_booking/core/di/injections.dart';
import 'package:movie_booking/core/helper/network_service.dart';
import 'package:movie_booking/features/home/data/datasources/home_datasource.dart';
import 'package:movie_booking/features/home/data/datasources/home_datasource_impl.dart';
import 'package:movie_booking/features/home/data/repositories/home_repository_impl.dart';
import 'package:movie_booking/features/home/domain/home_repository.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_bloc.dart';

/// Initializes dependency injections for the Check-In feature.
Future<void> initHomeInjections() async {
  // Data Source
  getIt.registerLazySingleton<HomeDataSource>(
    () => HomeDataSourceImpl(getIt<NetworkService>()),
  );

  // Repository
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<HomeDataSource>()),
  );

  // Blocs
  getIt.registerFactory<HomeBloc>(() => HomeBloc(getIt<HomeRepository>()));
}
