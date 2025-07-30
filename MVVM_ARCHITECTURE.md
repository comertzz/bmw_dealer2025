# BMW Bayileri Uygulaması - MVVM Mimarisi

## 📁 Klasör Yapısı

```
lib/
├── core/
│   └── service_locator.dart          # Dependency Injection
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
├── widgets/
│   └── bmw_logo.dart                # Reusable UI components
├── theme/
│   └── bmw_theme.dart               # UI Theme
└── services/
    └── dealer_service.dart           # Legacy service (artık kullanılmıyor)
```

## 🏗️ MVVM Katmanları

### 1. **Model Katmanı**
- **`lib/models/dealer.dart`**: Veri modeli
  - Immutable data class
  - JSON serialization/deserialization
  - Copy with method
  - Equality ve hashCode override

### 2. **Repository Katmanı**
- **`lib/repositories/dealer_repository.dart`**: Veri erişim katmanı
  - Abstract interface (`DealerRepository`)
  - Concrete implementation (`DealerRepositoryImpl`)
  - Data source abstraction
  - Error handling

### 3. **ViewModel Katmanı**
- **`lib/viewmodels/dealers_viewmodel.dart`**: Ana ekran business logic
  - State management (enum)
  - Data transformation
  - Business rules
  - UI state handling

- **`lib/viewmodels/dealer_detail_viewmodel.dart`**: Detay ekran business logic
  - Single dealer management
  - Action handling (call, email, website)
  - Error state management

### 4. **View Katmanı**
- **`lib/views/dealers_screen.dart`**: Ana ekran UI
  - Stateless widget wrapper
  - ViewModel integration
  - State-based UI rendering

- **`lib/views/dealer_detail_screen.dart`**: Detay ekran UI
  - MVVM pattern implementation
  - Error handling UI
  - Loading states

### 5. **Core Katmanı**
- **`lib/core/service_locator.dart`**: Dependency Injection
  - Singleton pattern
  - ViewModel factory methods
  - Provider wrapper

## 🔄 Data Flow

```
View → ViewModel → Repository → Model
  ↑                                    ↓
  ←─────────── UI Updates ←─────────────
```

### Örnek Flow:
1. **View**: Kullanıcı bayi listesini açar
2. **ViewModel**: `loadDealers()` çağrılır
3. **Repository**: JSON dosyasından veri okunur
4. **Model**: Dealer objeleri oluşturulur
5. **ViewModel**: State güncellenir (`loaded`)
6. **View**: UI yeniden render edilir

## 🎯 MVVM Avantajları

### ✅ **Separation of Concerns**
- **View**: Sadece UI logic
- **ViewModel**: Business logic
- **Model**: Data structure
- **Repository**: Data access

### ✅ **Testability**
- ViewModels unit test edilebilir
- Repository mock edilebilir
- UI logic ayrı test edilebilir

### ✅ **Maintainability**
- Kod organizasyonu net
- Değişiklikler izole
- Yeni özellikler kolay eklenir

### ✅ **Reusability**
- ViewModels farklı View'larda kullanılabilir
- Repository farklı ViewModels'da kullanılabilir

## 🛠️ Kullanılan Pattern'ler

### 1. **Repository Pattern**
```dart
abstract class DealerRepository {
  Future<List<Dealer>> getAllDealers();
  Future<Dealer?> getDealerById(String id);
}
```

### 2. **ViewModel Pattern**
```dart
class DealersViewModel extends ChangeNotifier {
  DealersViewState _state = DealersViewState.initial;
  List<Dealer> _dealers = [];
  
  Future<void> loadDealers() async {
    // Business logic
  }
}
```

### 3. **Provider Pattern**
```dart
class ViewModelProvider<T extends ChangeNotifier> extends StatefulWidget {
  final T Function() create;
  final Widget Function(BuildContext, T, Widget?) builder;
}
```

### 4. **State Management**
```dart
enum DealersViewState { initial, loading, loaded, error }
```

## 📱 UI State Management

### Loading State
```dart
case DealersViewState.loading:
  return Center(child: CircularProgressIndicator());
```

### Error State
```dart
case DealersViewState.error:
  return Center(child: ErrorWidget());
```

### Success State
```dart
case DealersViewState.loaded:
  return GoogleMap(markers: viewModel.markers);
```

## 🔧 Dependency Injection

### Service Locator
```dart
class ServiceLocator {
  late final DealerRepository dealerRepository = DealerRepositoryImpl();
  
  DealersViewModel createDealersViewModel() {
    return DealersViewModel(dealerRepository);
  }
}
```

## 🚀 Gelecek Geliştirmeler

### 1. **State Management**
- Riverpod veya Bloc entegrasyonu
- Global state management

### 2. **Network Layer**
- HTTP client abstraction
- API service layer
- Caching mechanism

### 3. **Local Storage**
- SharedPreferences wrapper
- Hive database integration

### 4. **Testing**
- Unit tests for ViewModels
- Widget tests for Views
- Integration tests

### 5. **Error Handling**
- Global error handling
- Retry mechanisms
- Offline support

## 📋 Migration Checklist

- [x] Model katmanı oluşturuldu
- [x] Repository pattern uygulandı
- [x] ViewModels oluşturuldu
- [x] Views MVVM'e uyarlandı
- [x] Service Locator eklendi
- [x] Router güncellendi
- [x] Error handling eklendi
- [ ] Unit tests yazılacak
- [ ] Widget tests yazılacak
- [ ] Integration tests yazılacak

## 🎉 Sonuç

Bu MVVM implementasyonu ile:
- **Kod organizasyonu** daha temiz
- **Test edilebilirlik** artırıldı
- **Maintainability** geliştirildi
- **Scalability** sağlandı
- **Separation of concerns** uygulandı

Proje artık enterprise-level bir yapıya sahip! 🚗✨ 