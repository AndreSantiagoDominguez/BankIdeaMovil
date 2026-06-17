import 'package:shared_preferences/shared_preferences.dart';

/// Contrato para almacenamiento local de sesión
abstract class AuthLocalDataSource {
  Future<void> saveUserId(String userId);
  Future<void> saveUserName(String name);
  String? getUserId();
  String? getUserName();
  Future<void> clearSession();
}

/// Implementación con SharedPreferences
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences _sharedPreferences;
  static const String _userIdKey = 'user_id';
  static const String _userNameKey = 'user_name';

  AuthLocalDataSourceImpl({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences;

  @override
  Future<void> saveUserId(String userId) async {
    await _sharedPreferences.setString(_userIdKey, userId);
  }

  @override
  Future<void> saveUserName(String name) async {
    await _sharedPreferences.setString(_userNameKey, name);
  }

  @override
  String? getUserId() {
    return _sharedPreferences.getString(_userIdKey);
  }

  @override
  String? getUserName() {
    return _sharedPreferences.getString(_userNameKey);
  }

  @override
  Future<void> clearSession() async {
    await _sharedPreferences.remove(_userIdKey);
    await _sharedPreferences.remove(_userNameKey);
  }
}
