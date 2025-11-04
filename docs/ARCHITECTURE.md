# Architecture Guide

## Overview

This Flutter application follows a clean architecture pattern with clear separation of concerns.

## Layers

### 1. Presentation Layer (`lib/screens/`, `lib/widgets/`)

- **Responsibility**: UI and user interaction
- **Components**: Screens, Widgets, UI logic
- **Dependencies**: Providers, Theme

```dart
// Example screen structure
class JobListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobs = ref.watch(jobsProvider);
    // UI code
  }
}
```

### 2. State Management Layer (`lib/providers/`)

- **Responsibility**: Application state
- **Technology**: Riverpod 2.5+
- **Components**: Providers, StateNotifiers

```dart
// Example provider
final jobsProvider = FutureProvider<List<Job>>((ref) async {
  final repository = ref.read(jobRepositoryProvider);
  return repository.getJobs();
});
```

### 3. Business Logic Layer (`lib/services/`)

- **Responsibility**: Business rules and logic
- **Components**: Services, Use cases
- **Dependencies**: Repositories

```dart
// Example service
class JobService {
  final JobRepository _repository;
  
  Future<List<Job>> searchJobs(String query) async {
    // Business logic
    return _repository.search(query);
  }
}
```

### 4. Data Layer (`lib/repositories/`)

- **Responsibility**: Data access and management
- **Components**: Repositories, Data sources
- **Dependencies**: API clients, Local storage

```dart
// Example repository
class JobRepository {
  final ApiClient _apiClient;
  final CacheService _cache;
  
  Future<List<Job>> getJobs() async {
    // Try cache first
    final cached = await _cache.get('jobs');
    if (cached != null) return cached;
    
    // Fetch from API
    final jobs = await _apiClient.getJobs();
    await _cache.set('jobs', jobs);
    return jobs;
  }
}
```

### 5. Models Layer (`lib/models/`)

- **Responsibility**: Data structures
- **Technology**: Freezed for immutability
- **Components**: Models, DTOs, Entities

```dart
// Example model
@freezed
class Job with _$Job {
  const factory Job({
    required String id,
    required String title,
    required String description,
    required DateTime createdAt,
  }) = _Job;
  
  factory Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);
}
```

## Data Flow

```
User Action
    ↓
Widget (UI)
    ↓
Provider (State)
    ↓
Service (Business Logic)
    ↓
Repository (Data Access)
    ↓
API Client / Cache
    ↓
Backend API
```

## Folder Structure

```
lib/
├── config/              # App and API configuration
├── constants/           # Global constants
├── core/               # Core functionality
│   ├── errors/         # Error handling
│   ├── network/        # Network utilities
│   └── utils/          # Core utilities
├── models/             # Data models
├── providers/          # Riverpod providers
├── repositories/       # Data repositories
├── screens/            # App screens
├── services/           # Business logic services
├── theme/              # App theme
├── utils/              # Helper utilities
├── widgets/            # Reusable widgets
└── main.dart           # Entry point
```

## Best Practices

### 1. Dependency Injection

Use Riverpod providers for dependency injection:

```dart
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(baseUrl: ApiConfig.apiUrl);
});

final jobRepositoryProvider = Provider<JobRepository>((ref) {
  final apiClient = ref.read(apiClientProvider);
  return JobRepository(apiClient);
});
```

### 2. Error Handling

Implement consistent error handling:

```dart
try {
  final jobs = await repository.getJobs();
  return jobs;
} on NetworkException catch (e) {
  // Handle network errors
  throw AppException('Network error: ${e.message}');
} catch (e) {
  // Handle other errors
  throw AppException('Unexpected error: $e');
}
```

### 3. State Management

Use appropriate providers for different scenarios:

- `Provider`: For immutable values
- `StateProvider`: For simple state
- `FutureProvider`: For async operations
- `StreamProvider`: For streams
- `StateNotifierProvider`: For complex state

### 4. Testing

Write tests for each layer:

```dart
// Repository test
test('getJobs returns list of jobs', () async {
  final repository = JobRepository(mockApiClient);
  final jobs = await repository.getJobs();
  expect(jobs, isA<List<Job>>());
});
```

## Performance Considerations

1. **Lazy Loading**: Load data only when needed
2. **Caching**: Cache frequently accessed data
3. **Pagination**: Implement pagination for large lists
4. **Image Optimization**: Use optimized image loading
5. **Debouncing**: Debounce search and input operations

## Security

1. **Token Storage**: Use secure storage for tokens
2. **Data Encryption**: Encrypt sensitive local data
3. **SSL Pinning**: Implement SSL pinning in production
4. **Input Validation**: Validate all user inputs
5. **API Security**: Use proper authentication headers

## Scalability

1. **Modular Design**: Keep modules independent
2. **Feature Flags**: Use feature flags for gradual rollouts
3. **Code Generation**: Use build_runner for code generation
4. **Documentation**: Document all public APIs
5. **Testing**: Maintain high test coverage
