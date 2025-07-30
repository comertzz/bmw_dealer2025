import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/dealer.dart';
import '../repositories/dealer_repository.dart';

enum DealerDetailViewState { initial, loading, loaded, error }

class DealerDetailViewModel extends ChangeNotifier {
  final DealerRepository _repository;
  final String dealerId;
  bool _disposed = false;
  
  DealerDetailViewModel(this._repository, this.dealerId);

  // State
  DealerDetailViewState _state = DealerDetailViewState.initial;
  Dealer? _dealer;
  String? _errorMessage;

  // Getters
  DealerDetailViewState get state => _state;
  Dealer? get dealer => _dealer;
  String? get errorMessage => _errorMessage;

  // Methods
  Future<void> loadDealer() async {
    if (_disposed) return;
    
    _setState(DealerDetailViewState.loading);
    
    try {
      final dealer = await _repository.getDealerById(dealerId);
      if (_disposed) return;
      
      if (dealer != null) {
        _dealer = dealer;
        _setState(DealerDetailViewState.loaded);
      } else {
        _errorMessage = 'Bayi bulunamadı';
        _setState(DealerDetailViewState.error);
      }
    } catch (e) {
      if (_disposed) return;
      
      _errorMessage = 'Bayi detayları yüklenirken hata oluştu: $e';
      _setState(DealerDetailViewState.error);
    }
  }

  Set<Marker> get dealerMarker {
    if (_dealer == null) return {};
    
    return {
      Marker(
        markerId: MarkerId(_dealer!.id),
        position: _dealer!.position,
        infoWindow: InfoWindow(
          title: _dealer!.name,
          snippet: _dealer!.address,
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    };
  }

  CameraPosition get initialCameraPosition {
    if (_dealer == null) {
      return const CameraPosition(
        target: LatLng(39.9334, 32.8597), // Türkiye merkezi
        zoom: 6.0,
      );
    }
    
    return CameraPosition(
      target: _dealer!.position,
      zoom: 15.0,
    );
  }

  void callDealer() {
    if (_disposed || _dealer == null) return;
    
    // Telefon arama işlemi
    print('Aranıyor: ${_dealer!.phone}');
  }

  void emailDealer() {
    if (_disposed || _dealer == null) return;
    
    // E-posta gönderme işlemi
    print('E-posta gönderiliyor: ${_dealer!.email}');
  }

  void visitWebsite() {
    if (_disposed || _dealer == null) return;
    
    // Web sitesi ziyaret işlemi
    print('Web sitesi açılıyor: ${_dealer!.website}');
  }

  void _setState(DealerDetailViewState newState) {
    if (_disposed) return;
    
    _state = newState;
    notifyListeners();
  }

  void clearError() {
    if (_disposed) return;
    
    _errorMessage = null;
    if (_state == DealerDetailViewState.error) {
      _setState(DealerDetailViewState.initial);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
} 