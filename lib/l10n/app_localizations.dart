class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Splash Screen
      'app_name': 'FitnessApp',
      'splash_tagline': 'Your Fitness Journey Starts Here',

      // Login Screen
      'welcome_back': 'Welcome Back!',
      'login_subtitle': 'Login to continue your fitness journey',
      'email': 'Email',
      'password': 'Password',
      'remember_me': 'Remember Me',
      'forgot_password': 'Forgot Password?',
      'login': 'Login',
      'no_account': "Don't have an account? ",
      'register': 'Register',

      // Register Screen
      'create_account': 'Create Account',
      'register_subtitle': 'Start your fitness journey today',
      'confirm_password': 'Confirm Password',
      'password_weak': 'Weak',
      'password_medium': 'Medium',
      'password_strong': 'Strong',
      'already_have_account': 'Already have an account? ',
      'registration_success': 'Registration successful! (UI Only)',

      // Forgot Password Screen
      'forgot_password_title': 'Forgot Password?',
      'forgot_password_subtitle': 'Enter your email to reset your password',
      'reset_password': 'Reset Password',
      'check_email': 'Check your email!',
      'reset_link_sent': 'We\'ve sent a password reset link to',
      'remember_password': 'Remember your password? ',
      'password_reset_success': 'Password reset link sent! (UI Only)',

      // Home Screen
      'home': 'Home',
      'level_athlete': 'Level {level} Athlete',
      'streak': 'Streak',
      'days': 'days',
      'total': 'Total',
      'weekly_progress': 'Weekly Progress',
      'workouts': 'workouts',
      'of_weekly_goal': 'of weekly goal',
      'ready_for_workout': 'Ready for Today\'s Workout?',
      'workout_message':
          'You haven\'t completed a workout today. Let\'s keep that streak going!',
      'start_workout': 'Start a Workout',
      'workout_complete': 'Workout Complete!',
      'workout_complete_message':
          'Great job! You\'ve completed today\'s workout.',
      'your_stats': 'Your Stats',
      'this_week': 'This Week',
      'level': 'Level',

      // Workout Screen
      'workout': 'Workout',
      'workouts_title': 'Workouts',
      'choose_workout': 'Choose your workout program',
      'workout_available': 'workout available',
      'workouts_available': 'workouts available',
      'exercises': 'Exercises',
      'sets_reps': '{sets} sets × {reps} reps',
      'min': 'min',
      'exercises_count': '{count} exercises',
      'no_workouts': 'No workouts available',

      // Body Regions
      'chest': 'Chest',
      'back': 'Back',
      'legs': 'Legs',
      'arms': 'Arms',
      'core': 'Core',

      // Difficulty Levels
      'beginner': 'Beginner',
      'intermediate': 'Intermediate',
      'advanced': 'Advanced',

      // Profile Screen
      'profile': 'Profile',
      'user_information': 'User Information',
      'full_name': 'Full Name',
      'age': 'Age',
      'years': 'years',
      'fitness_level': 'Fitness Level',
      'account_settings': 'Account Settings',
      'change_password': 'Change Password',
      'notifications': 'Notifications',
      'privacy_security': 'Privacy & Security',
      'logout': 'Logout',
      'logout_confirmation': 'Are you sure you want to logout?',
      'cancel': 'Cancel',
      'coming_soon': 'Coming Soon',
      'feature_coming_soon':
          'This feature will be available soon with backend integration.',
      'ok': 'OK',

      // Validation Messages
      'email_required': 'Email is required',
      'email_must_end_gmail': 'Email must end with @gmail.com',
      'invalid_email': 'Invalid email format',
      'password_required': 'Password is required',
      'password_min_length': 'Password must be at least 8 characters',
      'password_need_uppercase':
          'Password must contain at least one uppercase letter',
      'password_need_lowercase':
          'Password must contain at least one lowercase letter',
      'password_need_number': 'Password must contain at least one number',
      'confirm_password_required': 'Please confirm your password',
      'passwords_not_match': 'Passwords do not match',

      // Settings
      'language': 'Language',
      'english': 'English',
      'turkish': 'Turkish',
    },
    'tr': {
      // Splash Screen
      'app_name': 'FitnessApp',
      'splash_tagline': 'Fitness Yolculuğunuz Burada Başlıyor',

      // Login Screen
      'welcome_back': 'Tekrar Hoş Geldiniz!',
      'login_subtitle': 'Fitness yolculuğunuza devam etmek için giriş yapın',
      'email': 'E-posta',
      'password': 'Şifre',
      'remember_me': 'Beni Hatırla',
      'forgot_password': 'Şifremi Unuttum?',
      'login': 'Giriş Yap',
      'no_account': 'Hesabınız yok mu? ',
      'register': 'Kayıt Ol',

      // Register Screen
      'create_account': 'Hesap Oluştur',
      'register_subtitle': 'Fitness yolculuğunuza bugün başlayın',
      'confirm_password': 'Şifre Tekrar',
      'password_weak': 'Zayıf',
      'password_medium': 'Orta',
      'password_strong': 'Güçlü',
      'already_have_account': 'Zaten hesabınız var mı? ',
      'registration_success': 'Kayıt başarılı! (Sadece UI)',

      // Forgot Password Screen
      'forgot_password_title': 'Şifremi Unuttum?',
      'forgot_password_subtitle': 'Şifrenizi sıfırlamak için e-postanızı girin',
      'reset_password': 'Şifreyi Sıfırla',
      'check_email': 'E-postanızı kontrol edin!',
      'reset_link_sent': 'Şifre sıfırlama bağlantısı gönderildi:',
      'remember_password': 'Şifrenizi hatırlıyor musunuz? ',
      'password_reset_success':
          'Şifre sıfırlama bağlantısı gönderildi! (Sadece UI)',

      // Home Screen
      'home': 'Ana Sayfa',
      'level_athlete': 'Seviye {level} Sporcu',
      'streak': 'Seri',
      'days': 'gün',
      'total': 'Toplam',
      'weekly_progress': 'Haftalık İlerleme',
      'workouts': 'antrenman',
      'of_weekly_goal': 'haftalık hedefin',
      'ready_for_workout': 'Bugünün Antrenmanına Hazır mısın?',
      'workout_message':
          'Bugün bir antrenman tamamlamadınız. Hadi bu seriyi devam ettirelim!',
      'start_workout': 'Antrenman Başlat',
      'workout_complete': 'Antrenman Tamamlandı!',
      'workout_complete_message':
          'Harika iş! Bugünün antrenmanını tamamladınız.',
      'your_stats': 'İstatistikleriniz',
      'this_week': 'Bu Hafta',
      'level': 'Seviye',

      // Workout Screen
      'workout': 'Antrenman',
      'workouts_title': 'Antrenmanlar',
      'choose_workout': 'Antrenman programınızı seçin',
      'workout_available': 'antrenman mevcut',
      'workouts_available': 'antrenman mevcut',
      'exercises': 'Egzersizler',
      'sets_reps': '{sets} set × {reps} tekrar',
      'min': 'dk',
      'exercises_count': '{count} egzersiz',
      'no_workouts': 'Antrenman bulunamadı',

      // Body Regions
      'chest': 'Göğüs',
      'back': 'Sırt',
      'legs': 'Bacaklar',
      'arms': 'Kollar',
      'core': 'Karın',

      // Difficulty Levels
      'beginner': 'Başlangıç',
      'intermediate': 'Orta',
      'advanced': 'İleri',

      // Profile Screen
      'profile': 'Profil',
      'user_information': 'Kullanıcı Bilgileri',
      'full_name': 'Ad Soyad',
      'age': 'Yaş',
      'years': 'yaş',
      'fitness_level': 'Fitness Seviyesi',
      'account_settings': 'Hesap Ayarları',
      'change_password': 'Şifre Değiştir',
      'notifications': 'Bildirimler',
      'privacy_security': 'Gizlilik ve Güvenlik',
      'logout': 'Çıkış Yap',
      'logout_confirmation': 'Çıkış yapmak istediğinizden emin misiniz?',
      'cancel': 'İptal',
      'coming_soon': 'Yakında',
      'feature_coming_soon':
          'Bu özellik yakında backend entegrasyonu ile kullanıma sunulacak.',
      'ok': 'Tamam',

      // Validation Messages
      'email_required': 'E-posta gereklidir',
      'email_must_end_gmail': 'E-posta @gmail.com ile bitmelidir',
      'invalid_email': 'Geçersiz e-posta formatı',
      'password_required': 'Şifre gereklidir',
      'password_min_length': 'Şifre en az 8 karakter olmalıdır',
      'password_need_uppercase': 'Şifre en az bir büyük harf içermelidir',
      'password_need_lowercase': 'Şifre en az bir küçük harf içermelidir',
      'password_need_number': 'Şifre en az bir rakam içermelidir',
      'confirm_password_required': 'Lütfen şifrenizi onaylayın',
      'passwords_not_match': 'Şifreler eşleşmiyor',

      // Settings
      'language': 'Dil',
      'english': 'İngilizce',
      'turkish': 'Türkçe',
    },
  };

  String translate(String key, {Map<String, String>? params}) {
    String translation = _localizedValues[languageCode]?[key] ?? key;

    // Replace parameters in translation
    if (params != null) {
      params.forEach((key, value) {
        translation = translation.replaceAll('{$key}', value);
      });
    }

    return translation;
  }

  // Shorthand method
  String t(String key, {Map<String, String>? params}) =>
      translate(key, params: params);
}
