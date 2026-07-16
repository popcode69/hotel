import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class ApiConstants {
  ApiConstants._();
  static const String baseUrl = 'https://starhotels.co.in/public/api/v1';
  static const int timeoutSeconds = 30;
  static const String headerAuth = 'Authorization';
  static const String headerContentType = 'Content-Type';
  static const String mimeJson = 'application/json';
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic responseBody;

  ApiException(this.message, {this.statusCode, this.responseBody});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}

class ApiResponse<T> {
  final T? data;
  final String message;
  final int statusCode;
  final bool success;

  ApiResponse({
    required this.data,
    required this.message,
    required this.statusCode,
    required this.success,
  });
}

class ApiClient {
  final http.Client _client;
  final Logger _logger = Logger();
  String? _authToken;

  ApiClient(this._client);

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuthToken() {
    _authToken = null;
  }

  Map<String, String> _buildHeaders() {
    final headers = {
      ApiConstants.headerContentType: ApiConstants.mimeJson,
    };
    if (_authToken != null) {
      headers[ApiConstants.headerAuth] = 'Bearer $_authToken';
    }
    return headers;
  }

  Future<dynamic> get(String endpoint) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    _logger.i('GET Request to: $uri');
    try {
      final response = await _client
          .get(uri, headers: _buildHeaders())
          .timeout(const Duration(seconds: ApiConstants.timeoutSeconds));
      return _processResponse(response);
    } catch (e) {
      _logger.e('GET Request Failed: $e');
      rethrow;
    }
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    _logger.i('POST Request to: $uri\nBody: ${jsonEncode(body)}');
    try {
      final response = await _client
          .post(uri, headers: _buildHeaders(), body: jsonEncode(body))
          .timeout(const Duration(seconds: ApiConstants.timeoutSeconds));
      return _processResponse(response);
    } catch (e) {
      _logger.e('POST Request Failed: $e');
      rethrow;
    }
  }

  dynamic _processResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body;
    _logger.d('Response status: $statusCode, body: $body');

    if (statusCode >= 200 && statusCode < 300) {
      if (body.isEmpty) return null;
      return jsonDecode(body);
    } else {
      throw ApiException(
        'Server returned failure status code.',
        statusCode: statusCode,
        responseBody: body,
      );
    }
  }
}
