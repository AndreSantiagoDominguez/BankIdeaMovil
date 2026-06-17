import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/user_model.dart';
import 'constants/auth_api_constants.dart';

/// Contrato para el datasource remoto de autenticación
abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});
  Future<UserModel> register({required String name, required String email, required String password});
}

/// Implementación que consume la API REST
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client _client;

  AuthRemoteDataSourceImpl({required http.Client client}) : _client = client;

  @override
  Future<UserModel> signIn({required String email, required String password}) async {
    final response = await _client.post(
      Uri.parse('${AuthApiConstants.baseUrl}${AuthApiConstants.loginEndpoint}'),
      headers: AuthApiConstants.headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data['user']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al iniciar sesión');
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('${AuthApiConstants.baseUrl}${AuthApiConstants.registerEndpoint}'),
      headers: AuthApiConstants.headers,
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data['user']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al registrar');
    }
  }
}
