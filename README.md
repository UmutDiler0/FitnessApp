# 💪 FitnessApp

Modern ve kapsamlı bir Flutter fitness uygulaması. Firebase Authentication ile güvenli kullanıcı yönetimi, çok dilli destek ve responsive tasarım.

## ✨ Özellikler

- 🔐 **Firebase Authentication** - Güvenli kullanıcı kayıt ve giriş sistemi
- 🌍 **Çok Dilli Destek** - Türkçe ve İngilizce dil seçenekleri
- 📱 **Responsive Tasarım** - Tüm ekran boyutlarına uyumlu arayüz
- 🏋️ **Antrenman Yönetimi** - Detaylı antrenman planları ve takibi
- 👤 **Profil Yönetimi** - Kullanıcı bilgileri ve ayarları
- 🎨 **Modern UI/UX** - Material Design 3 ile şık arayüz
- 🔄 **State Management** - Provider ile etkin durum yönetimi
- 📊 **Antrenman İstatistikleri** - Kalori, süre ve ilerleme takibi

## 🚀 Kurulum

### Gereksinimler

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Firebase hesabı ve proje kurulumu
- Android Studio / VS Code

### Adımlar

1. Projeyi klonlayın:
```bash
git clone https://github.com/UmutDiler0/FitnessApp.git
cd FitnessApp
```

2. Bağımlılıkları yükleyin:
```bash
flutter pub get
```

3. Firebase yapılandırmasını tamamlayın:
   - `android/app/google-services.json` dosyasını ekleyin
   - `lib/firebase_options.dart` dosyasını kontrol edin

4. Uygulamayı çalıştırın:
```bash
flutter run
```

## 📦 Kullanılan Paketler

- **firebase_core** - Firebase temel kütüphanesi
- **firebase_auth** - Kimlik doğrulama
- **cloud_firestore** - Veritabanı
- **provider** - State management
- **shared_preferences** - Yerel veri saklama
- **intl** - Çok dilli destek

## 📱 Ekranlar

- **Splash Screen** - Uygulama açılış ekranı
- **Login Screen** - Kullanıcı giriş ekranı
- **Register Screen** - Yeni kullanıcı kayıt ekranı
- **Forgot Password** - Şifre sıfırlama
- **Home Screen** - Ana sayfa ve antrenman seçimi
- **Workout Overview** - Antrenman listesi
- **Workout Detail** - Detaylı antrenman bilgileri
- **Profile Screen** - Kullanıcı profili ve ayarlar

## 🏗️ Proje Yapısı

```
lib/
├── main.dart                 # Uygulama giriş noktası
├── firebase_options.dart     # Firebase yapılandırması
├── l10n/                     # Çoklu dil desteği
│   ├── app_localizations.dart
│   └── locale_provider.dart
├── models/                   # Veri modelleri
│   └── workout_data.dart
├── screens/                  # UI ekranları
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── forgot_password_screen.dart
│   ├── main_navigation_screen.dart
│   ├── home_screen.dart
│   ├── workout_overview_screen.dart
│   ├── workout_detail_screen.dart
│   └── profile_screen.dart
├── services/                 # İş mantığı servisleri
│   └── auth_service.dart
├── theme/                    # Tema ve stil
│   └── app_theme.dart
└── utils/                    # Yardımcı fonksiyonlar
    ├── validators.dart
    ├── responsive.dart
    └── localization_helper.dart
```

## 🔧 Yapılandırma

### Firebase Kurulumu

1. [Firebase Console](https://console.firebase.google.com/) üzerinden yeni proje oluşturun
2. Android ve iOS uygulamalarını kaydedin
3. Authentication servisini etkinleştirin (Email/Password)
4. Cloud Firestore veritabanını oluşturun
5. Yapılandırma dosyalarını projeye ekleyin

### Dil Desteği

Uygulama varsayılan olarak Türkçe ve İngilizce dillerini destekler. Yeni dil eklemek için:
- `lib/l10n/app_localizations.dart` dosyasını düzenleyin
- İlgili çevirileri ekleyin

## 🤝 Katkıda Bulunma

1. Bu repository'yi fork edin
2. Yeni bir branch oluşturun (`git checkout -b feature/yeni-ozellik`)
3. Değişikliklerinizi commit edin (`git commit -am 'Yeni özellik eklendi'`)
4. Branch'inizi push edin (`git push origin feature/yeni-ozellik`)
5. Pull Request oluşturun

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır.

## 👨‍💻 Geliştirici

**Umut Diler**
- GitHub: [@UmutDiler0](https://github.com/UmutDiler0)

## 📞 İletişim

Sorularınız veya önerileriniz için issue açabilirsiniz.

---

⭐ Bu projeyi beğendiyseniz yıldız vermeyi unutmayın!
