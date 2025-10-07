# Flutter Template

A comprehensive Flutter template project with standardized architecture, theming, internationalization, and responsive design patterns.

## Features

### 🎨 **Design System**
- **Standardized Color Scheme**: Consistent color palette with primary, secondary, accent, and status colors
- **Typography System**: Hierarchical text styles with Nunito and Poppins fonts
- **Responsive Design**: Adaptive layouts that work across mobile, tablet, and desktop
- **Theme Support**: Light and dark theme configurations

### 🌍 **Internationalization (i18n)**
- **Multi-language Support**: English, French, and Arabic
- **RTL Support**: Proper right-to-left layout for Arabic
- **Language Switcher**: Easy language switching with persistent selection
- **Localized Strings**: Complete localization setup with ARB files

### 🏗️ **Architecture**
- **Riverpod State Management**: Modern, type-safe state management
- **Provider Pattern**: Clean separation of concerns
- **Responsive Utilities**: Helper functions for responsive design
- **Modular Structure**: Well-organized folder structure

### 🔐 **Authentication**
- **Auth Provider**: Complete authentication state management
- **Persistent Login**: Token-based authentication with SharedPreferences
- **Login/Logout Flow**: Secure authentication flow with error handling

### 🧩 **Reusable Components**
- **Responsive Cards**: Adaptive card components
- **Language Switcher**: Dropdown and dialog variants
- **Loading Overlay**: Consistent loading states
- **Error Handling**: Standardized error display

## Project Structure

```
lib/
├── core/
│   ├── theme/
│   │   ├── app_colors.dart      # Color palette
│   │   ├── app_text_styles.dart # Typography system
│   │   └── app_theme.dart       # Theme configuration
│   └── utils/
│       └── responsive_utils.dart # Responsive helper functions
├── l10n/
│   ├── app_en.arb              # English translations
│   ├── app_fr.arb              # French translations
│   └── app_ar.arb              # Arabic translations
├── providers/
│   ├── auth_provider.dart       # Authentication state
│   ├── language_provider.dart   # Language management
│   └── shared_preferences_provider.dart
├── screens/
│   ├── home_screen.dart        # Main home screen
│   └── login_screen.dart       # Authentication screen
├── widgets/
│   ├── language_switcher.dart  # Language selection widget
│   ├── loading_overlay.dart    # Loading state overlay
│   └── responsive_card.dart    # Responsive card component
└── main.dart                   # App entry point
```

## Getting Started

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code

### Installation

1. **Clone or copy this template**
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Generate localization files**:
   ```bash
   flutter gen-l10n
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

## Customization

### 🎨 **Colors**
Edit `lib/core/theme/app_colors.dart` to customize the color scheme:
```dart
static const Color primary = Color(0xFF088eee);
static const Color primaryLight = Color(0xFFdff1ff);
// Add your brand colors here
```

### 📝 **Typography**
Modify `lib/core/theme/app_text_styles.dart` for custom text styles:
```dart
static const TextStyle headline1 = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.w800,
  fontFamily: 'YourFont',
);
```

### 🌍 **Languages**
Add new languages by:
1. Creating new ARB files in `lib/l10n/`
2. Adding the locale to `supportedLocales` in `main.dart`
3. Updating the language switcher widget

### 📱 **Responsive Breakpoints**
Adjust responsive breakpoints in `lib/core/utils/responsive_utils.dart`:
```dart
static bool isMobile(BuildContext context) {
  return MediaQuery.of(context).size.width < 600; // Customize breakpoint
}
```

## Key Components

### Authentication
The template includes a complete authentication system:
- Login screen with form validation
- Persistent authentication state
- Secure token storage
- Automatic navigation based on auth state

### Responsive Design
Built-in responsive utilities:
- `ResponsiveUtils.isMobile()` - Device type detection
- `ResponsiveUtils.getResponsivePadding()` - Adaptive padding
- `ResponsiveUtils.getResponsiveHeight()` - Proportional sizing

### State Management
Uses Riverpod for:
- Authentication state
- Language preferences
- Shared preferences access
- Provider dependency injection

## Best Practices Included

- ✅ **Consistent Naming**: Clear, descriptive naming conventions
- ✅ **Error Handling**: Proper error states and user feedback
- ✅ **Loading States**: Consistent loading indicators
- ✅ **Form Validation**: Input validation with localized messages
- ✅ **Accessibility**: Semantic widgets and proper contrast ratios
- ✅ **Performance**: Efficient widget rebuilds with Riverpod
- ✅ **Code Organization**: Clean architecture with separation of concerns

## Dependencies

### Core Dependencies
- `flutter_riverpod` - State management
- `shared_preferences` - Local storage
- `flutter_localizations` - Internationalization
- `intl` - Date/number formatting

### Development Dependencies
- `flutter_lints` - Code analysis
- `build_runner` - Code generation

## License

This template is free to use for any project. No attribution required.

## Contributing

Feel free to submit issues and enhancement requests!

---

**Happy coding! 🚀**
