import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../core/service_locator.dart';
import '../../viewmodels/dealers_viewmodel.dart';
import '../../theme/bmw_theme.dart';

class DealersScreen extends StatelessWidget {
  const DealersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelProvider<DealersViewModel>(
      create: () => ServiceLocator().createDealersViewModel(),
      builder: (context, viewModel, child) {
        return _DealersView(viewModel: viewModel);
      },
    );
  }
}

class _DealersView extends StatefulWidget {
  final DealersViewModel viewModel;

  const _DealersView({required this.viewModel});

  @override
  State<_DealersView> createState() => _DealersViewState();
}

class _DealersViewState extends State<_DealersView> {
  @override
  void initState() {
    super.initState();
    // Delay the load to ensure widget is properly mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.viewModel.loadDealers();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _showDealerList() {
    if (!mounted) return;
    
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
                itemCount: widget.viewModel.dealers.length,
                itemBuilder: (context, index) {
                  final dealer = widget.viewModel.dealers[index];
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
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${dealer.phone} aranıyor...'),
                              ),
                            );
                          }
                        },
                      ),
                      onTap: () {
                        if (mounted) {
                          context.pop();
                          context.go('/dealer/${dealer.id}');
                        }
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
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (widget.viewModel.state) {
      case DealersViewState.initial:
        return const SizedBox.shrink();
        
      case DealersViewState.loading:
        return Center(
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
        );
        
      case DealersViewState.loaded:
        return Stack(
          children: [
            GoogleMap(
              onMapCreated: (GoogleMapController controller) {
                widget.viewModel.setMapController(controller);
              },
              onTap: (LatLng position) {
                // Harita boş alanına tıklandığında yapılacak işlem
              },
              initialCameraPosition: DealersViewModel.turkeyCenter,
              markers: _createMarkersWithTapHandling(),
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: true,
              mapToolbarEnabled: true,
              zoomGesturesEnabled: true,
              scrollGesturesEnabled: true,
              tiltGesturesEnabled: true,
              rotateGesturesEnabled: true,
            ),
            // Özel konumlu butonlar
            Positioned(
              bottom: 20,
              left: 20,
              child: Column(
                children: [
                  FloatingActionButton(
                    onPressed: widget.viewModel.animateToTurkey,
                    tooltip: 'Türkiye\'ye Git',
                    child: const Icon(Icons.home),
                  ),
                  const SizedBox(height: 16),
                  FloatingActionButton(
                    onPressed: _showDealerList,
                    tooltip: 'Bayi Listesi',
                    child: const Icon(Icons.list),
                  ),
                ],
              ),
            ),
          ],
        );
        
      case DealersViewState.error:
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
                  widget.viewModel.loadDealers();
                },
                child: const Text('Tekrar Dene'),
              ),
            ],
          ),
        );
    }
  }

  Set<Marker> _createMarkersWithTapHandling() {
    final markers = <Marker>{};
    for (final dealer in widget.viewModel.dealers) {
      markers.add(
        Marker(
          markerId: MarkerId('bmw_dealer_${dealer.id}'),
          position: dealer.position,
          infoWindow: InfoWindow(
            title: dealer.name,
            snippet: '${dealer.address}\n${dealer.phone}',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          onTap: () {
            if (mounted) {
              context.go('/dealer/${dealer.id}');
            }
          },
        ),
      );
    }
    return markers;
  }
} 