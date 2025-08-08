<<<<<<< HEAD
# 🚗 BMW Bayileri Uygulaması

Türkiye'deki BMW bayilerini harita üzerinde gösteren modern Flutter uygulaması. MVVM (Model-View-ViewModel) mimarisi kullanılarak geliştirilmiş, go_router ile modern navigation yapısı implement edilmiştir.

## ✨ Özellikler

### 🗺️ Harita Özellikleri
- **Google Maps entegrasyonu** ile interaktif harita
- **BMW bayilerinin konumları** marker'lar ile gösterimi
- **Türkiye genelinde 10 farklı şehirde** BMW bayisi
- **Harita üzerinde bayilere hızlı erişim**
- **Konum bazlı bayi arama**

### 📱 Kullanıcı Arayüzü
- **Modern Material Design** ile BMW kurumsal teması
- **Responsive tasarım** - tüm ekran boyutlarına uyumlu
- **Dark/Light tema** desteği
- **BMW logosu** entegrasyonu
- **Smooth animasyonlar** ve geçişler

### 🔧 Teknik Özellikler
- **MVVM (Model-View-ViewModel)** mimarisi
- **go_router** ile modern navigation
- **Repository Pattern** ile veri yönetimi
- **Dependency Injection** ile loose coupling
- **State Management** ile reactive UI
- **Error Handling** ve loading states

### 📞 İletişim Özellikleri
- **Telefon arama** özelliği
- **E-posta gönderme** desteği
- **Web sitesi** ziyaret etme
- **Konum navigasyonu** (Google Maps ile)

## 🏗️ Proje Mimarisi

### 📁 Klasör Yapısı
```
lib/
├── core/
│   ├── service_locator.dart          # Dependency Injection
│   └── get_current_location.dart     # Location services
├── models/
│   └── dealer.dart                   # Data Models
├── repositories/
│   └── dealer_repository.dart        # Data Access Layer
├── viewmodels/
│   ├── dealers_viewmodel.dart        # Ana ekran business logic
│   └── dealer_detail_viewmodel.dart  # Detay ekran business logic
├── views/
│   ├── dealers_screen.dart           # Ana ekran UI
│   └── dealer_detail_screen.dart     # Detay ekran UI
├── screens/
│   ├── router.dart                   # Navigation routes
│   ├── map_screen.dart               # Harita ekranı
│   └── traffic_screen.dart           # Trafik ekranı
├── widgets/
│   └── bmw_logo.dart                # Reusable UI components
├── theme/
│   └── bmw_theme.dart               # UI Theme
└── services/
    └── dealer_service.dart           # Legacy service
```

### 🔄 MVVM Data Flow
```
View → ViewModel → Repository → Model
  ↑                                    ↓
  ←─────────── UI Updates ←─────────────
```

## 🚀 Kurulum

### 1. Gereksinimler
- Flutter SDK (3.5.3 veya üzeri)
- Dart SDK
- Android Studio / VS Code
- Google Cloud Console hesabı

### 2. Google Maps API Key Alın

1. [Google Cloud Console](https://console.cloud.google.com/) adresine gidin
2. Yeni bir proje oluşturun veya mevcut projeyi seçin
3. **"APIs & Services" > "Library"** bölümüne gidin
4. Aşağıdaki API'leri etkinleştirin:
   - **Maps SDK for Android**
   - **Maps SDK for iOS**
   - **Places API** (opsiyonel)
5. **"APIs & Services" > "Credentials"** bölümüne gidin
6. **"Create Credentials" > "API Key"** seçin
7. API anahtarınızı kopyalayın

### 3. API Key'i Yapılandırın

#### Android için:
`android/app/src/main/AndroidManifest.xml` dosyasında:
```xml
<manifest ...>
    <application ...>
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_API_KEY_HERE" />
    </application>
</manifest>
```

#### iOS için:
`ios/Runner/AppDelegate.swift` dosyasında:
```swift
import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

### 4. Bağımlılıkları Yükleyin
```bash
flutter pub get
```

### 5. Uygulamayı Çalıştırın
```bash
flutter run
```

## 📱 Kullanım

### Ana Ekran
1. **Uygulama açıldığında** Türkiye haritası ve BMW bayileri görüntülenir
2. **Mavi marker'lar** BMW bayilerini gösterir
3. **Marker'a tıklayarak** bayi bilgilerini görebilirsiniz
4. **Sağ üst köşedeki butonlar:**
   - 📋 **Liste ikonu**: Bayi listesini aç
   - 🗺️ **Harita ikonu**: Basit harita ekranına geç
5. **Sağ alt köşedeki butonlar:**
   - 🏠 **Ev ikonu**: Türkiye'ye geri dön
   - 📋 **Liste ikonu**: Bayi listesini aç

### Bayi Detay Ekranı
- **Bayi bilgileri** (adres, telefon, e-posta)
- **Hizmetler** listesi
- **İletişim butonları** (arama, e-posta, web sitesi)
- **Küçük harita** ile konum gösterimi
- **BMW logosu** ile kurumsal görünüm

## 🧭 Navigation Yapısı

Uygulama **go_router** kullanarak aşağıdaki route'ları destekler:

| Route | Açıklama | Ekran |
|-------|----------|-------|
| `/` | Ana sayfa | BMW Bayileri haritası |
| `/map` | Basit harita | Sadece harita ekranı |
| `/dealer/:id` | Bayi detayı | Seçilen bayinin detayları |

### Navigation Metodları
```dart
// Ana sayfaya git
context.go('/');

// Harita sayfasına git
context.go('/map');

// Bayi detayına git
context.go('/dealer/$dealerId');

// Önceki sayfaya dön
context.pop();
```

## 🏢 BMW Bayileri

Uygulamada şu şehirlerdeki BMW bayileri bulunmaktadır:

| Şehir | İlçe | Özellikler |
|-------|-------|------------|
| İstanbul | Maslak | Ana bayi, Premium hizmetler |
| Ankara | Çankaya | Merkez bayi, Servis merkezi |
| İzmir | Konak | Sahil bayi, Test sürüşü |
| Bursa | Nilüfer | Modern showroom |
| Antalya | Muratpaşa | Turizm bölgesi bayi |
| Adana | Seyhan | Güney bölgesi merkezi |
| Konya | Selçuklu | İç Anadolu bölgesi |
| Gaziantep | Şahinbey | Güneydoğu bölgesi |
| Kayseri | Melikgazi | Orta Anadolu bölgesi |
| Mersin | Yenişehir | Akdeniz bölgesi |

## 🛠️ Teknik Detaylar

### Kullanılan Paketler
```yaml
dependencies:
  flutter:
    sdk: flutter
  google_maps_flutter: ^2.6.0    # Harita entegrasyonu
  go_router: ^13.2.2             # Modern navigation
  google_fonts: ^6.1.0           # Typography
  location: ^6.0.0               # Konum servisleri
  cupertino_icons: ^1.0.8        # iOS ikonları
```

### MVVM Pattern Implementation
- **Model**: `Dealer` data class
- **View**: UI components (screens, widgets)
- **ViewModel**: Business logic ve state management
- **Repository**: Data access layer

### State Management
```dart
enum DealersViewState { 
  initial, 
  loading, 
  loaded, 
  error 
}
```

## 🔐 İzinler

Uygulama aşağıdaki izinleri gerektirir:

| İzin | Amaç |
|-------|------|
| `INTERNET` | Harita verilerini yüklemek için |
| `ACCESS_FINE_LOCATION` | Kullanıcı konumunu almak için (opsiyonel) |
| `ACCESS_COARSE_LOCATION` | Yaklaşık konum için (opsiyonel) |

## 🐛 Sorun Giderme

### Harita yüklenmiyor
- ✅ API anahtarınızın doğru olduğundan emin olun
- ✅ Google Cloud Console'da Maps SDK'nın etkinleştirildiğini kontrol edin
- ✅ İnternet bağlantınızı kontrol edin
- ✅ API key'in billing'e bağlı olduğunu kontrol edin

### Uygulama çöküyor
- ✅ Flutter'ı güncelleyin: `flutter upgrade`
- ✅ Bağımlılıkları temizleyin: `flutter clean && flutter pub get`
- ✅ Android Studio'yu yeniden başlatın

### iOS build hatası
- ✅ Xcode'u güncelleyin
- ✅ iOS deployment target'ı kontrol edin
- ✅ Podfile'ı güncelleyin: `cd ios && pod install`

## 🧪 Test

### Unit Tests
```bash
flutter test test/
```

### Widget Tests
```bash
flutter test test/widget_test.dart
```

### Integration Tests
```bash
flutter drive --target=test_driver/app.dart
```

## 📈 Gelecek Geliştirmeler

### 🚀 Planlanan Özellikler
- [ ] **Favori bayiler** ekleme
- [ ] **Push notifications** ile kampanya bildirimleri
- [ ] **Offline mode** desteği
- [ ] **Çoklu dil** desteği
- [ ] **AR (Augmented Reality)** ile bayi bulma
- [ ] **Sosyal medya** entegrasyonu
- [ ] **Kullanıcı yorumları** ve puanlama
- [ ] **Randevu alma** sistemi

### 🔧 Teknik İyileştirmeler
- [ ] **Riverpod** state management
- [ ] **Bloc** pattern entegrasyonu
- [ ] **GraphQL** API entegrasyonu
- [ ] **Firebase** backend entegrasyonu
- [ ] **Analytics** ve crash reporting
- [ ] **Automated testing** pipeline

## 🤝 Katkıda Bulunma

1. Bu repository'yi fork edin
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Değişikliklerinizi commit edin (`git commit -m 'Add amazing feature'`)
4. Branch'inizi push edin (`git push origin feature/amazing-feature`)
5. Pull Request oluşturun

## 📄 Lisans

Bu proje **MIT lisansı** altında lisanslanmıştır. Detaylar için [LICENSE](LICENSE) dosyasına bakın.

## 👨‍💻 Geliştirici

**BMW Bayileri Uygulaması** - Flutter ile geliştirilmiş modern mobil uygulama.

---

<div align="center">
  <p>Made with ❤️ using Flutter & Dart</p>
  <p>🚗 BMW Bayileri - Türkiye'nin BMW Haritası 🗺️</p>
</div>
=======
# bmw_dealer
>>>>>>> dc63b731171710baf69f7b0a4bffe475ee336aac
