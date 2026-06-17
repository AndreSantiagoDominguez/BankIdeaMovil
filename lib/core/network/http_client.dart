import 'package:http/http.dart' as http;

/// Cliente HTTP simple con headers por defecto
class AppHttpClient {
  final http.Client _client;

  AppHttpClient({required http.Client client}) : _client = client;

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<http.Response> get(String url) async {
    return await _client.get(Uri.parse(url), headers: _headers);
  }

  Future<http.Response> post(String url, {required String body}) async {
    return await _client.post(Uri.parse(url), headers: _headers, body: body);
  }

  Future<http.Response> put(String url, {required String body}) async {
    return await _client.put(Uri.parse(url), headers: _headers, body: body);
  }

  Future<http.Response> delete(String url) async {
    return await _client.delete(Uri.parse(url), headers: _headers);
  }
}
