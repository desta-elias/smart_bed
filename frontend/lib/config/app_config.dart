class AppConfig {
  // Backend configuration
  static const String baseUrl = 'http://192.168.99.213:3000';

  // API endpoints
  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authRefresh = '/auth/refresh';
  static const String patients = '/patients';
  static const String products = '/products';
  static const String orders = '/orders';
  static const String favorites = '/favorites';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String userIdKey = 'user_id';

  // App settings
  static const String appName = 'Smart Bed';
  static const String appVersion = '1.0.0';
}
