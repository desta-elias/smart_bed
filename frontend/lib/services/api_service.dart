import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../utils/network_utils.dart';

class ApiService {
  static ApiService? _instance;
  late final Dio _dio;
  String? _token;
  String? _refreshToken;
  int? _userId;
  bool _initialized = false;

  factory ApiService() {
    _instance ??= ApiService._internal();
    return _instance!;
  }

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _setupInterceptors();
    _loadToken();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (!_initialized) {
            await _loadToken();
          }
          if (_token != null) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401 &&
              _refreshToken != null &&
              error.requestOptions != null) {
            // Try to refresh token
            try {
              await refreshToken();
              // Retry the original request with new token
              final newHeaders =
                  Map<String, dynamic>.from(error.requestOptions!.headers);
              if (_token != null) {
                newHeaders['Authorization'] = 'Bearer $_token';
              }
              final retryResponse = await _dio.request(
                error.requestOptions!.path,
                options: Options(
                  method: error.requestOptions!.method,
                  headers: newHeaders,
                ),
                data: error.requestOptions!.data,
                queryParameters: error.requestOptions!.queryParameters,
              );
              handler.resolve(retryResponse);
            } catch (refreshError) {
              // If refresh fails, clear token
              _clearToken();
              handler.next(error);
            }
          } else {
            if (error.response?.statusCode == 401) {
              _clearToken();
            }
            handler.next(error);
          }
        },
      ),
    );
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(AppConfig.tokenKey);
    _refreshToken = prefs.getString(AppConfig.refreshTokenKey);
    _userId = prefs.getInt(AppConfig.userIdKey);
    _initialized = true;
  }

  Future<void> _saveToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.tokenKey, token);
  }

  Future<void> _saveRefreshToken(String refreshToken) async {
    _refreshToken = refreshToken;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.refreshTokenKey, refreshToken);
  }

  Future<void> _saveUserId(int userId) async {
    _userId = userId;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConfig.userIdKey, userId);
  }

  void _clearToken() {
    _token = null;
    _refreshToken = null;
    _userId = null;
    SharedPreferences.getInstance().then((prefs) {
      prefs.remove(AppConfig.tokenKey);
      prefs.remove(AppConfig.refreshTokenKey);
      prefs.remove(AppConfig.userIdKey);
    });
  }

  // Authentication methods
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        AppConfig.authLogin,
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final token =
            response.data['accessToken'] ?? response.data['access_token'];
        if (token != null) {
          await _saveToken(token);

          final refreshToken =
              response.data['refreshToken'] ?? response.data['refresh_token'];
          if (refreshToken != null && refreshToken is String) {
            await _saveRefreshToken(refreshToken);
          }

          // Extract user info from response
          final userData = response.data['user'] ?? response.data;

          // Store user data if available
          if (userData is Map<String, dynamic>) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(AppConfig.userKey, userData.toString());

            final userId = userData['id'] ?? userData['userId'];
            if (userId != null && userId is int) {
              await _saveUserId(userId);
            }
          }

          return response.data;
        }
        throw Exception('Login failed: No token received');
      }
      throw Exception('Login failed');
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<Map<String, dynamic>> register(
      String username, String email, String password) async {
    try {
      final requestData = {
        'username': username,
        'email': email,
        'password': password,
      };

      final response = await _dio.post(
        AppConfig.authRegister,
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      }

      throw Exception(
          'Registration failed with status: ${response.statusCode}');
    } catch (e) {
      if (e is DioException && e.response?.data != null) {
        final errorData = e.response!.data;
        if (errorData is Map<String, dynamic>) {
          final errorMessage =
              errorData['message'] ?? errorData['error'] ?? 'Unknown error';
          throw Exception('Registration failed: $errorMessage');
        }
      }
      throw Exception('Registration failed: $e');
    }
  }

  Future<Map<String, dynamic>> refreshToken() async {
    if (_refreshToken == null || _userId == null) {
      throw Exception('No refresh token or userId available');
    }
    try {
      final response = await _dio.post(
        AppConfig.authRefresh,
        data: {'userId': _userId, 'refreshToken': _refreshToken},
      );
      if (response.statusCode == 200) {
        final newToken = response.data['accessToken'];
        if (newToken != null) {
          await _saveToken(newToken);
          return response.data;
        }
        throw Exception('Refresh failed: No new token');
      }
      throw Exception('Refresh failed');
    } catch (e) {
      throw Exception('Refresh failed: $e');
    }
  }

  // Patient methods
  Future<List<dynamic>> getPatients() async {
    try {
      final response = await _dio.get(AppConfig.patients);
      print('API Response status: ${response.statusCode}');
      print('API Response data: ${response.data}');
      if (response.statusCode == 200) {
        // Check if response.data is a list directly or wrapped in 'data' key
        if (response.data is List) {
          return response.data;
        } else if (response.data is Map<String, dynamic> &&
            response.data['data'] is List) {
          return response.data['data'];
        } else {
          throw Exception('Unexpected response format: ${response.data}');
        }
      }
      throw Exception('Failed to load patients');
    } catch (e) {
      throw Exception('Failed to load patients: $e');
    }
  }

  Future<Map<String, dynamic>> createPatient(
      Map<String, dynamic> patientData) async {
    try {
      final response = await _dio.post(
        AppConfig.patients,
        data: patientData,
      );
      if (response.statusCode == 201) {
        return response.data;
      }
      throw Exception('Failed to create patient');
    } catch (e) {
      throw Exception('Failed to create patient: $e');
    }
  }

  Future<Map<String, dynamic>> getPatient(String id) async {
    try {
      final response = await _dio.get('${AppConfig.patients}/$id');
      if (response.statusCode == 200) {
        return response.data;
      }
      throw Exception('Failed to load patient');
    } catch (e) {
      throw Exception('Failed to load patient: $e');
    }
  }

  Future<Map<String, dynamic>> updatePatient(
      String id, Map<String, dynamic> data) async {
    try {
      final response = await _dio.patch(
        '${AppConfig.patients}/$id',
        data: data,
      );
      if (response.statusCode == 200) {
        return response.data;
      }
      throw Exception('Failed to update patient');
    } catch (e) {
      throw Exception('Failed to update patient: $e');
    }
  }

  Future<void> deletePatient(String id) async {
    try {
      final response = await _dio.delete('${AppConfig.patients}/$id');
      if (response.statusCode != 204) {
        throw Exception('Failed to delete patient');
      }
    } catch (e) {
      throw Exception('Failed to delete patient: $e');
    }
  }

  // Utility methods
  bool get isAuthenticated => _token != null;
  String? get token => _token;

  Future<void> logout() async {
    _clearToken();
  }

  Future<bool> checkBackendConnection() async {
    print("Starting backend connection check...");
    try {
      // Check if we can reach the backend via API
      final backendReachable = await NetworkUtils.canReachBackend();
      if (!backendReachable) {
        return false;
      }

      // Try multiple endpoints to check API connectivity
      final endpoints = ['/joy', '/users'];

      for (final endpoint in endpoints) {
        try {
          final response = await _dio.get(
            endpoint,
            options: Options(
              sendTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
            ),
          );
          print('Endpoint response: $response');
          if (response.statusCode == 200 || response.statusCode == 404) {
            return true;
          }
        } catch (endpointError) {
          print('Endpoint $endpoint failed: $endpointError');
          continue; // Try next endpoint
        }
      }

      // If we reach here, all endpoints failed
      return false;
    } catch (e) {
      return false;
    }
  }
}
