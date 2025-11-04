/// Performance configuration for the application
/// Optimizes cache, image loading, and network requests
class PerformanceConfig {
  // =========================================================================
  // CACHE CONFIGURATION
  // =========================================================================
  
  /// Maximum cache size in MB
  static const int maxCacheSizeMB = 100;
  
  /// Cache expiration time in hours
  static const int cacheExpirationHours = 24;
  
  /// Enable cache compression
  static const bool enableCacheCompression = true;
  
  // =========================================================================
  // IMAGE LOADING CONFIGURATION
  // =========================================================================
  
  /// Maximum image cache size in MB
  static const int maxImageCacheSizeMB = 50;
  
  /// Image cache expiration in days
  static const int imageCacheExpirationDays = 7;
  
  /// Enable image compression
  static const bool enableImageCompression = true;
  
  /// Image quality (0-100)
  static const int imageQuality = 85;
  
  /// Maximum image width for thumbnails
  static const int thumbnailMaxWidth = 300;
  
  /// Maximum image width for full images
  static const int fullImageMaxWidth = 1200;
  
  // =========================================================================
  // NETWORK CONFIGURATION
  // =========================================================================
  
  /// Enable request batching
  static const bool enableRequestBatching = true;
  
  /// Maximum concurrent requests
  static const int maxConcurrentRequests = 5;
  
  /// Enable response compression
  static const bool enableResponseCompression = true;
  
  // =========================================================================
  // PAGINATION CONFIGURATION
  // =========================================================================
  
  /// Default page size for lists
  static const int defaultPageSize = 20;
  
  /// Maximum page size
  static const int maxPageSize = 100;
  
  // =========================================================================
  // PRELOADING CONFIGURATION
  // =========================================================================
  
  /// Enable data preloading
  static const bool enablePreloading = true;
  
  /// Number of items to preload
  static const int preloadItemCount = 5;
  
  // =========================================================================
  // DEBOUNCE CONFIGURATION
  // =========================================================================
  
  /// Search debounce duration in milliseconds
  static const int searchDebounceDuration = 300;
  
  /// Input debounce duration in milliseconds
  static const int inputDebounceDuration = 500;
}
