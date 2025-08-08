import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/service_locator.dart';
import '../../viewmodels/dealer_detail_viewmodel.dart';
import '../../theme/bmw_theme.dart';
import '../../widgets/bmw_logo.dart';

class DealerDetailScreen extends StatelessWidget {
  final String dealerId;

  const DealerDetailScreen({super.key, required this.dealerId});

  @override
  Widget build(BuildContext context) {
    return ViewModelProvider<DealerDetailViewModel>(
      create: () => ServiceLocator().createDealerDetailViewModel(dealerId),
      builder: (context, viewModel, child) {
        return _DealerDetailView(viewModel: viewModel);
      },
    );
  }
}

class _DealerDetailView extends StatefulWidget {
  final DealerDetailViewModel viewModel;

  const _DealerDetailView({required this.viewModel});

  @override
  State<_DealerDetailView> createState() => _DealerDetailViewState();
}

class _DealerDetailViewState extends State<_DealerDetailView> {
  @override
  void initState() {
    super.initState();
    // Delay the load to ensure widget is properly mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.viewModel.loadDealer();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.viewModel.dealer?.name ?? 'Bayi Detayı'),
        backgroundColor: BMWTheme.bmwBlue,
        foregroundColor: BMWTheme.bmwWhite,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (widget.viewModel.state) {
      case DealerDetailViewState.initial:
        return const SizedBox.shrink();
        
      case DealerDetailViewState.loading:
        return Center(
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
        );
        
      case DealerDetailViewState.loaded:
        return _buildDealerDetails();
        
      case DealerDetailViewState.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: BMWTheme.bmwRed,
              ),
              const SizedBox(height: 16),
              Text(
                'Hata oluştu',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                widget.viewModel.errorMessage ?? 'Bilinmeyen hata',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  widget.viewModel.clearError();
                  widget.viewModel.loadDealer();
                },
                child: const Text('Tekrar Dene'),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildDealerDetails() {
    final dealer = widget.viewModel.dealer!;
    
    return SingleChildScrollView(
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
                initialCameraPosition: widget.viewModel.initialCameraPosition,
                markers: widget.viewModel.dealerMarker,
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
                          dealer.name,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(Icons.location_city, 'Adres', dealer.address),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.phone, 'Telefon', dealer.phone),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.email, 'E-posta', dealer.email),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.access_time, 'Çalışma Saatleri', dealer.workingHours),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.category, 'Tip', dealer.type),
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
                    children: dealer.services.map((service) {
                      return Chip(
                        label: Text(service),
                        backgroundColor: BMWTheme.bmwLightBlue.withOpacity(0.1),
                        side: BorderSide(color: BMWTheme.bmwBlue.withOpacity(0.3)),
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
                    widget.viewModel.callDealer();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${dealer.phone} aranıyor...'),
                        ),
                      );
                    }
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
                    widget.viewModel.emailDealer();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${dealer.email} adresine e-posta gönderiliyor...'),
                        ),
                      );
                    }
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
                widget.viewModel.visitWebsite();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${dealer.website} açılıyor...'),
                    ),
                  );
                }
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