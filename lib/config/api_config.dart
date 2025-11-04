import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Secure configuration for REST API connection
/// 
/// RECOMMENDED ARCHITECTURE:
/// - Flutter Client → REST API Backend → Database
/// - JWT Authentication
/// - HTTPS in production
/// - Server-side rate limiting
class ApiConfig {
  // =========================================================================
  // API ENDPOINTS
  // =========================================================================
  
  /// Base API URL (from .env or localhost for development)
  static String get baseUrl => 
      dotenv.env['API_BASE_URL'] ?? 'http://localhost:9000';
  
  /// API version
  static String get apiVersion => 
      dotenv.env['API_VERSION'] ?? 'v1';
  
  /// Full API URL with version
  static String get apiUrl => '$baseUrl/api/$apiVersion';
  
  // =========================================================================
  // AUTHENTICATION ENDPOINTS
  // =========================================================================
  
  static String get loginEndpoint => '$apiUrl/auth/login';
  static String get signupEndpoint => '$apiUrl/auth/signup';
  static String get verifyEmailEndpoint => '$apiUrl/auth/verify-email';
  static String get resendVerificationEndpoint => '$apiUrl/auth/resend-verification';
  static String get refreshTokenEndpoint => '$apiUrl/auth/refresh';
  static String get logoutEndpoint => '$apiUrl/auth/logout';
  static String get validateTokenEndpoint => '$apiUrl/auth/validate';
  
  // =========================================================================
  // USER ENDPOINTS
  // =========================================================================
  
  static String get usersEndpoint => '$apiUrl/users';
  static String get usersMeEndpoint => '$usersEndpoint/me';
  static String userByIdEndpoint(String id) => '$usersEndpoint/$id';
  static String get userProfileEndpoint => '$usersEndpoint/profile';
  
  // =========================================================================
  // JOB ENDPOINTS
  // =========================================================================
  
  static String get jobsEndpoint => '$apiUrl/jobs';
  static String jobByIdEndpoint(String id) => '$jobsEndpoint/$id';
  static String get jobsSearchEndpoint => '$jobsEndpoint/search';
  static String get jobsRecentEndpoint => '$jobsEndpoint/recent';
  static String get jobsPopularEndpoint => '$jobsEndpoint/popular';
  static String jobsByUserEndpoint(String userId) => '$usersEndpoint/$userId/jobs';
  
  // =========================================================================
  // TIMEOUT CONFIGURATION
  // =========================================================================
  
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // =========================================================================
  // RETRY CONFIGURATION
  // =========================================================================
  
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);
  
  // =========================================================================
  // COMMON HEADERS
  // =========================================================================
  
  static Map<String, String> get defaultHeaders => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'X-Client-Version': '1.0.0',
  };
  
  static Map<String, String> headersWithAuth(String token) => {
    ...defaultHeaders,
    'Authorization': 'Bearer $token',
  };
  
  // =========================================================================
  // DEVELOPMENT CONFIGURATION
  // =========================================================================
  
  static bool get isDevelopment => 
      dotenv.env['APP_ENV'] == 'development';
  
  static bool get enableLogging => 
      dotenv.env['API_LOGGING'] == 'true' || isDevelopment;
  
  static bool get useSSL => 
      dotenv.env['API_USE_SSL'] == 'true' || 
      dotenv.env['APP_ENV'] == 'production';
  
  // =========================================================================
  // INITIALIZATION
  // =========================================================================
  
  /// ⚡ OPTIMIZATION: Non-blocking initialization
  /// Does not block app startup - uses defaults until loaded
  static Future<void> initialize() async {
    try {
      if (!dotenv.isInitialized) {
        await dotenv.load(fileName: '.env');
      }
    } catch (e) {
      // Use default values if no .env (not a critical error)
      if (kDebugMode) {
        debugPrint('⚠️ .env not found, using defaults');
      }
    }
  }
  
  /// ⚡ CRITICAL OPTIMIZATION: Initialize after first frame
  /// This allows UI to render immediately without waiting for .env
  static void initializeAsync() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await initialize();
    });
  }
  
  // =========================================================================
  // DIAGNOSTIC INFORMATION
  // =========================================================================
  
  static Map<String, dynamic> getDiagnosticInfo() {
    return {
      'baseUrl': baseUrl,
      'apiVersion': apiVersion,
      'apiUrl': apiUrl,
      'isDevelopment': isDevelopment,
      'useSSL': useSSL,
      'enableLogging': enableLogging,
    };
  }
}
