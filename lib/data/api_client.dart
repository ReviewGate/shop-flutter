import 'dart:convert';

import 'package:http/http.dart' as http;

/// The network lives only in the data layer: state and widgets never reach for http (ADR-001).
class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = _defaultBaseUrl})
      : _client = client ?? http.Client();

  static const String _defaultBaseUrl = 'https://api.shelf.example/api';

  /// Calls to external systems carry an explicit timeout: without one a hung server keeps the screen
  /// loading forever (ADR-004).
  static const Duration requestTimeout = Duration(seconds: 10);

  final http.Client _client;
  final String baseUrl;

  Future<Map<String, dynamic>> getJson(String path, [Map<String, String>? query]) async {
    final Uri uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);
    final http.Response response = await _client.get(uri).timeout(requestTimeout);

    if (response.statusCode != 200) {
      throw ApiException('Request $path finished with status ${response.statusCode}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> postJson(String path, Map<String, dynamic> body) async {
    final http.Response response = await _client
        .post(
          Uri.parse('$baseUrl$path'),
          headers: const {'content-type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(requestTimeout);

    if (response.statusCode != 200) {
      throw ApiException('Request $path finished with status ${response.statusCode}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  void dispose() => _client.close();
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
