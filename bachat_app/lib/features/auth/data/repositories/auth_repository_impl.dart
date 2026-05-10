import 'package:bachat_app/core/error/app_exception.dart';
import 'package:bachat_app/core/error/result.dart';
import 'package:bachat_app/core/network/network_info.dart';
import 'package:bachat_app/core/repository/base_repository.dart';
import 'package:bachat_app/core/services/logger_service.dart';
import 'package:bachat_app/features/auth/data/datasources/auth_api_service.dart';
import 'package:bachat_app/features/auth/domain/entities/user_entity.dart';
import 'package:bachat_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  AuthRepositoryImpl({
    required AuthApiService apiService,
    required NetworkInfo networkInfo,
    required LoggerService logger,
  }) : _apiService = apiService,
       _networkInfo = networkInfo,
       _logger = logger;

  final AuthApiService _apiService;
  final NetworkInfo _networkInfo;
  final LoggerService _logger;

  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  }) {
    return guard(() async {
      if (!await _networkInfo.isConnected) {
        throw const NetworkException(message: 'No internet connection');
      }

      _logger.info('Login requested for $email');
      return _apiService.login(email: email, password: password);
    });
  }
}
