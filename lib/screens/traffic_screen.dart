import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';

class TrafficMapScreen extends StatefulWidget {
  const TrafficMapScreen({super.key});

  @override
  State<TrafficMapScreen> createState() => _TrafficMapScreenState();
}

class _TrafficMapScreenState extends State<TrafficMapScreen> {
  late GoogleMapController mapController;

  final LatLng _center = const LatLng(41.015137, 28.979530); // İstanbul merkez

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Canlı Trafik')),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 12.0,
        ),
        trafficEnabled: true, // ← Trafik katmanını aktif eder
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {
          context.go('/'); // Geri dönmek için ana sayfaya yönlendirir
        },
        child: const Icon(Icons.arrow_back),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
        