import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:location/location.dart';
import 'theme/bmw_theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  Location location = Location();
  LatLng? _currentLocation;

  // Default location (Istanbul)
  static const CameraPosition _defaultLocation = CameraPosition(
    target: LatLng(41.0082, 28.9784),
    zoom: 12.0,
  );

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      print('Konum alma işlemi başlatılıyor...');
      
      // Check if location services are enabled
      bool serviceEnabled = await location.serviceEnabled();
      print('Konum servisi durumu: $serviceEnabled');
      
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        print('Konum servisi isteği sonucu: $serviceEnabled');
        if (!serviceEnabled) {
          _showErrorSnackBar('Konum servisleri açık değil.');
          return;
        }
      }

      // Check location permission
      PermissionStatus permissionGranted = await location.hasPermission();
      print('Konum izni durumu: $permissionGranted');
      
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        print('Konum izni isteği sonucu: $permissionGranted');
        if (permissionGranted != PermissionStatus.granted) {
          _showErrorSnackBar('Konum izni reddedildi.');
          return;
        }
      }

      if (permissionGranted == PermissionStatus.deniedForever) {
        _showErrorSnackBar('Konum izni kalıcı olarak reddedildi.');
        return;
      }

      print('Konum alınıyor...');
      final position = await location.getLocation();
      print('Alınan konum: ${position.latitude}, ${position.longitude}');
      
      setState(() {
        _currentLocation = LatLng(position.latitude!, position.longitude!);
      });

      // Move camera to current location
      if (_mapController != null && _currentLocation != null) {
        print('Harita konuma taşınıyor...');
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: _currentLocation!,
              zoom: 15.0,
            ),
          ),
        );
      }
      
      _showSuccessSnackBar('Konumunuz başarıyla alındı!');
    } catch (e) {
      print('Konum alma hatası: $e');
      _showErrorSnackBar('Konum alınamadı: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basit Harita'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: GoogleMap(
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
          // Move to current location if available
          if (_currentLocation != null) {
            controller.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: _currentLocation!,
                  zoom: 15.0,
                ),
              ),
            );
          }
        },
        initialCameraPosition: _defaultLocation,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        markers: {
          if (_currentLocation != null)
            Marker(
              markerId: const MarkerId('current_location'),
              position: _currentLocation!,
              infoWindow: const InfoWindow(
                title: 'Konumunuz',
                snippet: 'Şu anki konumunuz',
              ),
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
            ),
        },
      ),
      floatingActionButton: Align(
        alignment: Alignment.bottomLeft,
        child: Stack(
          alignment: Alignment.center,
          children: [
           FloatingActionButton(
            
            onPressed: () {
              if (_mapController != null && _currentLocation != null) {
                _mapController!.animateCamera(
                  CameraUpdate.newCameraPosition(
                    CameraPosition(
                      target: _currentLocation!,
                      zoom: 15.0,
                    ),
                  ),
                );
              } else {
                _getCurrentLocation();
              }
            },
            tooltip: 'Konumunuza Git',
            child: const Icon(Icons.my_location),
          ),
          FloatingActionButton(onPressed: () {
            context.go('/traffic');
          },
            tooltip: 'Canlı Trafik',
            child: const Icon(Icons.traffic),
          ),
  ]
  ),
        
      ),
      
    );
  }
} 