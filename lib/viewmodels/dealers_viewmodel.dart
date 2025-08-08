import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/dealer.dart';
import '../repositories/dealer_repository.dart';

enum DealersViewState { initial, loading, loaded, error }

class DealersViewModel extends ChangeNotifier {
  final DealerRepository _repository;
  bool _disposed = false;
  
  DealersViewModel(this._repository);

  // State
  DealersViewState _state = DealersViewState.initial;
  List<Dealer> _dealers = [];
  final Set<Marker> _markers = {};
  String? _errorMessage;
  GoogleMapController? _mapController;

  // Getters
  DealersViewState get state => _state;
  List<Dealer> get dealers => _dealers;
  Set<Marker> get markers => _markers;
  String? get errorMessage => _errorMessage;
  GoogleMapController? get mapController => _mapController;

  // Türkiye'nin merkezi (Ankara)
  static const CameraPosition turkeyCenter = CameraPosition(
    target: LatLng(39.9334, 32.8597),
    zoom: 6.0,
  );

  // Methods
  Future<void> loadDealers() async {
    if (_disposed) return;
    
    _setState(DealersViewState.loading);
    
    try {
      final dealers = await _repository.getAllDealers();
      if (_disposed) return;
      
      _dealers = dealers;
      _createMarkers();
      _setState(DealersViewState.loaded);
    } catch (e) {
      if (_disposed) return;
      
      _errorMessage = 'Bayi verileri yüklenirken hata oluştu: $e';
      _setState(DealersViewState.error);
    }
  }

  void _createMarkers() {
    if (_disposed) return;
    
    _markers.clear();
    for (final dealer in _dealers) {
      _markers.add(
        Marker(
          markerId: MarkerId('bmw_dealer_${dealer.id}'),
          position: dealer.position,
          infoWindow: InfoWindow(
            title: dealer.name,
            snippet: '${dealer.address}\n${dealer.phone}',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    }
  }

  void setMapController(GoogleMapController controller) {
    if (_disposed) return;
    _mapController = controller;
  }

  void animateToTurkey() {
    if (_disposed || _mapController == null) return;
    
    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(turkeyCenter),
    );
  }

  void animateToDealer(Dealer dealer) {
    if (_disposed || _mapController == null) return;
    
    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: dealer.position,
          zoom: 15.0,
        ),
      ),
    );
  }

  List<Dealer> searchDealers(String query) {
    if (query.isEmpty) return _dealers;
    
    return _dealers.where((dealer) =>
        dealer.name.toLowerCase().contains(query.toLowerCase()) ||
        dealer.address.toLowerCase().contains(query.toLowerCase()) ||
        dealer.type.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  void _setState(DealersViewState newState) {
    if (_disposed) return;
    
    _state = newState;
    notifyListeners();
  }

  void clearError() {
    if (_disposed) return;
    
    _errorMessage = null;
    if (_state == DealersViewState.error) {
      _setState(DealersViewState.initial);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
} 