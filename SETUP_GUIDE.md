# Flutter Template Setup Guide

This guide will help you quickly set up and customize your new Flutter project using this template.

## 🚀 Quick Start

### 1. Project Setup
```bash
# Navigate to your project directory
cd your_project_name

# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

### 2. Rename Your Project
1. Update `pubspec.yaml`:
   ```yaml
   name: your_project_name
   description: "Your project description"
   ```

2. Update app title in localization files:
   - `lib/l10n/app_en.arb`: Change "appTitle"
   - `lib/l10n/app_fr.arb`: Change "appTitle"  
   - `lib/l10n/app_ar.arb`: Change "appTitle"

3. Update native app names:
   - **Android**: `android/app/src/main/AndroidManifest.xml`
   - **iOS**: `ios/Runner/Info.plist`

## 🎨 Customization Checklist

### Colors & Branding
- [ ] Update primary colors in `lib/core/theme/app_colors.dart`
- [ ] Replace app icon in `assets/icons/`
- [ ] Add your logo/images to `assets/images/`
- [ ] Customize theme in `lib/core/theme/app_theme.dart`

### Fonts
- [ ] Add custom fonts to `assets/fonts/`
- [ ] Update font references in `pubspec.yaml`
- [ ] Update font family in `lib/core/theme/app_text_styles.dart`

### Content
- [ ] Update welcome message and feature descriptions
- [ ] Add your app-specific screens
- [ ] Customize navigation structure
- [ ] Update localization strings for your content

### Features
- [ ] Implement actual authentication logic in `auth_provider.dart`
- [ ] Add your API endpoints and services
- [ ] Implement your business logic
- [ ] Add app-specific providers

## 📱 Adding New Screens

### 1. Create Screen File
```dart
// lib/screens/new_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NewScreen extends ConsumerWidget {
  const NewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('New Screen')),
      body: Center(
        child: Text('Your content here'),
      ),
    );
  }
}
```

### 2. Add Route
Update `main.dart`:
```dart
routes: {
  '/home': (context) => const HomeScreen(),
  '/login': (context) => const LoginScreen(),
  '/new-screen': (context) => const NewScreen(), // Add this
},
```

### 3. Add Navigation
```dart
Navigator.of(context).pushNamed('/new-screen');
```

## 🌍 Adding New Languages

### 1. Create ARB File
Create `lib/l10n/app_[locale].arb`:
```json
{
  "@@locale": "es",
  "appTitle": "Plantilla Flutter",
  "home": "Inicio",
  // ... other translations
}
```

### 2. Update Supported Locales
In `main.dart`:
```dart
supportedLocales: const [
  Locale('en'),
  Locale('fr'),
  Locale('ar'),
  Locale('es'), // Add new locale
],
```

### 3. Update Language Switcher
Add option in `lib/widgets/language_switcher.dart`

## 🔧 Common Customizations

### Authentication
Replace mock authentication in `lib/providers/auth_provider.dart`:
```dart
Future<void> login(String email, String password) async {
  state = state.copyWith(isLoading: true, error: null);
  
  try {
    // Replace with your API call
    final response = await yourAuthService.login(email, password);
    final token = response.token;
    final userId = response.userId;
    
    await _prefs.setString(_tokenKey, token);
    await _prefs.setString(_userIdKey, userId);
    
    state = state.copyWith(
      isAuthenticated: true,
      token: token,
      userId: userId,
      isLoading: false,
    );
  } catch (e) {
    state = state.copyWith(
      isLoading: false,
      error: e.toString(),
    );
  }
}
```

### API Integration
1. Create API service files in `lib/services/`
2. Add network dependencies to `pubspec.yaml`
3. Create data models in `lib/models/`
4. Add API providers in `lib/providers/`

### Database Integration
1. Set up your preferred database (SQLite, Hive, etc.)
2. Create database providers
3. Add data access objects (DAOs)
4. Implement offline-first architecture

## 📦 Recommended Packages

### UI/UX
- `cached_network_image` - Image caching
- `shimmer` - Loading animations
- `lottie` - Animations
- `flutter_svg` - SVG support

### Functionality  
- `permission_handler` - Device permissions
- `url_launcher` - External URLs
- `package_info_plus` - App info
- `device_info_plus` - Device info

### Development
- `flutter_launcher_icons` - App icons
- `flutter_native_splash` - Splash screens
- `very_good_analysis` - Enhanced linting

## 🔍 Testing Setup

### Unit Tests
```dart
// test/providers/auth_provider_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('AuthProvider', () {
    test('should login successfully', () async {
      // Your test implementation
    });
  });
}
```

### Widget Tests
```dart
// test/widgets/language_switcher_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('LanguageSwitcher should display language options', (tester) async {
    // Your widget test implementation
  });
}
```

## 🚀 Deployment

### Android
1. Update `android/app/build.gradle`
2. Generate signing key
3. Configure `android/key.properties`
4. Build release APK: `flutter build apk --release`

### iOS
1. Update `ios/Runner/Info.plist`
2. Configure signing in Xcode
3. Build for iOS: `flutter build ios --release`

### Web
1. Build for web: `flutter build web`
2. Deploy to your hosting service

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Material Design Guidelines](https://material.io/design)
- [Flutter Internationalization](https://docs.flutter.dev/development/accessibility-and-localization/internationalization)

## 🆘 Troubleshooting

### Common Issues

**Localization not working:**
```bash
flutter clean
flutter pub get
flutter gen-l10n
```

**Build errors:**
```bash
flutter clean
flutter pub get
flutter pub deps
```

**Hot reload not working:**
```bash
flutter hot restart
```

---

Need help? Check the README.md or create an issue in your project repository.
