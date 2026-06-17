/// Constantes de la API de autenticación
class AuthApiConstants {
  static const String baseUrl = 'http://54.158.114.136:3000';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
