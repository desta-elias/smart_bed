import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

class AuthService {
  static const String baseUrl = AppConfig.baseUrl; // Use centralized config
  String? _jwt;
  Map<String, dynamic>? _user;

  // Register a new user
  Future<bool> register(String email, String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'username': username,
        'password': password,
      }),
    );
    return response.statusCode == 201 || response.statusCode == 200;
  }

  // Login and store JWT and user info
  Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _jwt = data['accessToken'];
      _user = _parseJwt(_jwt!);
      return true;
    }
    return false;
  }

  // Get current user info from JWT
  Map<String, dynamic>? get currentUser => _user;
  String? get token => _jwt;

  // Helper to decode JWT
  Map<String, dynamic> _parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('invalid token');
    }
    final payload = base64Url.normalize(parts[1]);
    final payloadMap = json.decode(utf8.decode(base64Url.decode(payload)));
    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('invalid payload');
    }
    return payloadMap;
  }
}
