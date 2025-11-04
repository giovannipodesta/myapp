# Theme Guide

This guide explains how to use and customize the application theme.

## Overview

The app uses Material 3 design with support for both light and dark themes. The theme is configured in `lib/theme/app_theme.dart`.

## Color Palette

### Primary Colors
- **Primary**: `#6200EE` - Main brand color
- **Primary Variant**: `#3700B3` - Darker shade
- **Secondary**: `#03DAC6` - Accent color
- **Secondary Variant**: `#018786` - Darker accent

### Background Colors
- **Light Background**: `#FFFFFF`
- **Dark Background**: `#121212`
- **Light Surface**: `#FFFFFF`
- **Dark Surface**: `#1E1E1E`

### Semantic Colors
- **Error**: `#B00020`
- **Success**: `#4CAF50`
- **Warning**: `#FF9800`
- **Info**: `#2196F3`

## Using the Theme

### Accessing Theme Colors

```dart
// Get current theme colors
final primaryColor = Theme.of(context).colorScheme.primary;
final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
final textColor = Theme.of(context).textTheme.bodyLarge?.color;
```

### Using Predefined Colors

```dart
import 'package:myapp/theme/app_theme.dart';

Container(
  color: AppTheme.primaryColor,
  child: Text(
    'Hello',
    style: TextStyle(color: AppTheme.textPrimaryLight),
  ),
)
```

## Text Styles

### Predefined Text Styles

```dart
import 'package:myapp/theme/app_theme.dart';

// Headings
Text('Heading 1', style: AppTheme.heading1);
Text('Heading 2', style: AppTheme.heading2);
Text('Heading 3', style: AppTheme.heading3);

// Body text
Text('Body Large', style: AppTheme.bodyLarge);
Text('Body Medium', style: AppTheme.bodyMedium);
Text('Body Small', style: AppTheme.bodySmall);

// Other
Text('Caption', style: AppTheme.caption);
Text('Button', style: AppTheme.button);
```

### Using Theme Text Styles

```dart
Text(
  'Hello World',
  style: Theme.of(context).textTheme.headlineMedium,
);
```

## Spacing

Use predefined spacing constants for consistency:

```dart
import 'package:myapp/theme/app_theme.dart';

// Padding
Padding(
  padding: EdgeInsets.all(AppTheme.spacingM),
  child: Text('Content'),
);

// Spacing between widgets
Column(
  children: [
    Text('Item 1'),
    SizedBox(height: AppTheme.spacingM),
    Text('Item 2'),
  ],
);
```

### Available Spacing
- `spacingXS`: 4px
- `spacingS`: 8px
- `spacingM`: 16px
- `spacingL`: 24px
- `spacingXL`: 32px
- `spacingXXL`: 48px

## Border Radius

```dart
import 'package:myapp/theme/app_theme.dart';

Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(AppTheme.radiusM),
  ),
);
```

### Available Radius
- `radiusS`: 4px
- `radiusM`: 8px
- `radiusL`: 12px
- `radiusXL`: 16px
- `radiusRound`: 999px (fully rounded)

## Elevation

```dart
Card(
  elevation: AppTheme.elevationM,
  child: Text('Content'),
);
```

### Available Elevation
- `elevationS`: 2
- `elevationM`: 4
- `elevationL`: 8
- `elevationXL`: 16

## Buttons

### Elevated Button

```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Click Me'),
);
```

### Text Button

```dart
TextButton(
  onPressed: () {},
  child: Text('Click Me'),
);
```

### Outlined Button

```dart
OutlinedButton(
  onPressed: () {},
  child: Text('Click Me'),
);
```

## Input Fields

```dart
TextField(
  decoration: InputDecoration(
    labelText: 'Email',
    hintText: 'Enter your email',
    prefixIcon: Icon(Icons.email),
  ),
);
```

## Cards

```dart
Card(
  child: Padding(
    padding: EdgeInsets.all(AppTheme.spacingM),
    child: Text('Card Content'),
  ),
);
```

## Theme Mode

### System Theme

The app follows system theme by default:

```dart
MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.system, // Follows system setting
);
```

### Force Light/Dark Theme

```dart
MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.light, // Always light
  // or
  themeMode: ThemeMode.dark, // Always dark
);
```

### Dynamic Theme Switching

Create a provider for theme mode:

```dart
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

// In your app
class MyApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
    );
  }
}

// Toggle theme
ElevatedButton(
  onPressed: () {
    final current = ref.read(themeModeProvider);
    ref.read(themeModeProvider.notifier).state = 
      current == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  },
  child: Text('Toggle Theme'),
);
```

## Customization

### Changing Primary Color

Edit `lib/theme/app_theme.dart`:

```dart
static const Color primaryColor = Color(0xFFYOUR_COLOR);
```

### Adding Custom Colors

```dart
class AppTheme {
  // Add your custom colors
  static const Color customColor1 = Color(0xFF123456);
  static const Color customColor2 = Color(0xFF789ABC);
}
```

### Custom Text Styles

```dart
class AppTheme {
  static const TextStyle customStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );
}
```

### Custom Fonts

1. Add fonts to `pubspec.yaml`:

```yaml
flutter:
  fonts:
    - family: CustomFont
      fonts:
        - asset: fonts/CustomFont-Regular.ttf
        - asset: fonts/CustomFont-Bold.ttf
          weight: 700
```

2. Use in theme:

```dart
static ThemeData get lightTheme {
  return ThemeData(
    fontFamily: 'CustomFont',
    // ... rest of theme
  );
}
```

## Best Practices

1. **Always use theme colors** instead of hardcoded colors
2. **Use predefined spacing** for consistency
3. **Use semantic colors** (error, success, warning) appropriately
4. **Test both light and dark themes**
5. **Use Material 3 components** when available
6. **Keep custom colors in AppTheme class**
7. **Document any theme changes**

## Examples

### Themed Container

```dart
Container(
  padding: EdgeInsets.all(AppTheme.spacingM),
  decoration: BoxDecoration(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(AppTheme.radiusM),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: AppTheme.elevationM,
        offset: Offset(0, 2),
      ),
    ],
  ),
  child: Text(
    'Themed Content',
    style: Theme.of(context).textTheme.bodyLarge,
  ),
);
```

### Themed List Item

```dart
ListTile(
  leading: Icon(
    Icons.star,
    color: Theme.of(context).colorScheme.primary,
  ),
  title: Text(
    'Item Title',
    style: AppTheme.bodyLarge,
  ),
  subtitle: Text(
    'Item Subtitle',
    style: AppTheme.caption,
  ),
  trailing: Icon(Icons.chevron_right),
);
```

## Resources

- [Material Design 3](https://m3.material.io/)
- [Flutter Theming](https://docs.flutter.dev/cookbook/design/themes)
- [Color Tool](https://material.io/resources/color/)
