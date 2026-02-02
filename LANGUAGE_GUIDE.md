# Multi-Language Support (TR-EN)

## Overview
The FitnessApp now supports **Turkish (TR)** and **English (EN)** languages. The language can be switched dynamically from the Profile screen.

## Features
- ✅ Real-time language switching
- ✅ Persistent language preference (stored with SharedPreferences)
- ✅ Complete translations for all screens:
  - Splash Screen
  - Authentication Screens (Login, Register, Forgot Password)
  - Home Dashboard
  - Workout Screens
  - Profile Screen
- ✅ Localized validation messages

## How to Use

### Switching Language
1. Navigate to the **Profile** screen
2. Tap on the **Language** option (shows current language: EN or TR)
3. Language toggles between English and Turkish
4. The app updates immediately
5. Language preference is saved automatically

### For Developers

#### Adding New Translations
1. Open `lib/l10n/app_localizations.dart`
2. Add your key-value pair to both `'en'` and `'tr'` maps
3. Use the key in your UI: `context.l10n.t('your_key')`

Example:
```dart
// In app_localizations.dart
'en': {
  'your_new_key': 'English Translation',
},
'tr': {
  'your_new_key': 'Türkçe Çeviri',
}

// In your widget
Text(context.l10n.t('your_new_key'))
```

#### Using Translation Helper
Import the localization helper:
```dart
import '../utils/localization_helper.dart';
```

Then use:
- `context.l10n.t('key')` - Get translation
- `context.localeProvider` - Access LocaleProvider
- `context.localeProvider.locale` - Get current locale
- `context.localeProvider.toggleLanguage()` - Switch language

#### Validator Localization
Validators now accept `AppLocalizations` parameter:
```dart
final result = Validators.validateEmail(email, context.l10n);
```

## Supported Languages
- 🇬🇧 **English** (en) - Default
- 🇹🇷 **Turkish** (tr)

## Architecture
- **LocaleProvider**: Manages locale state using ChangeNotifier
- **AppLocalizations**: Contains all translation strings
- **SharedPreferences**: Persists user's language choice
- **Context Extension**: Provides easy access to translations

## Files Modified
- `lib/l10n/app_localizations.dart` - Translation dictionary
- `lib/l10n/locale_provider.dart` - State management
- `lib/utils/localization_helper.dart` - Helper extension
- `lib/main.dart` - Provider setup
- All screen files - Updated with localized strings
- `lib/utils/validators.dart` - Localized error messages
