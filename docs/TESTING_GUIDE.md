# Testing Guide

## Overview

This guide covers testing strategies and best practices for this Flutter application.

## Test Types

### 1. Unit Tests

Test individual functions, methods, and classes in isolation.

**Location**: `test/`

**Example**:
```dart
// test/services/job_service_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('JobService', () {
    late JobService service;
    late MockJobRepository mockRepository;

    setUp(() {
      mockRepository = MockJobRepository();
      service = JobService(mockRepository);
    });

    test('searchJobs returns filtered jobs', () async {
      // Arrange
      final jobs = [Job(id: '1', title: 'Developer')];
      when(mockRepository.search('dev')).thenAnswer((_) async => jobs);

      // Act
      final result = await service.searchJobs('dev');

      // Assert
      expect(result, equals(jobs));
      verify(mockRepository.search('dev')).called(1);
    });
  });
}
```

### 2. Widget Tests

Test individual widgets and their interactions.

**Location**: `test/widgets/`

**Example**:
```dart
// test/widgets/job_card_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('JobCard displays job information', (tester) async {
    // Arrange
    final job = Job(id: '1', title: 'Developer', description: 'Test job');

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: JobCard(job: job),
        ),
      ),
    );

    // Assert
    expect(find.text('Developer'), findsOneWidget);
    expect(find.text('Test job'), findsOneWidget);
  });
}
```

### 3. Integration Tests

Test complete user flows and interactions.

**Location**: `integration_test/`

**Example**:
```dart
// integration_test/app_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('complete login flow', (tester) async {
    // Launch app
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    // Find and tap login button
    final loginButton = find.text('Login');
    expect(loginButton, findsOneWidget);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Enter credentials
    await tester.enterText(find.byType(TextField).first, 'user@example.com');
    await tester.enterText(find.byType(TextField).last, 'password');
    
    // Submit
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    // Verify navigation to home
    expect(find.text('Home'), findsOneWidget);
  });
}
```

## Running Tests

### All Tests
```bash
flutter test
```

### Specific Test File
```bash
flutter test test/services/job_service_test.dart
```

### With Coverage
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

### Integration Tests
```bash
flutter test integration_test/
```

## Mocking

### Using Mockito

1. **Add dependency**:
```yaml
dev_dependencies:
  mockito: ^5.4.0
  build_runner: ^2.4.0
```

2. **Create mock**:
```dart
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([JobRepository])
void main() {
  // Tests here
}
```

3. **Generate mocks**:
```bash
flutter pub run build_runner build
```

4. **Use mock**:
```dart
final mockRepository = MockJobRepository();
when(mockRepository.getJobs()).thenAnswer((_) async => []);
```

## Test Structure

### AAA Pattern

Always use Arrange-Act-Assert pattern:

```dart
test('description', () async {
  // Arrange - Set up test data and mocks
  final mockData = createMockData();
  when(mock.method()).thenReturn(mockData);

  // Act - Execute the code under test
  final result = await service.method();

  // Assert - Verify the results
  expect(result, equals(expected));
  verify(mock.method()).called(1);
});
```

## Best Practices

### 1. Test Naming

Use descriptive test names:

```dart
// Good
test('searchJobs returns empty list when no results found', () {});

// Bad
test('search test', () {});
```

### 2. Test Independence

Each test should be independent:

```dart
setUp(() {
  // Initialize fresh instances for each test
  service = JobService();
});

tearDown(() {
  // Clean up after each test
  service.dispose();
});
```

### 3. Test Coverage

Aim for high coverage but focus on critical paths:

- Business logic: 90%+
- Services: 80%+
- Repositories: 80%+
- Widgets: 70%+
- UI screens: 50%+

### 4. Mock External Dependencies

Always mock external dependencies:

```dart
// Mock API client
final mockClient = MockApiClient();
when(mockClient.get(any)).thenAnswer((_) async => mockResponse);

// Mock storage
final mockStorage = MockSecureStorage();
when(mockStorage.read(key: any)).thenAnswer((_) async => 'token');
```

### 5. Test Edge Cases

Test both happy path and edge cases:

```dart
group('JobService.searchJobs', () {
  test('returns jobs when query is valid', () {});
  test('returns empty list when query is empty', () {});
  test('throws exception when query is too short', () {});
  test('handles network errors gracefully', () {});
});
```

## Testing Providers

### Riverpod Testing

```dart
test('jobsProvider returns list of jobs', () async {
  final container = ProviderContainer(
    overrides: [
      jobRepositoryProvider.overrideWithValue(mockRepository),
    ],
  );

  final jobs = await container.read(jobsProvider.future);
  
  expect(jobs, isNotEmpty);
});
```

## Testing Async Code

### Future Tests

```dart
test('async operation completes', () async {
  final result = await service.asyncMethod();
  expect(result, isNotNull);
});
```

### Stream Tests

```dart
test('stream emits expected values', () async {
  final stream = service.dataStream();
  
  await expectLater(
    stream,
    emitsInOrder([
      isA<LoadingState>(),
      isA<DataState>(),
      emitsDone,
    ]),
  );
});
```

## Golden Tests

Test widget appearance:

```dart
testWidgets('JobCard matches golden', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: JobCard(job: mockJob),
    ),
  );

  await expectLater(
    find.byType(JobCard),
    matchesGoldenFile('goldens/job_card.png'),
  );
});
```

## Performance Tests

```dart
test('search completes within acceptable time', () async {
  final stopwatch = Stopwatch()..start();
  
  await service.searchJobs('developer');
  
  stopwatch.stop();
  expect(stopwatch.elapsedMilliseconds, lessThan(1000));
});
```

## Continuous Integration

### GitHub Actions Example

```yaml
name: Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test --coverage
      - uses: codecov/codecov-action@v2
```

## Debugging Tests

### Print Debug Info

```dart
test('debug test', () {
  debugPrint('Current state: $state');
  // Test code
});
```

### Run Single Test

```bash
flutter test test/file_test.dart --name "test name"
```

## Common Issues

### 1. Async Timeout

```dart
test('long operation', () async {
  // Increase timeout
}, timeout: Timeout(Duration(seconds: 30)));
```

### 2. Widget Not Found

```dart
await tester.pumpAndSettle(); // Wait for animations
await tester.pump(Duration(seconds: 1)); // Wait specific time
```

### 3. Mock Not Called

```dart
// Verify mock was called
verify(mock.method()).called(1);
verifyNever(mock.otherMethod());
```

## Resources

- [Flutter Testing Documentation](https://flutter.dev/docs/testing)
- [Mockito Documentation](https://pub.dev/packages/mockito)
- [Integration Testing](https://flutter.dev/docs/testing/integration-tests)
