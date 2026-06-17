import '../entities/user.dart';

/// Contrato del repositorio de autenticación
abstract class AuthRepository {
  Future<User> signIn({required String email, required String password});
  Future<User> register({required String name, required String email, required String password});
  Future<void> saveSession({required String userId, required String userName});
  String? getUserId();
  String? getUserName();
  Future<void> clearSession();
}
