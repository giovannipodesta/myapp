# API Integration Guide

## Overview

This guide explains how to integrate your backend API with this Flutter application.

## Configuration

### 1. Environment Variables

Create a `.env` file from `.env.example`:

```env
API_BASE_URL=http://localhost:9000
API_VERSION=v1
API_TIMEOUT=30000
```

### 2. API Config

The API configuration is in `lib/config/api_config.dart`:

```dart
class ApiConfig {
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? 'http://localhost:9000';
  static String get apiUrl => '$baseUrl/api/$apiVersion';
}
```

## API Client

### Basic Usage

```dart
// Get instance
final apiClient = ref.read(apiClientProvider);

// Make request
final response = await apiClient.get('/jobs');
```

### With Authentication

```dart
final response = await apiClient.get(
  '/jobs',
  headers: ApiConfig.headersWithAuth(token),
);
```

## Endpoints

### Authentication

```dart
// Login
POST /api/v1/auth/login
Body: { "email": "user@example.com", "password": "password" }
Response: { "token": "jwt_token", "user": {...} }

// Signup
POST /api/v1/auth/signup
Body: { "email": "user@example.com", "password": "password", "name": "User" }
Response: { "message": "Verification email sent" }

// Verify Email
POST /api/v1/auth/verify-email
Body: { "email": "user@example.com", "code": "123456" }
Response: { "token": "jwt_token", "user": {...} }
```

### Users

```dart
// Get current user
GET /api/v1/users/me
Headers: { "Authorization": "Bearer {token}" }
Response: { "id": "1", "email": "user@example.com", ... }

// Update profile
PUT /api/v1/users/profile
Headers: { "Authorization": "Bearer {token}" }
Body: { "name": "New Name", ... }
Response: { "id": "1", "name": "New Name", ... }
```

### Jobs

```dart
// Get jobs
GET /api/v1/jobs?page=1&limit=20
Response: { "items": [...], "total": 100, "page": 1 }

// Get job by ID
GET /api/v1/jobs/{id}
Response: { "id": "1", "title": "Job Title", ... }

// Search jobs
GET /api/v1/jobs/search?q=developer&location=remote
Response: { "items": [...], "total": 50 }

// Create job (authenticated)
POST /api/v1/jobs
Headers: { "Authorization": "Bearer {token}" }
Body: { "title": "Job Title", "description": "...", ... }
Response: { "id": "1", "title": "Job Title", ... }
```

## Error Handling

### Standard Error Response

```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable message",
    "details": {}
  }
}
```

### Error Codes

- `UNAUTHORIZED`: Invalid or expired token
- `FORBIDDEN`: Insufficient permissions
- `NOT_FOUND`: Resource not found
- `VALIDATION_ERROR`: Invalid input data
- `SERVER_ERROR`: Internal server error

### Handling in Flutter

```dart
try {
  final response = await apiClient.get('/jobs');
  return response.data;
} on DioException catch (e) {
  if (e.response?.statusCode == 401) {
    // Handle unauthorized
    throw UnauthorizedException();
  } else if (e.response?.statusCode == 404) {
    // Handle not found
    throw NotFoundException();
  }
  throw ApiException(e.message);
}
```

## Authentication Flow

### 1. Login

```dart
Future<AuthResponse> login(String email, String password) async {
  final response = await apiClient.post(
    ApiConfig.loginEndpoint,
    data: {'email': email, 'password': password},
  );
  return AuthResponse.fromJson(response.data);
}
```

### 2. Store Token

```dart
await secureStorage.write(key: 'auth_token', value: token);
```

### 3. Add to Requests

```dart
final token = await secureStorage.read(key: 'auth_token');
final headers = ApiConfig.headersWithAuth(token);
```

### 4. Refresh Token

```dart
Future<String> refreshToken(String oldToken) async {
  final response = await apiClient.post(
    ApiConfig.refreshTokenEndpoint,
    headers: ApiConfig.headersWithAuth(oldToken),
  );
  return response.data['token'];
}
```

## Pagination

### Request

```dart
final response = await apiClient.get(
  '/jobs',
  queryParameters: {
    'page': 1,
    'limit': 20,
    'sort': 'created_at',
    'order': 'desc',
  },
);
```

### Response

```json
{
  "items": [...],
  "total": 100,
  "page": 1,
  "limit": 20,
  "pages": 5
}
```

## File Upload

```dart
Future<String> uploadFile(File file) async {
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(
      file.path,
      filename: file.path.split('/').last,
    ),
  });
  
  final response = await apiClient.post(
    '/upload',
    data: formData,
  );
  
  return response.data['url'];
}
```

## Caching Strategy

### Cache First

```dart
// Try cache first, then API
final cached = await cache.get('jobs');
if (cached != null) return cached;

final jobs = await apiClient.get('/jobs');
await cache.set('jobs', jobs, duration: Duration(hours: 1));
return jobs;
```

### Network First

```dart
// Try API first, fallback to cache
try {
  final jobs = await apiClient.get('/jobs');
  await cache.set('jobs', jobs);
  return jobs;
} catch (e) {
  final cached = await cache.get('jobs');
  if (cached != null) return cached;
  rethrow;
}
```

## Rate Limiting

Handle rate limiting responses:

```dart
if (response.statusCode == 429) {
  final retryAfter = response.headers['Retry-After'];
  await Future.delayed(Duration(seconds: int.parse(retryAfter)));
  // Retry request
}
```

## Testing

### Mock API Client

```dart
class MockApiClient extends Mock implements ApiClient {}

test('getJobs returns list of jobs', () async {
  final mockClient = MockApiClient();
  when(mockClient.get('/jobs')).thenAnswer(
    (_) async => Response(data: {'items': []}),
  );
  
  final repository = JobRepository(mockClient);
  final jobs = await repository.getJobs();
  
  expect(jobs, isEmpty);
});
```

## Best Practices

1. **Use DTOs**: Create separate models for API requests/responses
2. **Error Handling**: Always handle errors gracefully
3. **Timeouts**: Set appropriate timeouts for requests
4. **Retries**: Implement retry logic for failed requests
5. **Logging**: Log all API calls in development
6. **Caching**: Cache responses when appropriate
7. **Pagination**: Always paginate large lists
8. **Validation**: Validate data before sending to API
9. **Security**: Never log sensitive data
10. **Testing**: Write tests for all API interactions
