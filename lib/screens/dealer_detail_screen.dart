import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/dealer.dart';
import '../services/dealer_service.dart';
import '../theme/bmw_theme.dart';
import '../widgets/bmw_logo.dart';

class DealerDetailScreen extends StatefulWidget {
  final String dealerId;

  const DealerDetailScreen({super.key, required this.dealerId});

  @override
  State<DealerDetailScreen> createState() => _DealerDetailScreenState();
}

class _DealerDetailScreenState extends State<DealerDetailScreen> {
  Dealer? _dealer;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDealer();
  }

  Future<void> _loadDealer() async {
    try {
      final dealer = await DealerService.getDealerById(widget.dealerId);
      setState(() {
        _dealer = dealer;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Dealer detayları yüklenirken hata: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_dealer?.name ?? 'Bayi Detayı'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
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
                    'Bayi detayları yükleniyor...',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            )
          : _dealer == null
              ? Center(
                  child: Text(
                    'Bayi bulunamadı',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // BMW Logo
                      const Center(
                        child: BMWLogo(),
                      ),
                      const SizedBox(height: 16),
                      // Harita
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: BMWTheme.bmwGrey.withOpacity(0.3)),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: GoogleMap(
                            initialCameraPosition: CameraPosition(
                              target: _dealer!.position,
                              zoom: 15.0,
                            ),
                            markers: {
                              Marker(
                                markerId: MarkerId(_dealer!.id),
                                position: _dealer!.position,
                                infoWindow: InfoWindow(
                                  title: _dealer!.name,
                                  snippet: _dealer!.address,
                                ),
                                icon: BitmapDescriptor.defaultMarkerWithHue(
                                  BitmapDescriptor.hueBlue,
                                ),
                              ),
                            },
                            myLocationEnabled: false,
                            myLocationButtonEnabled: false,
                            zoomControlsEnabled: false,
                            mapToolbarEnabled: false,
                            zoomGesturesEnabled: true,
                            scrollGesturesEnabled: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Bayi Bilgileri
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: BMWTheme.bmwBlue,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _dealer!.name,
                                      style: Theme.of(context).textTheme.headlineMedium,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildInfoRow(Icons.location_city, 'Adres', _dealer!.address),
                              const SizedBox(height: 8),
                              _buildInfoRow(Icons.phone, 'Telefon', _dealer!.phone),
                              const SizedBox(height: 8),
                              _buildInfoRow(Icons.email, 'E-posta', _dealer!.email),
                              const SizedBox(height: 8),
                              _buildInfoRow(Icons.access_time, 'Çalışma Saatleri', _dealer!.workingHours),
                              const SizedBox(height: 8),
                              _buildInfoRow(Icons.category, 'Tip', _dealer!.type),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Hizmetler
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hizmetler',
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: _dealer!.services.map((service) {
                                  return Chip(
                                    label: Text(service),
                                    backgroundColor: BMWTheme.bmwBlack.withOpacity(0.1),
                                    side: BorderSide(color: BMWTheme.bmwBlue.withOpacity(0.5)),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Aksiyon Butonları
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${_dealer!.phone} aranıyor...'),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.phone),
                              label: const Text('Ara'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: BMWTheme.bmwRed,
                                foregroundColor: BMWTheme.bmwWhite,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${_dealer!.email} adresine e-posta gönderiliyor...'),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.email),
                              label: const Text('E-posta'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: BMWTheme.bmwBlue,
                                foregroundColor: BMWTheme.bmwWhite,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${_dealer!.website} açılıyor...'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.language),
                          label: const Text('Web Sitesini Ziyaret Et'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: BMWTheme.bmwBlue,
                            foregroundColor: BMWTheme.bmwWhite,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: BMWTheme.bmwGrey, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
} 