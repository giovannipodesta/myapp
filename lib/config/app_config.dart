/// Global application configuration
/// Allows distinction between dev, staging and production environments
class AppConfig {
  // Current environment (dev, staging, production)
  static AppEnvironment _environment = AppEnvironment.development;
  
  // Getters
  static AppEnvironment get environment => _environment;
  static bool get isDevelopment => _environment == AppEnvironment.development;
  static bool get isStaging => _environment == AppEnvironment.staging;
  static bool get isProduction => _environment == AppEnvironment.production;
  
  /// Initialize app configuration
  static void initialize(AppEnvironment env) {
    _environment = env;
  }
  
  /// API base URL according to environment
  static String get apiBaseUrl {
    switch (_environment) {
      case AppEnvironment.development:
        return 'http://localhost:9000/api';
      case AppEnvironment.staging:
        return 'https://staging-api.yourdomain.com/api';
      case AppEnvironment.production:
        return 'https://api.yourdomain.com/api';
    }
  }
  
  /// Whether to use mock data or real API
  static bool get useMockData {
    // In development, use mock by default
    // In production, always use real API
    return isDevelopment;
  }
  
  /// Logging level
  static LogLevel get logLevel {
    if (isProduction) {
      return LogLevel.error; // Only errors in production
    } else if (isStaging) {
      return LogLevel.warning; // Warnings and errors in staging
    } else {
      return LogLevel.debug; // Everything in development
    }
  }
  
  /// Timeout for HTTP requests
  static Duration get httpTimeout {
    return isDevelopment 
        ? const Duration(seconds: 60) // More time in dev for debugging
        : const Duration(seconds: 30);
  }
  
  /// Whether to show console logs
  static bool get showConsoleLogs => !isProduction;
  
  /// Whether to enable analytics
  static bool get enableAnalytics => isProduction || isStaging;
  
  /// Whether to enable crash reporting
  static bool get enableCrashReporting => isProduction || isStaging;
  
  /// App version
  static const String appVersion = '1.0.0';
  
  /// Build number
  static const int buildNumber = 1;
  
  /// App name
  static const String appName = 'MyApp';
  
  /// Bundle ID / Package name
  static const String packageName = 'com.example.myapp';
}

/// Application environments
enum AppEnvironment {
  development,
  staging,
  production,
}

/// Logging levels
enum LogLevel {
  debug,
  info,
  warning,
  error,
}
