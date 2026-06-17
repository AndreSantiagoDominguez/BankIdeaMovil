import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso para iniciar sesión
class SignInUseCase {
  final AuthRepository _repository;
  SignInUseCase(this._repository);

  Future<User> execute({required String email, required String password}) {
    return _repository.signIn(email: email, password: password);
  }
}
