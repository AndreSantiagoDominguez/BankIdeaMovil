import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';
import '../datasources/local/auth_local_data_source.dart';

/// Implementación del repositorio de autenticación
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<User> signIn({required String email, required String password}) async {
    final user = await _remoteDataSource.signIn(email: email, password: password);
    await _localDataSource.saveUserId(user.id!);
    await _localDataSource.saveUserName(user.name);
    return user;
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return await _remoteDataSource.register(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> saveSession({required String userId, required String userName}) async {
    await _localDataSource.saveUserId(userId);
    await _localDataSource.saveUserName(userName);
  }

  @override
  String? getUserId() => _localDataSource.getUserId();

  @override
  String? getUserName() => _localDataSource.getUserName();

  @override
  Future<void> clearSession() => _localDataSource.clearSession();
}
