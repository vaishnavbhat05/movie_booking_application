import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:movie_booking/core/helper/logger_service.dart';
import 'package:movie_booking/core/helper/network_service.dart';
import 'package:movie_booking/features/home/home.injections.dart';
import 'package:movie_booking/shared/data/services/logger_service_impl.dart';
import 'package:movie_booking/shared/data/services/network_service_impl.dart';
import 'package:movie_booking/shared/data/services/response_message_service_impl.dart';
import 'package:movie_booking/shared/domain/service/response_message_service.dart';

/// The global instance of [GetIt] used for dependency injection.
final getIt = GetIt.instance;

/// Initializes all dependency injections required for the app.
Future<void> initInjections() async {
  await initCommonInjections();
  await initHomeInjections();
}

/// Initializes common dependency injections required for the app.
Future<void> initCommonInjections() async {
  // Registering LoggerService with initialization
  getIt.registerLazySingleton<LoggerService>(() {
    final service = LoggerServiceImpl();
    service.initialize();
    return service;
  });

  getIt.registerSingletonAsync<IResponseMessageService>(() async {
    final service = ResponseMessageServiceImpl();
    await service.init();
    return service;
  });
  getIt.registerLazySingleton<NetworkService>(() {
    final dio = Dio(
      BaseOptions(
        // baseUrl: FlavorConfig.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
      ),
    );

    dio.interceptors.addAll([
      // CustomInterceptor(),
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
        logPrint: (object) => debugPrint(object.toString()),
      ),
    ]);
    return NetworkServiceImpl(dio);
  });
}
