# FitnessApp

A modern fitness-focused mobile app built with Flutter, featuring a beautiful UI/UX with authentication flow.

## Features

### 🎨 Theme Support
- **Light Theme**: Yellow to white gradient background with yellow accent
- **Dark Theme**: Dark yellow shades with muted yellow accent
- Automatic theme switching based on system preferences
- Modern, minimal design with rounded components

### 🔐 Authentication Screens (UI Only)
All authentication screens are UI-only implementations. Backend integration (Firebase) will be added later.

#### 1. Splash Screen
- Animated logo with fade and scale effects
- Smooth transition to login screen
- Placeholder fitness icon

#### 2. Login Screen
- Email input field with real-time validation (1.2s debounce)
- Password input field with visibility toggle
- Remember Me checkbox
- Navigation to Register and Forgot Password screens
- Responsive design with gradient background

#### 3. Register Screen
- Email input field with validation (1.2s debounce)
- Password input field with strength indicator
- Confirm password field with matching validation
- Visual password strength meter (Weak/Medium/Strong)
- Navigation back to Login screen

#### 4. Forgot Password Screen
- Email input field with validation (1.2s debounce)
- Reset password functionality (UI only)
- Success message display
- Navigation back to Login screen

### 🏠 Main Application Screens

#### 5. Home Screen (Dashboard)
- Welcome message with user level
- Current streak and total workouts statistics
- Weekly progress bar showing workout completion
- Conditional CTA: "Start a Workout" button (shows when no workout completed today)
- Quick stats overview
- Smooth animations and gradient background

#### 6. Workout Overview Screen
- Body regions displayed as cards (Chest, Back, Legs, Arms, Core)
- Color-coded regions with custom icons
- Shows number of available programs per region
- Navigation to workout detail screens

#### 7. Workout Detail Screen
- Displays workout programs for selected body region
- Program information: name, description, duration, difficulty
- Complete exercise list with:
  - Exercise name
  - Target muscle group
  - Sets and reps (or duration)
- Clean, scannable layout
- Difficulty badges (Beginner, Intermediate, Advanced)

#### 8. Profile Screen
- User profile picture (placeholder)
- User information section:
  - Full name
  - Email
  - Age
  - Fitness level
- Account settings section:
  - Change password
  - Notifications
  - Privacy & Security
- Logout functionality (returns to login screen)
- All edit features show "Coming Soon" dialog

#### 9. Bottom Navigation
- Three main tabs: Home, Workout, Profile
- Animated tab indicator
- Tab icons expand when active
- Smooth transitions between screens

### ✅ Real-Time Input Validation

#### Email Validation
- Must end with `@gmail.com`
- Proper email format validation
- Instant visual feedback with 1.2 second debounce

#### Password Validation
- Minimum 8 characters
- At least one uppercase letter
- At least one lowercase letter
- At least one number
- Visual strength indicator (weak/medium/strong)
- 1.2 second debounce on validation

### 💪 Workout Data

#### Body Regions
- **Chest**: 2 workout programs
- **Back**: 2 workout programs  
- **Legs**: 1 workout program
- **Arms**: 1 workout program
- **Core**: 1 workout program

#### Sample Workout Programs
Each program includes:
- Program name and description
- Difficulty level (Beginner/Intermediate/Advanced)
- Estimated duration
- List of exercises with target muscles
- Sets and reps for each exercise

Example programs:
- Chest Power (Intermediate, 45 min)
- Back Thickness (Intermediate, 50 min)
- Leg Power (Advanced, 55 min)
- Arm Blast (Intermediate, 40 min)
- Core Strength (Beginner, 30 min)

## Project Structure

```
lib/
├── main.dart                           # App entry point
├── theme/
│   └── app_theme.dart                 # Theme configuration (light & dark)
├── models/
│   └── workout_data.dart              # Data models and dummy data
├── screens/
│   ├── splash_screen.dart             # Animated splash screen
│   ├── login_screen.dart              # Login UI with remember me
│   ├── register_screen.dart           # Registration UI
│   ├── forgot_password_screen.dart    # Password reset UI
│   ├── main_navigation_screen.dart    # Bottom navigation container
│   ├── home_screen.dart               # Dashboard with user stats
│   ├── workout_overview_screen.dart   # Body regions list
│   ├── workout_detail_screen.dart     # Workout programs and exercises
│   └── profile_screen.dart            # User profile and settings
└── utils/
    └── validators.dart                # Input validation logic
```

## Getting Started

### Prerequisites
- Flutter SDK (3.6.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
```bash
cd fitnessapp
```

2. Get dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## Design Guidelines

### Colors
- **Primary Yellow**: `#FFD700`
- **Light Yellow**: `#FFF9C4`
- **Dark Yellow**: `#B8860B`
- **Muted Yellow**: `#9E7E38`

### Components
- Rounded buttons (30px border radius)
- Rounded input fields (20px border radius)
- Clean typography with proper spacing
- Material Design 3 components

### Gradients
- **Light Theme**: Yellow → Light Yellow → White
- **Dark Theme**: Dark Yellow → Dark Gray → Darker Gray

## Validation Rules

### Email
- Format: `example@gmail.com`
- Must end with `@gmail.com`
- No spaces allowed

### Password
- Minimum 8 characters
- At least 1 uppercase letter (A-Z)
- At least 1 lowercase letter (a-z)
- At least 1 number (0-9)
- Special characters increase strength

## Future Development

- [ ] Firebase Authentication integration
- [ ] User profile management
- [ ] Workout tracking
- [ ] Progress analytics
- [ ] Social features
- [ ] Backend API integration

## Notes

This is the initial UI/UX implementation. All authentication flows are visual-only and do not connect to any backend services. Backend integration with Firebase will be implemented in future phases.

## License

This project is private and not licensed for public use.
