import '../../core/base/usecase.dart';
import '../entities/hotel_entities.dart';
import '../repositories/auth_repository.dart';

class LoginParams {
  final String email;
  final String password;
  final bool rememberMe;

  LoginParams({
    required this.email,
    required this.password,
    required this.rememberMe,
  });
}

class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  @override
  Future<Result<UserEntity>> call(LoginParams params) {
    return _repository.login(params.email, params.password, params.rememberMe);
  }
}
