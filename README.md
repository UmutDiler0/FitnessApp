# 💪 FitnessApp

A modern and comprehensive Flutter fitness application featuring Firebase Authentication for secure user management, multi-language support, and responsive design.

## ✨ Features

- 🔐 **Firebase Authentication** - Secure user registration and login system
- 🌍 **Multi-Language Support** - Turkish and English language options
- 📱 **Responsive Design** - Adaptive UI for all screen sizes
- 🏋️ **Workout Management** - Detailed workout plans and tracking
- 👤 **Profile Management** - User information and settings
- 🎨 **Modern UI/UX** - Elegant interface with Material Design 3
- 🔄 **State Management** - Efficient state handling with Provider
- 📊 **Workout Statistics** - Track calories, duration, and progress

## 🛠️ Tech Stack & Architecture

### Architecture Pattern
This project follows a **Clean Architecture** approach with clear separation of concerns:

- **Presentation Layer** (`/screens`) - UI components and user interactions
- **Business Logic Layer** (`/services`) - Application logic and data processing
- **Data Layer** (`/models`) - Data structures and entities
- **Utilities** (`/utils`) - Helper functions and validators

### State Management
- **Provider Pattern** - Reactive state management for locale changes and app-wide state
- **StatefulWidget** - Local state management for screen-specific data

### Design Patterns Used
- **Singleton Pattern** - For services (AuthService)
- **Factory Pattern** - For creating model instances
- **Provider Pattern** - For dependency injection and state management
- **Repository Pattern** - For data access abstraction

## 📦 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  cupertino_icons: ^1.0.8        # iOS-style icons
  
  # Firebase
  firebase_core: ^3.6.0          # Firebase SDK core
  firebase_auth: ^5.3.1          # Authentication
  cloud_firestore: ^5.4.4        # Cloud database
  
  # State Management & Storage
  provider: ^6.1.1               # State management
  shared_preferences: ^2.2.2     # Local storage
```

### Dev Dependencies
```yaml
dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^5.0.0          # Linting rules
```

### Package Purposes

| Package | Purpose | Usage |
|---------|---------|-------|
| `firebase_core` | Firebase initialization | Core Firebase functionality |
| `firebase_auth` | User authentication | Email/password authentication, user sessions |
| `cloud_firestore` | NoSQL database | Store user data, workout plans, progress |
| `provider` | State management | Manage app state, locale changes |
| `shared_preferences` | Local storage | Save user preferences, language settings |
| `cupertino_icons` | Icons | iOS-style icons |

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (3.6.1 or higher)
- **Dart SDK** (3.0 or higher)
- **Firebase Account** and project setup
- **IDE**: Android Studio, VS Code, or IntelliJ IDEA

### Installation Steps

1. **Clone the repository:**
```bash
git clone https://github.com/UmutDiler0/FitnessApp.git
cd FitnessApp
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Firebase Configuration:**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Add Android/iOS apps to your Firebase project
   - Download `google-services.json` (Android) and place it in `android/app/`
   - Download `GoogleService-Info.plist` (iOS) and place it in `ios/Runner/`
   - Ensure `lib/firebase_options.dart` is properly configured

4. **Enable Firebase Services:**
   - Enable **Authentication** (Email/Password method)
   - Create a **Cloud Firestore** database
   - Set up Firestore security rules

5. **Run the application:**
```bash
flutter run
```

## 📱 App Screens

### Authentication Flow
- **Splash Screen** - App initialization and loading
- **Login Screen** - User authentication
- **Register Screen** - New user registration
- **Forgot Password Screen** - Password reset functionality

### Main Features
- **Main Navigation Screen** - Bottom navigation with 3 tabs
- **Home Screen** - Workout categories and quick actions
- **Workout Overview Screen** - List of available workouts
- **Workout Detail Screen** - Detailed workout information and exercises
- **Profile Screen** - User profile, settings, and language preferences

## 🏗️ Project Structure

```
lib/
├── main.dart                          # Application entry point
├── firebase_options.dart              # Firebase configuration
│
├── l10n/                              # Localization
│   ├── app_localizations.dart         # Translation texts
│   └── locale_provider.dart           # Language state management
│
├── models/                            # Data Models
│   └── workout_data.dart              # Workout data structure
│
├── screens/                           # UI Screens
│   ├── splash_screen.dart             # Initial loading screen
│   ├── login_screen.dart              # Login UI
│   ├── register_screen.dart           # Registration UI
│   ├── forgot_password_screen.dart    # Password reset UI
│   ├── main_navigation_screen.dart    # Bottom navigation
│   ├── home_screen.dart               # Home page
│   ├── workout_overview_screen.dart   # Workout list
│   ├── workout_detail_screen.dart     # Workout details
│   └── profile_screen.dart            # User profile & settings
│
├── services/                          # Business Logic
│   └── auth_service.dart              # Authentication logic
│
├── theme/                             # Theming
│   └── app_theme.dart                 # App theme configuration
│
└── utils/                             # Utilities
    ├── validators.dart                # Input validation
    ├── responsive.dart                # Responsive helpers
    └── localization_helper.dart       # Localization utilities
```

## 🔧 Configuration

### Firebase Setup

1. Create a new project at [Firebase Console](https://console.firebase.google.com/)
2. Register your Android and iOS apps
3. Enable **Email/Password Authentication**
4. Create a **Cloud Firestore** database
5. Add configuration files to the project

### Localization

The app supports **Turkish** and **English** by default. To add a new language:
1. Edit `lib/l10n/app_localizations.dart`
2. Add translations for the new language
3. Update the `supportedLocales` list in `main.dart`

### Theme Customization

Modify `lib/theme/app_theme.dart` to customize:
- Primary and secondary colors
- Typography
- Component themes
- Dark mode support (if implemented)

## 🏛️ Architecture Overview

```
┌─────────────────────────────────────────────┐
│            Presentation Layer               │
│  (Screens, Widgets, UI Components)          │
└─────────────────┬───────────────────────────┘
                  │
                  ↓
┌─────────────────────────────────────────────┐
│         Business Logic Layer                │
│     (Services, State Management)            │
└─────────────────┬───────────────────────────┘
                  │
                  ↓
┌─────────────────────────────────────────────┐
│            Data Layer                       │
│  (Models, Firebase, Local Storage)          │
└─────────────────────────────────────────────┘
```

### Data Flow
1. **User Interaction** → Screen receives input
2. **Service Call** → Screen calls business logic in services
3. **Data Processing** → Service processes data and communicates with Firebase
4. **State Update** → Provider notifies listeners of state changes
5. **UI Update** → Screen rebuilds with new data

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -am 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use meaningful variable and function names
- Write comments for complex logic
- Keep functions small and focused

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Developer

**Umut Diler**
- GitHub: [@UmutDiler0](https://github.com/UmutDiler0)

## 📞 Contact

For questions or suggestions, please open an issue.

---

⭐ If you like this project, please give it a star!
