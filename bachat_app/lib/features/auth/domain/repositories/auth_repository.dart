import 'package:bachat_app/core/error/result.dart';
import 'package:bachat_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  });
}
