import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'traffic_screen.dart';
import 'views/dealers_screen.dart';
import 'map_screen.dart';
import 'views/dealer_detail_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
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
        builder: (context, state) => const TrafficMapScreen()),
  ],
);
