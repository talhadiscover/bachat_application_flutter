import 'package:bachat_app/core/error/result.dart';
import 'package:bachat_app/features/auth/domain/entities/user_entity.dart';
import 'package:bachat_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<UserEntity>> call(LoginParams params) {
    return _repository.login(
      email: params.email.trim(),
      password: params.password,
    );
  }
}

class LoginParams {
  const LoginParams({required this.email, required this.password});

  final String email;
  final String password;
}
