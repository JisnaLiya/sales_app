import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final _client = http.Client();

  Future<http.Response> post(
    String url, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    return await _client.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        ...?headers,
      },
      body: jsonEncode(body ?? {}),
    );
  }
}
