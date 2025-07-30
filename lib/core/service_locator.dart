import 'package:flutter/material.dart';
import '../repositories/dealer_repository.dart';
import '../viewmodels/dealers_viewmodel.dart';
import '../viewmodels/dealer_detail_viewmodel.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  // Repositories
  late final DealerRepository dealerRepository = DealerRepositoryImpl();

  // ViewModels
  DealersViewModel createDealersViewModel() {
    return DealersViewModel(dealerRepository);
  }

  DealerDetailViewModel createDealerDetailViewModel(String dealerId) {
    return DealerDetailViewModel(dealerRepository, dealerId);
  }

  // Dispose methods
  void dispose() {
    // Clean up resources if needed
  }
}

// Provider wrapper for easier access
class ViewModelProvider<T extends ChangeNotifier> extends StatefulWidget {
  final T Function() create;
  final Widget Function(BuildContext context, T value, Widget? child) builder;

  const ViewModelProvider({
    super.key,
    required this.create,
    required this.builder,
  });

  @override
  State<ViewModelProvider<T>> createState() => _ViewModelProviderState<T>();
}

class _ViewModelProviderState<T extends ChangeNotifier> extends State<ViewModelProvider<T>> {
  late T _viewModel;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.create();
  }

  @override
  void dispose() {
    if (!_disposed) {
      _viewModel.dispose();
      _disposed = true;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_disposed) {
      return const SizedBox.shrink();
    }
    
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        if (_disposed) {
          return const SizedBox.shrink();
        }
        return widget.builder(context, _viewModel, child);
      },
    );
  }
} 