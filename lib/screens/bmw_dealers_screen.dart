import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import '../models/dealer.dart';
import '../services/dealer_service.dart';
import '../theme/bmw_theme.dart';

class BMWDealersScreen extends StatefulWidget {
  const BMWDealersScreen({super.key});

  @override
  State<BMWDealersScreen> createState() => _BMWDealersScreenState();
}

class _BMWDealersScreenState extends State<BMWDealersScreen> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  List<Dealer> _dealers = [];
  bool _isLoading = true;

  // Türkiye'nin merkezi (Ankara)
  static const CameraPosition _turkeyCenter = CameraPosition(
    target: LatLng(39.9334, 32.8597),
    zoom: 6.0,
  );

  @override
  void initState() {
    super.initState();
    _loadDealers();
  }

  Future<void> _loadDealers() async {
    try {
      final dealers = await DealerService.loadDealers();
      setState(() {
        _dealers = dealers;
        _isLoading = false;
      });
      _createMarkers();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Dealer verileri yüklenirken hata: $e');
    }
  }

  void _createMarkers() {
    _markers.clear();
    for (int i = 0; i < _dealers.length; i++) {
      final dealer = _dealers[i];
      _markers.add(
        Marker(
          markerId: MarkerId('bmw_dealer_${dealer.id}'),
          position: dealer.position,
          infoWindow: InfoWindow(
            title: dealer.name,
            snippet: '${dealer.address}\n${dealer.phone}',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          onTap: () {
            context.go('/dealer/${dealer.id}');
          },
        ),
      );
    }
  }

  void _showDealerList() {
    showModalBottomSheet(
      context: context,
      backgroundColor: BMWTheme.bmwWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        height: 400,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'BMW Bayileri',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: BMWTheme.bmwBlue,
                  ),
                ),
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.close, color: BMWTheme.bmwGrey),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _dealers.length,
                itemBuilder: (context, index) {
                  final dealer = _dealers[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(
                        Icons.location_on,
                        color: BMWTheme.bmwBlue,
                        size: 30,
                      ),
                      title: Text(
                        dealer.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dealer.address),
                          Text(
                            dealer.phone,
                            style: const TextStyle(color: BMWTheme.bmwBlue),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.phone, color: BMWTheme.bmwBlue),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${dealer.phone} aranıyor...'),
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        context.pop();
                        context.go('/dealer/${dealer.id}');
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMW Bayileri'),
        leading: Container(
          margin: const EdgeInsets.all(2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Gerçek logo dosyası varsa kullan, yoksa text kullan
              Image.asset(
                'assets/images/bmw_logo.png',
                height: 36,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Text(
                    'BMW',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: BMWTheme.bmwWhite,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 40),
            iconSize: 30,
            icon: const Icon(Icons.list),
            onPressed: _showDealerList,
            tooltip: 'Bayi Listesi',
          ),
          IconButton(
            padding: const EdgeInsets.only(right: 40),
            icon: const Icon(Icons.map),
            onPressed: () => context.go('/map'),
            tooltip: 'Basit Harita',
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    color: BMWTheme.bmwBlue,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'BMW Bayileri yükleniyor...',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            )
          : Stack(
              children: [
                GoogleMap(
                  onMapCreated: (GoogleMapController controller) {
                    _mapController = controller;
                  },
                  onTap: (LatLng position) {
                    // Harita boş alanına tıklandığında yapılacak işlem
                  },
                  initialCameraPosition: _turkeyCenter,
                  markers: _markers,
                  myLocationEnabled: true,
                  trafficEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: true,
                  mapToolbarEnabled: true,
                  zoomGesturesEnabled: true,
                  scrollGesturesEnabled: true,
                  tiltGesturesEnabled: true,
                  rotateGesturesEnabled: true,
                ),
                // Ana butonlar
                Positioned(
                  bottom: 80,
                  left: 20,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FloatingActionButton(
                        onPressed: () {
                          if (_mapController != null) {
                            _mapController!.animateCamera(
                              CameraUpdate.newCameraPosition(_turkeyCenter),
                            );
                          }
                        },
                        tooltip: 'Türkiye\'ye Git',
                        child: const Icon(Icons.home),
                      ),
                      const SizedBox(height: 16),
                      FloatingActionButton(
                        onPressed: _showDealerList,
                        tooltip: 'Bayi Listesi',
                        child: const Icon(Icons.list),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),

                
              ],
              
            ),
            
    );
    
  }
} 