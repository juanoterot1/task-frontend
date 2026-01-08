import 'dart:convert';

import 'package:http/http.dart' as http;

class HttpClient {
  HttpClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<http.Response> get(Uri url) async {
    return _client.get(url, headers: _headers);
  }

  Future<http.Response> post(Uri url, {Object? body}) async {
    return _client.post(url, headers: _headers, body: jsonEncode(body));
  }

  Future<http.Response> patch(Uri url, {Object? body}) async {
    return _client.patch(url, headers: _headers, body: jsonEncode(body));
  }

  Future<http.Response> delete(Uri url) async {
    return _client.delete(url, headers: _headers);
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
      };
}
