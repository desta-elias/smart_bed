import 'dart:io';
import 'package:dio/dio.dart';
import '../config/app_config.dart';

class NetworkUtils {
  static Future<bool> isNetworkAvailable() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static Future<bool> canReachBackend() async {
    try {
      final dio = Dio();
      dio.options.connectTimeout = const Duration(seconds: 5);
      dio.options.receiveTimeout = const Duration(seconds: 5);
      final response = await dio.get(AppConfig.baseUrl);
      return response.statusCode == 200;
    } catch (e) {
      print('❌ Cannot reach backend API - $e');
      return false;
    }
  }

  static String getBackendUrl() {
    // Extract host and port from the base URL
    final uri = Uri.parse(AppConfig.baseUrl);
    return '${uri.host}:${uri.port}';
  }

  static Future<Map<String, dynamic>> diagnoseConnection() async {
    final results = <String, dynamic>{};

    // Check general network connectivity
    results['network_available'] = await isNetworkAvailable();

    // Check if we can reach the backend via API
    results['backend_reachable'] = await canReachBackend();

    // Try to parse the backend URL
    try {
      final parsedUri = Uri.parse(AppConfig.baseUrl);
      results['url_parsed'] = true;
      results['host'] = parsedUri.host;
      results['port'] = parsedUri.port;
    } catch (e) {
      results['url_parsed'] = false;
      results['url_error'] = e.toString();
    }

    return results;
  }
}
