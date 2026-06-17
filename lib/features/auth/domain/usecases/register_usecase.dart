import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso para registrar un nuevo usuario
class RegisterUseCase {
  final AuthRepository _repository;
  RegisterUseCase(this._repository);

  Future<User> execute({required String name, required String email, required String password}) {
    return _repository.register(name: name, email: email, password: password);
  }
}
