import 'package:bachat_app/core/network/api_client.dart';
import 'package:bachat_app/core/network/network_info.dart';
import 'package:bachat_app/core/services/local_storage_service.dart';
import 'package:bachat_app/core/services/logger_service.dart';
import 'package:bachat_app/features/auth/data/datasources/auth_api_service.dart';
import 'package:bachat_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:bachat_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:bachat_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:bachat_app/features/auth/bloc/login_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

@injectableInit
Future<void> configureDependencies() async {
  // TODO: Replace this manual graph with generated injectable config when the
  // app needs environment-specific modules:
  // flutter pub run build_runner build --delete-conflicting-outputs
  if (getIt.isRegistered<Dio>()) {
    return;
  }

  final preferences = await SharedPreferences.getInstance();

  getIt
    ..registerLazySingleton<Dio>(ApiClient.createDio)
    ..registerLazySingleton(() => Connectivity())
    ..registerLazySingleton(() => LocalStorageService(preferences))
    ..registerLazySingleton(LoggerService.new)
    ..registerLazySingleton(() => ApiClient(getIt<Dio>()))
    ..registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(getIt<Connectivity>()),
    )
    ..registerLazySingleton(() => AuthApiService(getIt<ApiClient>()))
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        apiService: getIt<AuthApiService>(),
        networkInfo: getIt<NetworkInfo>(),
        logger: getIt<LoggerService>(),
      ),
    )
    ..registerFactory(() => LoginUseCase(getIt<AuthRepository>()))
    ..registerFactory(() => LoginBloc(getIt<LoginUseCase>()));
}
