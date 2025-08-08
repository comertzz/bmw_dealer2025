import 'package:go_router/go_router.dart';
import 'package:sample_google_maps3/screens/AnimatedOnboardingScreen.dart';
import '../screens/traffic_screen.dart';
import '../screens/views/dealers_screen.dart';
import '../screens/map_screen.dart';
import '../screens/views/dealer_detail_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const DealersScreen(),
    ),
    GoRoute(
      path: '/map',
      name: 'map',
      builder: (context, state) => const MapScreen(),
    ),
    GoRoute(
      path: '/dealer/:id',
      name: 'dealer_detail',
      builder: (context, state) {
        final dealerId = state.pathParameters['id']!;
        return DealerDetailScreen(dealerId: dealerId);
      },
    ),
    GoRoute(
        path: '/traffic',
        name: 'traffic',
        builder: (context, state) => const TrafficMapScreen()
        ),
     GoRoute(
      path: '/',
      name: 'onboarding',
      builder: (context, state) => const AnimatedonboardingScreen(),
    ),
  ],

);
