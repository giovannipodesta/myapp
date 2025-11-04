# Quick Start Guide

Get up and running with this Flutter template in minutes.

## Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK 3.9.2 or higher
- Your favorite IDE (VS Code or Android Studio)
- Git

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/myapp.git
cd myapp
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Environment

Copy the example environment file:

```bash
cp .env.example .env
```

Edit `.env` with your configuration:

```env
API_BASE_URL=http://localhost:9000
API_VERSION=v1
DEBUG_MODE=true
```

### 4. Run the App

```bash
# Run on default device
flutter run

# Run on specific device
flutter devices
flutter run -d <device-id>

# Run in release mode
flutter run --release
```

## Project Structure

```
lib/
├── config/         # App and API configuration
├── constants/      # Global constants
├── core/          # Core functionality (errors, etc.)
├── models/        # Data models
├── providers/     # Riverpod providers
├── repositories/  # Data access layer
├── screens/       # UI screens
├── services/      # Business logic
├── theme/         # App theme
├── utils/         # Utilities
├── widgets/       # Reusable widgets
└── main.dart      # Entry point
```

## Common Tasks

### Add a New Screen

1. Create screen file in `lib/screens/`:

```dart
// lib/screens/my_screen.dart
import 'package:flutter/material.dart';

class MyScreen extends StatelessWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Screen')),
      body: const Center(child: Text('Hello World')),
    );
  }
}
```

2. Add route in your router configuration

### Add a New Provider

```dart
// lib/providers/my_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

final myProvider = Provider<MyService>((ref) {
  return MyService();
});
```

### Add a New Model

```dart
// lib/models/my_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_model.freezed.dart';
part 'my_model.g.dart';

@freezed
class MyModel with _$MyModel {
  const factory MyModel({
    required String id,
    required String name,
  }) = _MyModel;
  
  factory MyModel.fromJson(Map<String, dynamic> json) => 
      _$MyModelFromJson(json);
}
```

Generate code:

```bash
flutter pub run build_runner build
```

### Add API Endpoint

1. Add endpoint in `lib/config/api_config.dart`:

```dart
static String get myEndpoint => '$apiUrl/my-endpoint';
```

2. Create repository method:

```dart
Future<MyModel> getMyData() async {
  final response = await apiClient.get(ApiConfig.myEndpoint);
  return MyModel.fromJson(response.data);
}
```

## Testing

### Run Tests

```bash
# All tests
flutter test

# Specific test
flutter test test/my_test.dart

# With coverage
flutter test --coverage
```

### Write a Test

```dart
// test/my_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('my test', () {
    expect(1 + 1, equals(2));
  });
}
```

## Building

### Android

```bash
# APK
flutter build apk --release

# App Bundle
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

## Troubleshooting

### Common Issues

**Problem**: Dependencies not installing

```bash
flutter clean
flutter pub get
```

**Problem**: Build errors after pulling changes

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

**Problem**: Hot reload not working

- Restart the app
- Check for syntax errors
- Try `flutter run` again

### Getting Help

- Check [Documentation](docs/)
- Open an [Issue](https://github.com/your-username/myapp/issues)
- Read [Contributing Guide](docs/CONTRIBUTING.md)

## Next Steps

1. Read the [Architecture Guide](docs/ARCHITECTURE.md)
2. Check the [API Guide](docs/API_GUIDE.md)
3. Review [Testing Guide](docs/TESTING_GUIDE.md)
4. Start building your features!

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design](https://material.io/design)

Happy coding! 🚀
